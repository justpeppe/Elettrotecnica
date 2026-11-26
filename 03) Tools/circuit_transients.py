#!/usr/bin/env python3
"""Boucherot AC power + monofase rifasamento and 1st/2nd-order RC/RL/RLC transients (time & Laplace)."""

import math
from typing import Any

import sympy as sp

from circuit_mna import parse_complex


def _resolve_load_pq(load: dict[str, Any], v_eff: float) -> tuple[float, float]:
    if "P" in load and "Q" in load:
        return float(load["P"]), float(load["Q"])
    if "Z" in load:
        z = parse_complex(load["Z"])
        if "I_eff" in load:
            i2 = float(load["I_eff"]) ** 2
            return float(z.real) * i2, float(z.imag) * i2
        s_complex = (v_eff ** 2) / z.conjugate()
        return float(s_complex.real), float(s_complex.imag)
    sign = -1.0 if str(load.get("type", "ind")).lower().startswith("cap") else 1.0
    if "P" in load and "cosphi" in load:
        p = float(load["P"])
        cosphi = float(load["cosphi"])
        tanphi = math.tan(math.acos(cosphi))
        return p, sign * p * tanphi
    if "S" in load and "cosphi" in load:
        s_val = float(load["S"])
        cosphi = float(load["cosphi"])
        sinphi = math.sqrt(max(0.0, 1.0 - cosphi ** 2))
        return s_val * cosphi, sign * s_val * sinphi
    if "P" in load and "S" in load:
        p = float(load["P"])
        s_val = float(load["S"])
        return p, sign * math.sqrt(max(0.0, s_val ** 2 - p ** 2))
    raise ValueError(f"Specifica carico Boucherot non valida: {load!r}")


def solve_rifasamento(
    loads: list[dict[str, Any]],
    v_eff: float,
    freq: float = 50.0,
    target_cosphi: float | None = None,
) -> dict[str, Any]:
    """Computes Boucherot P, Q, S, cos(phi), I_eff and required monofase rifasamento Q_C, C."""
    p_tot = 0.0
    q_tot = 0.0
    load_breakdown = []
    for idx, ld in enumerate(loads):
        p_k, q_k = _resolve_load_pq(ld, v_eff)
        p_tot += p_k
        q_tot += q_k
        load_breakdown.append({"name": ld.get("name", f"L{idx + 1}"), "P": p_k, "Q": q_k})

    s_tot = math.hypot(p_tot, q_tot)
    cosphi_before = p_tot / s_tot if s_tot > 0 else 1.0
    phi_before_deg = math.degrees(math.atan2(q_tot, p_tot))
    i_before = s_tot / v_eff if v_eff > 0 else 0.0
    omega = 2.0 * math.pi * freq

    result: dict[str, Any] = {
        "V_eff": v_eff,
        "freq": freq,
        "omega": omega,
        "loads": load_breakdown,
        "P_tot": p_tot,
        "Q_tot": q_tot,
        "S_tot": s_tot,
        "cosphi_before": cosphi_before,
        "phi_before_deg": phi_before_deg,
        "I_before": i_before,
    }

    if target_cosphi is not None:
        if not (0.0 < target_cosphi <= 1.0):
            raise ValueError(f"target_cosphi deve essere in (0, 1], ricevuto {target_cosphi}")
        tan_target = math.tan(math.acos(target_cosphi))
        q_after = p_tot * tan_target
        q_c = q_tot - q_after
        c_req = q_c / (omega * (v_eff ** 2)) if q_c > 0 else 0.0
        s_after = math.hypot(p_tot, q_after)
        i_after = s_after / v_eff if v_eff > 0 else 0.0
        result.update({
            "target_cosphi": target_cosphi,
            "Q_after": q_after,
            "Q_C": q_c,
            "C_farad": c_req,
            "C_uF": c_req * 1e6,
            "S_after": s_after,
            "I_after": i_after,
        })
    return result


def _eval_at_times(expr: sp.Expr, t_sym: sp.Symbol, times: list[float]) -> dict[str, float]:
    fn = sp.lambdify(t_sym, expr, "math")
    return {f"{t:g}": float(fn(float(t))) for t in times}


def _solve_second_order_time(
    alpha: float,
    omega0: float,
    x0: float,
    dx0: float,
    x_inf: float,
    t: sp.Symbol,
) -> tuple[str, list[complex], sp.Expr]:
    """Builds exact time-domain response for x'' + 2*alpha*x' + omega0^2*(x - x_inf) = 0."""
    y0 = x0 - x_inf
    tol = 1e-9 * max(1.0, omega0)
    if abs(alpha - omega0) <= tol:
        regime = "critically_damped"
        r = -alpha
        roots = [complex(r, 0.0), complex(r, 0.0)]
        a1 = y0
        a2 = dx0 + alpha * y0
        expr = sp.Float(x_inf) + (sp.Float(a1) + sp.Float(a2) * t) * sp.exp(sp.Float(-alpha) * t)
    elif alpha > omega0:
        regime = "overdamped"
        delta = math.sqrt(alpha ** 2 - omega0 ** 2)
        s1 = -alpha + delta
        s2 = -alpha - delta
        roots = [complex(s1, 0.0), complex(s2, 0.0)]
        a1 = (dx0 - s2 * y0) / (s1 - s2)
        a2 = (s1 * y0 - dx0) / (s1 - s2)
        expr = sp.Float(x_inf) + sp.Float(a1) * sp.exp(sp.Float(s1) * t) + sp.Float(a2) * sp.exp(sp.Float(s2) * t)
    else:
        regime = "underdamped"
        wd = math.sqrt(omega0 ** 2 - alpha ** 2)
        roots = [complex(-alpha, wd), complex(-alpha, -wd)]
        b1 = y0
        b2 = (dx0 + alpha * y0) / wd
        expr = sp.Float(x_inf) + sp.exp(sp.Float(-alpha) * t) * (
            sp.Float(b1) * sp.cos(sp.Float(wd) * t) + sp.Float(b2) * sp.sin(sp.Float(wd) * t)
        )
    return regime, roots, sp.simplify(expr)


def solve_transient(spec: dict[str, Any]) -> dict[str, Any]:
    """Solves 1st-order (RC, RL) and 2nd-order (RLC_series, RLC_parallel) transients in time & Laplace."""
    kind = str(spec["type"]).upper()
    times = [float(x) for x in spec.get("times", [])]
    t, s = sp.symbols("t s", real=True, positive=True)

    if kind == "RC":
        R = float(spec["R"])
        C = float(spec["C"])
        V_s = float(spec.get("V_s", 0.0))
        v_c0 = float(spec.get("v_c0", 0.0))
        tau = R * C
        vc_t = sp.Float(V_s) + sp.Float(v_c0 - V_s) * sp.exp(-t / sp.Float(tau))
        i_t = sp.Float((V_s - v_c0) / R) * sp.exp(-t / sp.Float(tau))
        vc_s = sp.simplify((sp.Float(V_s) / s + sp.Float(tau * v_c0)) / (1 + s * sp.Float(tau)))
        i_s = sp.simplify((sp.Float(V_s - v_c0) / s) / (sp.Float(R) + 1 / (s * sp.Float(C))))
        out: dict[str, Any] = {
            "type": "RC",
            "order": 1,
            "tau": tau,
            "v_C_t": str(vc_t),
            "i_t": str(i_t),
            "V_C_s": str(vc_s),
            "I_s": str(i_s),
        }
        if times:
            out["samples"] = {
                "v_C": _eval_at_times(vc_t, t, times),
                "i": _eval_at_times(i_t, t, times),
            }
        return out

    if kind == "RL":
        R = float(spec["R"])
        L = float(spec["L"])
        i_l0 = float(spec.get("i_l0", 0.0))
        topology = str(spec.get("topology", "series")).lower()
        tau = L / R
        if topology == "parallel":
            I_s = float(spec.get("I_s", 0.0))
            i_inf = I_s
            il_t = sp.Float(i_inf) + sp.Float(i_l0 - i_inf) * sp.exp(-t / sp.Float(tau))
            vl_t = sp.Float(R * (I_s - i_l0)) * sp.exp(-t / sp.Float(tau))
            il_s = sp.simplify((sp.Float(I_s) / s + sp.Float(tau * i_l0)) / (1 + s * sp.Float(tau)))
            vl_s = sp.simplify(s * sp.Float(L) * il_s - sp.Float(L * i_l0))
        else:
            V_s = float(spec.get("V_s", 0.0))
            i_inf = V_s / R
            il_t = sp.Float(i_inf) + sp.Float(i_l0 - i_inf) * sp.exp(-t / sp.Float(tau))
            vl_t = sp.Float(V_s - R * i_l0) * sp.exp(-t / sp.Float(tau))
            il_s = sp.simplify((sp.Float(V_s) / s + sp.Float(L * i_l0)) / (sp.Float(R) + s * sp.Float(L)))
            vl_s = sp.simplify(s * sp.Float(L) * il_s - sp.Float(L * i_l0))
        out = {
            "type": "RL",
            "topology": topology,
            "order": 1,
            "tau": tau,
            "i_L_t": str(il_t),
            "v_L_t": str(vl_t),
            "I_L_s": str(il_s),
            "V_L_s": str(vl_s),
        }
        if times:
            out["samples"] = {
                "i_L": _eval_at_times(il_t, t, times),
                "v_L": _eval_at_times(vl_t, t, times),
            }
        return out

    if kind in ("RLC", "RLC_SERIES"):
        R = float(spec["R"])
        L = float(spec["L"])
        C = float(spec["C"])
        V_s = float(spec.get("V_s", 0.0))
        v_c0 = float(spec.get("v_c0", 0.0))
        i_l0 = float(spec.get("i_l0", 0.0))
        alpha = R / (2.0 * L)
        omega0 = 1.0 / math.sqrt(L * C)
        dvc0 = i_l0 / C
        regime, roots, vc_t = _solve_second_order_time(alpha, omega0, v_c0, dvc0, V_s, t)
        il_t = sp.simplify(sp.Float(C) * sp.diff(vc_t, t))
        denom = s ** 2 * sp.Float(L * C) + s * sp.Float(R * C) + 1
        vc_s = sp.simplify((sp.Float(V_s) / s + (s * sp.Float(L * C) + sp.Float(R * C)) * sp.Float(v_c0) + sp.Float(L * C * i_l0)) / denom)
        il_s = sp.simplify((s * sp.Float(L * C * i_l0) + sp.Float(C * (V_s - v_c0))) / denom)
        out = {
            "type": "RLC_series",
            "order": 2,
            "alpha": alpha,
            "omega0": omega0,
            "zeta": alpha / omega0,
            "regime": regime,
            "roots": [{"re": r.real, "im": r.imag} for r in roots],
            "v_C_t": str(vc_t),
            "i_L_t": str(il_t),
            "V_C_s": str(vc_s),
            "I_L_s": str(il_s),
        }
        if times:
            out["samples"] = {
                "v_C": _eval_at_times(vc_t, t, times),
                "i_L": _eval_at_times(il_t, t, times),
            }
        return out

    if kind == "RLC_PARALLEL":
        R = float(spec["R"])
        L = float(spec["L"])
        C = float(spec["C"])
        I_s = float(spec.get("I_s", 0.0))
        v_c0 = float(spec.get("v_c0", 0.0))
        i_l0 = float(spec.get("i_l0", 0.0))
        alpha = 1.0 / (2.0 * R * C)
        omega0 = 1.0 / math.sqrt(L * C)
        dv0 = (I_s - v_c0 / R - i_l0) / C
        regime, roots, v_t = _solve_second_order_time(alpha, omega0, v_c0, dv0, 0.0, t)
        di_l0 = v_c0 / L
        _, _, il_t = _solve_second_order_time(alpha, omega0, i_l0, di_l0, I_s, t)
        denom = s ** 2 * sp.Float(L * C) + s * sp.Float(L / R) + 1
        v_s = sp.simplify((s * sp.Float(L * C * v_c0) + sp.Float(L * (I_s - i_l0))) / denom)
        il_s = sp.simplify(sp.Float(i_l0) / s + v_s / (s * sp.Float(L)))
        out = {
            "type": "RLC_parallel",
            "order": 2,
            "alpha": alpha,
            "omega0": omega0,
            "zeta": alpha / omega0,
            "regime": regime,
            "roots": [{"re": r.real, "im": r.imag} for r in roots],
            "v_t": str(v_t),
            "i_L_t": str(il_t),
            "V_s": str(v_s),
            "I_L_s": str(il_s),
        }
        if times:
            out["samples"] = {
                "v": _eval_at_times(v_t, t, times),
                "i_L": _eval_at_times(il_t, t, times),
            }
        return out

    raise ValueError(f"Tipo transitorio non supportato: {kind} (usa RC, RL, RLC_series, RLC_parallel)")
