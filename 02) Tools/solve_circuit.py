#!/usr/bin/env python3
"""Deterministic circuit solver CLI for [1945] Elettrotecnica (DC/AC MNA, Thevenin/Norton, Millman, Boucherot/rifasamento, RC/RL/RLC transients)."""

import argparse
import json
import math
import os
import sys
from typing import Any

# Ensure sibling domain modules are importable regardless of CWD.
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from circuit_mna import solve_millman, solve_mna, solve_thevenin_norton
from circuit_transients import solve_rifasamento, solve_transient


def _load_spec(file_path: str | None, json_str: str | None) -> dict[str, Any]:
    if file_path:
        with open(file_path, "r", encoding="utf-8") as f_in:
            return json.load(f_in)
    if json_str:
        return json.loads(json_str)
    if not sys.stdin.isatty():
        raw = sys.stdin.read().strip()
        if raw:
            return json.loads(raw)
    raise ValueError("Fornire --file <spec.json>, --json '<json>' oppure JSON su stdin.")


def _strip_internal(res: dict[str, Any]) -> dict[str, Any]:
    return {k: v for k, v in res.items() if not k.startswith("_")}


def _resolve_omega(args: argparse.Namespace) -> float | None:
    if getattr(args, "omega", None) is not None:
        return float(args.omega)
    if getattr(args, "freq", None) is not None:
        return 2.0 * math.pi * float(args.freq)
    return None


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Verifica deterministica circuiti Elettrotecnica (DC/AC MNA, Thevenin/Norton, Millman, rifasamento, transitori)."
    )
    sub = parser.add_subparsers(dest="cmd", required=True)

    for name, help_text in (
        ("dc", "Analisi DC MNA (resistenze, generatori indipendenti e controllati VCVS/VCCS/CCVS/CCCS)"),
        ("ac", "Analisi fasoriale AC MNA (impedenze, controllati, mutua induttanza M, trasformatori ideali)"),
    ):
        p = sub.add_parser(name, help=help_text)
        p.add_argument("--file", help="Percorso file JSON della rete")
        p.add_argument("--json", dest="json_str", help="Specifica JSON inline della rete")
        if name == "ac":
            p.add_argument("--omega", type=float, default=None, help="Pulsazione omega (rad/s)")
            p.add_argument("--freq", type=float, default=None, help="Frequenza f (Hz)")

    for name in ("thevenin", "norton"):
        p = sub.add_parser(name, help="Calcola circuito equivalente di Thevenin/Norton tra node-a (+) e node-b (-)")
        p.add_argument("--file", help="Percorso file JSON della rete")
        p.add_argument("--json", dest="json_str", help="Specifica JSON inline della rete")
        p.add_argument("--node-a", required=True, help="Nodo positivo A")
        p.add_argument("--node-b", default="0", help="Nodo negativo B (default: 0)")
        p.add_argument("--omega", type=float, default=None, help="Pulsazione omega (rad/s)")
        p.add_argument("--freq", type=float, default=None, help="Frequenza f (Hz)")

    p_mil = sub.add_parser("millman", help="Calcola V_AB e correnti di ramo con il teorema di Millman")
    p_mil.add_argument("--file", help="Percorso file JSON dei rami")
    p_mil.add_argument("--json", dest="json_str", help="Specifica JSON inline")

    p_rif = sub.add_parser("rifasamento", help="Teorema di Boucherot e rifasamento monofase")
    p_rif.add_argument("--file", help="Percorso file JSON carichi")
    p_rif.add_argument("--json", dest="json_str", help="Specifica JSON inline")
    p_rif.add_argument("--p", type=float, default=None, help="Potenza attiva P (W) singolo carico")
    p_rif.add_argument("--q", type=float, default=None, help="Potenza reattiva Q (var) singolo carico")
    p_rif.add_argument("--cosphi", type=float, default=None, help="cos(phi) singolo carico induttivo")
    p_rif.add_argument("--v-eff", type=float, default=230.0, help="Tensione efficace V_eff (V, default 230)")
    p_rif.add_argument("--freq", type=float, default=50.0, help="Frequenza f (Hz, default 50)")
    p_rif.add_argument("--target-cosphi", type=float, default=None, help="cos(phi) obiettivo di rifasamento")

    p_tr = sub.add_parser("transient", help="Transitori 1o ordine (RC, RL) e 2o ordine (RLC_series, RLC_parallel)")
    p_tr.add_argument("--file", help="Percorso file JSON transitorio")
    p_tr.add_argument("--json", dest="json_str", help="Specifica JSON inline")
    p_tr.add_argument("--type", dest="tr_type", choices=["RC", "RL", "RLC_series", "RLC_parallel"], default=None)
    p_tr.add_argument("--topology", choices=["series", "parallel"], default="series")
    p_tr.add_argument("--r", type=float, default=None, help="Resistenza R (Ohm)")
    p_tr.add_argument("--l", type=float, default=None, help="Induttanza L (H)")
    p_tr.add_argument("--c", type=float, default=None, help="Capacita C (F)")
    p_tr.add_argument("--vs", type=float, default=0.0, help="Gradino di tensione V_s (V)")
    p_tr.add_argument("--is", dest="i_s", type=float, default=0.0, help="Gradino di corrente I_s (A)")
    p_tr.add_argument("--vc0", type=float, default=0.0, help="Condizione iniziale v_C(0-) (V)")
    p_tr.add_argument("--il0", type=float, default=0.0, help="Condizione iniziale i_L(0-) (A)")
    p_tr.add_argument("--times", default=None, help="Tempi separati da virgola (es. 0,0.001,0.005)")

    args = parser.parse_args()

    if args.cmd == "dc":
        spec = _load_spec(args.file, args.json_str)
        res = _strip_internal(solve_mna(spec, omega=0.0))
    elif args.cmd == "ac":
        spec = _load_spec(args.file, args.json_str)
        res = _strip_internal(solve_mna(spec, omega=_resolve_omega(args)))
    elif args.cmd in ("thevenin", "norton"):
        spec = _load_spec(args.file, args.json_str)
        res = solve_thevenin_norton(spec, args.node_a, args.node_b, omega=_resolve_omega(args))
    elif args.cmd == "millman":
        spec = _load_spec(args.file, args.json_str)
        branches = spec["branches"] if isinstance(spec, dict) else spec
        is_ac = spec.get("mode", "").lower() == "ac" if isinstance(spec, dict) and "mode" in spec else None
        res = solve_millman(branches, is_ac=is_ac)
    elif args.cmd == "rifasamento":
        if args.file or args.json_str:
            spec = _load_spec(args.file, args.json_str)
            res = solve_rifasamento(
                spec["loads"],
                v_eff=float(spec.get("V_eff", args.v_eff)),
                freq=float(spec.get("freq", args.freq)),
                target_cosphi=spec.get("target_cosphi", args.target_cosphi),
            )
        else:
            if args.p is None:
                raise ValueError("Specificare --file/--json oppure --p (con --q o --cosphi).")
            load: dict[str, Any] = {"P": args.p}
            if args.q is not None:
                load["Q"] = args.q
            elif args.cosphi is not None:
                load["cosphi"] = args.cosphi
            else:
                load["Q"] = 0.0
            res = solve_rifasamento([load], v_eff=args.v_eff, freq=args.freq, target_cosphi=args.target_cosphi)
    elif args.cmd == "transient":
        if args.file or args.json_str:
            spec = _load_spec(args.file, args.json_str)
        else:
            if not args.tr_type:
                raise ValueError("Specificare --file/--json oppure --type.")
            spec = {
                "type": args.tr_type,
                "topology": args.topology,
                "R": args.r,
                "L": args.l,
                "C": args.c,
                "V_s": args.vs,
                "I_s": args.i_s,
                "v_c0": args.vc0,
                "i_l0": args.il0,
            }
            if args.times:
                spec["times"] = [float(x.strip()) for x in args.times.split(",") if x.strip()]
        res = solve_transient(spec)
    else:
        raise ValueError(f"Comando sconosciuto: {args.cmd}")

    print(json.dumps(res, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
