#!/usr/bin/env python3
"""Modified Nodal Analysis (MNA) for DC/AC circuits, Thevenin/Norton equivalents, and Millman theorem."""

import cmath
import math
from typing import Any

import numpy as np

GND_NAMES = {"0", "gnd", "ground", "ref"}


def _norm_node(node: Any) -> str:
    s = str(node).strip()
    return "0" if s.lower() in GND_NAMES else s


def parse_complex(val: Any) -> complex:
    if isinstance(val, (int, float, complex)):
        return complex(val)
    if isinstance(val, str):
        return complex(val.replace("i", "j").replace(" ", ""))
    if isinstance(val, (list, tuple)) and len(val) == 2:
        return complex(float(val[0]), float(val[1]))
    if isinstance(val, dict):
        if "re" in val or "im" in val:
            return complex(float(val.get("re", 0.0)), float(val.get("im", 0.0)))
        if "mag" in val:
            mag = float(val["mag"])
            if "phase_deg" in val:
                ang = math.radians(float(val["phase_deg"]))
            else:
                ang = float(val.get("phase_rad", 0.0))
            return cmath.rect(mag, ang)
    raise ValueError(f"Valore complesso non valido: {val!r}")


def format_phasor(z: complex, is_ac: bool = True) -> dict[str, float] | float:
    re = 0.0 if abs(z.real) < 1e-13 else float(z.real)
    im = 0.0 if abs(z.imag) < 1e-13 else float(z.imag)
    if not is_ac and abs(im) < 1e-12:
        return re
    mag = abs(complex(re, im))
    phase_deg = 0.0 if mag < 1e-13 else math.degrees(cmath.phase(complex(re, im)))
    return {"re": re, "im": im, "mag": mag, "phase_deg": phase_deg}


def _collect_nodes(elements: list[dict[str, Any]]) -> list[str]:
    nodes: set[str] = set()
    for el in elements:
        for key in ("n1", "n2", "nc1", "nc2", "p1", "p2", "s1", "s2"):
            if key in el and el[key] is not None:
                n = _norm_node(el[key])
                if n != "0":
                    nodes.add(n)
    return sorted(nodes)


def solve_mna(circuit: dict[str, Any], omega: float | None = None) -> dict[str, Any]:
    """Solves DC (omega=0) or AC phasor (omega>0) circuit via Modified Nodal Analysis."""
    elements = circuit.get("elements", [])
    if omega is None:
        if "omega" in circuit:
            omega = float(circuit["omega"])
        elif "freq" in circuit:
            omega = 2.0 * math.pi * float(circuit["freq"])
        else:
            omega = 0.0
    is_ac = omega > 0.0 or circuit.get("mode", "").lower() == "ac"

    # Identify elements referenced as current-control sensors by CCVS/CCCS.
    sensed_names: set[str] = set()
    for el in elements:
        etype = el["type"].upper()
        if etype in ("CCVS", "H", "CCCS", "F"):
            sensed_names.add(str(el["ctrl"]))

    nodes = _collect_nodes(elements)
    node_idx = {n: i for i, n in enumerate(nodes)}
    n_nodes = len(nodes)

    # Assign auxiliary branch current indices.
    aux_vars: list[str] = []
    elem_aux: dict[str, int] = {}
    mutual_aux: dict[int, tuple[int, int]] = {}
    xfmr_aux: dict[int, int] = {}

    for i, el in enumerate(elements):
        etype = el["type"].upper()
        name = str(el.get("name", f"{etype}_{i}"))
        if etype in ("V", "VCVS", "E", "CCVS", "H"):
            elem_aux[name] = n_nodes + len(aux_vars)
            aux_vars.append(name)
        elif etype == "L" and omega == 0.0:
            elem_aux[name] = n_nodes + len(aux_vars)
            aux_vars.append(name)
        elif etype in ("R", "L", "C", "Z", "Y") and name in sensed_names:
            elem_aux[name] = n_nodes + len(aux_vars)
            aux_vars.append(name)
        elif etype in ("K", "MUTUAL"):
            idx1 = n_nodes + len(aux_vars)
            aux_vars.append(f"{name}_1")
            idx2 = n_nodes + len(aux_vars)
            aux_vars.append(f"{name}_2")
            mutual_aux[i] = (idx1, idx2)
        elif etype in ("XFMR", "TRANSFORMER"):
            idx_s = n_nodes + len(aux_vars)
            aux_vars.append(f"{name}_2")
            xfmr_aux[i] = idx_s

    dim = n_nodes + len(aux_vars)
    A = np.zeros((dim, dim), dtype=np.complex128)
    b = np.zeros(dim, dtype=np.complex128)

    def idx(n: Any) -> int | None:
        nn = _norm_node(n)
        return None if nn == "0" else node_idx[nn]

    def stamp_y(n1: Any, n2: Any, y: complex) -> None:
        i1, i2 = idx(n1), idx(n2)
        if i1 is not None:
            A[i1, i1] += y
        if i2 is not None:
            A[i2, i2] += y
        if i1 is not None and i2 is not None:
            A[i1, i2] -= y
            A[i2, i1] -= y

    def stamp_branch_v(row: int, n1: Any, n2: Any, coeff: complex = 1.0) -> None:
        i1, i2 = idx(n1), idx(n2)
        if i1 is not None:
            A[row, i1] += coeff
        if i2 is not None:
            A[row, i2] -= coeff

    def stamp_kcl_i(col: int, n1: Any, n2: Any, coeff: complex = 1.0) -> None:
        i1, i2 = idx(n1), idx(n2)
        if i1 is not None:
            A[i1, col] += coeff
        if i2 is not None:
            A[i2, col] -= coeff

    for i, el in enumerate(elements):
        etype = el["type"].upper()
        name = str(el.get("name", f"{etype}_{i}"))

        if etype in ("R", "L", "C", "Z", "Y"):
            n1, n2 = el["n1"], el["n2"]
            if etype == "R":
                z = complex(float(el["value"]), 0.0)
            elif etype == "L":
                if omega == 0.0:
                    col = elem_aux[name]
                    stamp_kcl_i(col, n1, n2, 1.0)
                    stamp_branch_v(col, n1, n2, 1.0)
                    continue
                z = complex(0.0, omega * float(el["value"]))
            elif etype == "C":
                if omega == 0.0:
                    if name in elem_aux:
                        col = elem_aux[name]
                        A[col, col] = 1.0
                    continue
                z = 1.0 / complex(0.0, omega * float(el["value"]))
            elif etype == "Z":
                z = parse_complex(el["value"])
            else:
                y = parse_complex(el["value"])
                z = 1.0 / y if abs(y) > 0 else complex("inf")

            if name in elem_aux:
                col = elem_aux[name]
                stamp_kcl_i(col, n1, n2, 1.0)
                stamp_branch_v(col, n1, n2, 1.0)
                A[col, col] -= z
            else:
                stamp_y(n1, n2, 1.0 / z)

        elif etype == "I":
            val = parse_complex(el["value"])
            i1, i2 = idx(el["n1"]), idx(el["n2"])
            # Current flows from n1 to n2 (leaves n1, enters n2).
            if i1 is not None:
                b[i1] -= val
            if i2 is not None:
                b[i2] += val

        elif etype == "V":
            col = elem_aux[name]
            stamp_kcl_i(col, el["n1"], el["n2"], 1.0)
            stamp_branch_v(col, el["n1"], el["n2"], 1.0)
            b[col] += parse_complex(el["value"])

        elif etype in ("VCVS", "E"):
            col = elem_aux[name]
            gain = parse_complex(el["gain"])
            stamp_kcl_i(col, el["n1"], el["n2"], 1.0)
            stamp_branch_v(col, el["n1"], el["n2"], 1.0)
            stamp_branch_v(col, el["nc1"], el["nc2"], -gain)

        elif etype in ("VCCS", "G"):
            gm = parse_complex(el["gain"])
            i1, i2 = idx(el["n1"]), idx(el["n2"])
            ic1, ic2 = idx(el["nc1"]), idx(el["nc2"])
            # Current gm*(V_nc1 - V_nc2) leaves n1 and enters n2.
            for r, sgn_r in ((i1, 1.0), (i2, -1.0)):
                if r is None:
                    continue
                if ic1 is not None:
                    A[r, ic1] += sgn_r * gm
                if ic2 is not None:
                    A[r, ic2] -= sgn_r * gm

        elif etype in ("CCVS", "H"):
            col = elem_aux[name]
            ctrl_col = elem_aux[str(el["ctrl"])]
            rm = parse_complex(el["gain"])
            stamp_kcl_i(col, el["n1"], el["n2"], 1.0)
            stamp_branch_v(col, el["n1"], el["n2"], 1.0)
            A[col, ctrl_col] -= rm

        elif etype in ("CCCS", "F"):
            ctrl_col = elem_aux[str(el["ctrl"])]
            beta = parse_complex(el["gain"])
            # Current beta*I_ctrl leaves n1 and enters n2.
            stamp_kcl_i(ctrl_col, el["n1"], el["n2"], beta)

        elif etype in ("K", "MUTUAL"):
            c1, c2 = mutual_aux[i]
            L1 = float(el["L1"])
            L2 = float(el["L2"])
            if "M" in el:
                M = float(el["M"])
            else:
                M = float(el["k"]) * math.sqrt(L1 * L2)
            stamp_kcl_i(c1, el["p1"], el["p2"], 1.0)
            stamp_kcl_i(c2, el["s1"], el["s2"], 1.0)
            stamp_branch_v(c1, el["p1"], el["p2"], 1.0)
            stamp_branch_v(c2, el["s1"], el["s2"], 1.0)
            A[c1, c1] -= complex(0.0, omega * L1)
            A[c1, c2] -= complex(0.0, omega * M)
            A[c2, c1] -= complex(0.0, omega * M)
            A[c2, c2] -= complex(0.0, omega * L2)

        elif etype in ("XFMR", "TRANSFORMER"):
            c_s = xfmr_aux[i]
            n_ratio = float(el["n"])
            # V_p = n * V_s, I_p = -I_s / n (dot at p1 and s1).
            stamp_kcl_i(c_s, el["p1"], el["p2"], -1.0 / n_ratio)
            stamp_kcl_i(c_s, el["s1"], el["s2"], 1.0)
            stamp_branch_v(c_s, el["p1"], el["p2"], 1.0)
            stamp_branch_v(c_s, el["s1"], el["s2"], -n_ratio)

        else:
            raise ValueError(f"Elemento non supportato: {etype}")

    sol = np.linalg.solve(A, b)
    max_residual = float(np.max(np.abs(A @ sol - b))) if A.size else 0.0
    if max_residual >= 1e-6:
        raise ValueError(f"Residuo MNA troppo alto: {max_residual:.3e}")
    node_voltages = {n: sol[node_idx[n]] for n in nodes}
    branch_currents = {aux_name: sol[n_nodes + k] for k, aux_name in enumerate(aux_vars)}

    return {
        "mode": "ac" if is_ac else "dc",
        "omega": omega,
        "node_voltages": {n: format_phasor(v, is_ac) for n, v in node_voltages.items()},
        "branch_currents": {k: format_phasor(v, is_ac) for k, v in branch_currents.items()},
        "checks": {"max_residual": max_residual, "passed": max_residual < 1e-6},
        "_raw_voltages": node_voltages,
        "_raw_currents": branch_currents,
    }


def solve_thevenin_norton(circuit: dict[str, Any], node_a: str, node_b: str = "0", omega: float | None = None) -> dict[str, Any]:
    """Computes Thevenin (V_th, Z_th) and Norton (I_N) equivalents between node_a (+) and node_b (-)."""
    na, nb = _norm_node(node_a), _norm_node(node_b)
    oc = solve_mna(circuit, omega=omega)
    is_ac = oc["mode"] == "ac"
    v_a = 0j if na == "0" else oc["_raw_voltages"][na]
    v_b = 0j if nb == "0" else oc["_raw_voltages"][nb]
    v_th = v_a - v_b

    # Zero independent sources while preserving controlled sources, mutual inductors, and transformers.
    dead_elements = []
    for el in circuit.get("elements", []):
        etype = el["type"].upper()
        if etype == "V":
            dead_elements.append({**el, "value": 0.0})
        elif etype == "I":
            continue
        else:
            dead_elements.append(dict(el))
    # Inject 1 A test source entering node_a and leaving node_b.
    dead_elements.append({"type": "I", "name": "__Itest__", "n1": nb, "n2": na, "value": 1.0})
    dead_circuit = {**circuit, "elements": dead_elements}
    test_res = solve_mna(dead_circuit, omega=omega)
    vt_a = 0j if na == "0" else test_res["_raw_voltages"][na]
    vt_b = 0j if nb == "0" else test_res["_raw_voltages"][nb]
    z_th = vt_a - vt_b

    if abs(z_th) > 1e-12:
        i_n = v_th / z_th
    else:
        sc_elements = list(circuit.get("elements", [])) + [
            {"type": "V", "name": "__Vsc__", "n1": na, "n2": nb, "value": 0.0}
        ]
        sc_res = solve_mna({**circuit, "elements": sc_elements}, omega=omega)
        i_n = sc_res["_raw_currents"]["__Vsc__"]

    return {
        "mode": oc["mode"],
        "omega": oc["omega"],
        "node_a": na,
        "node_b": nb,
        "V_th": format_phasor(v_th, is_ac),
        "Z_th": format_phasor(z_th, is_ac),
        "I_N": format_phasor(i_n, is_ac),
    }


def solve_millman(branches: list[dict[str, Any]], is_ac: bool | None = None) -> dict[str, Any]:
    """Computes Millman voltage V_AB across parallel branches and branch currents (from A to B)."""
    num = 0j
    den = 0j
    has_imag = False
    parsed_branches = []

    for idx_b, br in enumerate(branches):
        name = str(br.get("name", f"B{idx_b + 1}"))
        if br.get("open"):
            parsed_branches.append({"name": name, "kind": "open"})
            continue
        if "I" in br and "Z" not in br and "R" not in br and "Y" not in br:
            i_src = parse_complex(br["I"])
            has_imag = has_imag or abs(i_src.imag) > 1e-12
            num += i_src
            parsed_branches.append({"name": name, "kind": "I", "I": i_src})
            continue
        if "Y" in br:
            y = parse_complex(br["Y"])
        else:
            z = parse_complex(br["Z"] if "Z" in br else br["R"])
            y = 1.0 / z
        e_val = parse_complex(br.get("E", br.get("V", 0.0)))
        has_imag = has_imag or abs(y.imag) > 1e-12 or abs(e_val.imag) > 1e-12
        num += e_val * y
        den += y
        parsed_branches.append({"name": name, "kind": "EZ", "E": e_val, "Y": y})

    if abs(den) < 1e-15:
        raise ValueError("Somma delle ammettenze nulla nel teorema di Millman.")
    v_ab = num / den
    ac_flag = has_imag if is_ac is None else is_ac

    branch_currents = {}
    for pb in parsed_branches:
        if pb["kind"] == "open":
            branch_currents[pb["name"]] = format_phasor(0j, ac_flag)
        elif pb["kind"] == "I":
            branch_currents[pb["name"]] = format_phasor(-pb["I"], ac_flag)
        else:
            i_ab = (v_ab - pb["E"]) * pb["Y"]
            branch_currents[pb["name"]] = format_phasor(i_ab, ac_flag)

    return {
        "mode": "ac" if ac_flag else "dc",
        "V_AB": format_phasor(v_ab, ac_flag),
        "Y_eq": format_phasor(den, ac_flag),
        "Z_eq": format_phasor(1.0 / den, ac_flag),
        "branch_currents": branch_currents,
    }
