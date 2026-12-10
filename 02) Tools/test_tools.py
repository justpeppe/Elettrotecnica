#!/usr/bin/env python3
"""Unit test suite for Elettrotecnica CLI tools: circuit solver benchmarks (<1e-6), check_links, search_materiale, sync_portale."""

import json
import math
import os
import subprocess
import sys
import tempfile
import unittest
import urllib.parse

TOOLS_DIR = os.path.dirname(os.path.abspath(__file__))
REPO_ROOT = os.path.dirname(TOOLS_DIR)
sys.path.insert(0, TOOLS_DIR)

import check_layout
import check_links
import circuit_mna
import circuit_transients
import search_materiale
import sync_portale

TOL = 1e-6


def _make_blank_pdf(path: str, n_pages: int) -> None:
    from pypdf import PdfWriter

    writer = PdfWriter()
    for _ in range(n_pages):
        writer.add_blank_page(width=595, height=842)
    with open(path, "wb") as f_out:
        writer.write(f_out)


class TestCircuitSolverBenchmarks(unittest.TestCase):
    """Analytical benchmarks (< 1e-6 tolerance) for every solve_circuit mode."""

    def test_dc_resistive_and_vcvs(self) -> None:
        circuit = {
            "elements": [
                {"type": "V", "name": "V1", "n1": "in", "n2": "0", "value": 10.0},
                {"type": "R", "name": "R1", "n1": "in", "n2": "a", "value": 2.0},
                {"type": "R", "name": "R2", "n1": "a", "n2": "0", "value": 3.0},
                {"type": "VCVS", "name": "E1", "n1": "out", "n2": "0", "nc1": "a", "nc2": "0", "gain": 2.0},
                {"type": "R", "name": "RL", "n1": "out", "n2": "0", "value": 4.0},
            ]
        }
        res = circuit_mna.solve_mna(circuit, omega=0.0)
        self.assertTrue(res["checks"]["passed"])
        self.assertLess(res["checks"]["max_residual"], TOL)
        self.assertAlmostEqual(res["node_voltages"]["a"], 6.0, delta=TOL)
        self.assertAlmostEqual(res["node_voltages"]["out"], 12.0, delta=TOL)
        self.assertAlmostEqual(res["branch_currents"]["E1"], -3.0, delta=TOL)

    def test_dc_vccs_ccvs_cccs(self) -> None:
        # VCCS: V1=10V -> V_a=10V, gm=0.5 S into node b across R2=4 Ohm -> V_b=20V
        c_vccs = {
            "elements": [
                {"type": "V", "name": "V1", "n1": "a", "n2": "0", "value": 10.0},
                {"type": "VCCS", "name": "G1", "n1": "0", "n2": "b", "nc1": "a", "nc2": "0", "gain": 0.5},
                {"type": "R", "name": "R2", "n1": "b", "n2": "0", "value": 4.0},
            ]
        }
        r_vccs = circuit_mna.solve_mna(c_vccs, omega=0.0)
        self.assertAlmostEqual(r_vccs["node_voltages"]["b"], 20.0, delta=TOL)

        # CCVS: V1=12V -> R1=4 Ohm (I=3A), rm=5 Ohm -> V_out=15V
        c_ccvs = {
            "elements": [
                {"type": "V", "name": "V1", "n1": "a", "n2": "0", "value": 12.0},
                {"type": "R", "name": "R1", "n1": "a", "n2": "0", "value": 4.0},
                {"type": "CCVS", "name": "H1", "n1": "out", "n2": "0", "ctrl": "R1", "gain": 5.0},
                {"type": "R", "name": "RL", "n1": "out", "n2": "0", "value": 10.0},
            ]
        }
        r_ccvs = circuit_mna.solve_mna(c_ccvs, omega=0.0)
        self.assertAlmostEqual(r_ccvs["node_voltages"]["out"], 15.0, delta=TOL)

        # CCCS: V1=10V -> R1=5 Ohm (I=2A), beta=3 into node b across R2=2 Ohm -> V_b=12V
        c_cccs = {
            "elements": [
                {"type": "V", "name": "V1", "n1": "a", "n2": "0", "value": 10.0},
                {"type": "R", "name": "R1", "n1": "a", "n2": "0", "value": 5.0},
                {"type": "CCCS", "name": "F1", "n1": "0", "n2": "b", "ctrl": "R1", "gain": 3.0},
                {"type": "R", "name": "R2", "n1": "b", "n2": "0", "value": 2.0},
            ]
        }
        r_cccs = circuit_mna.solve_mna(c_cccs, omega=0.0)
        self.assertAlmostEqual(r_cccs["node_voltages"]["b"], 12.0, delta=TOL)

    def test_ac_phasors_mutual_and_transformer(self) -> None:
        # AC RLC series: V=10<0, R=3, X_L=8, X_C=4 at omega=100 -> Z=3+4j, I=2<-53.130102 deg
        c_rlc = {
            "omega": 100.0,
            "elements": [
                {"type": "V", "name": "Vs", "n1": "1", "n2": "0", "value": {"mag": 10.0, "phase_deg": 0.0}},
                {"type": "R", "name": "R1", "n1": "1", "n2": "2", "value": 3.0},
                {"type": "L", "name": "L1", "n1": "2", "n2": "3", "value": 0.08},
                {"type": "C", "name": "C1", "n1": "3", "n2": "0", "value": 0.0025},
            ],
        }
        r_rlc = circuit_mna.solve_mna(c_rlc)
        i_s = -r_rlc["_raw_currents"]["Vs"]
        expected_i = 10.0 / complex(3.0, 4.0)
        self.assertLess(abs(i_s - expected_i), TOL)

        # Mutually coupled inductors: omega=100, R1=2, L1=0.04, L2=0.09, M=0.03, R2=4
        c_mut = {
            "omega": 100.0,
            "elements": [
                {"type": "V", "name": "Vs", "n1": "1", "n2": "0", "value": 10.0},
                {"type": "R", "name": "R1", "n1": "1", "n2": "p", "value": 2.0},
                {"type": "MUTUAL", "name": "K1", "p1": "p", "p2": "0", "s1": "s", "s2": "0", "L1": 0.04, "L2": 0.09, "M": 0.03},
                {"type": "R", "name": "R2", "n1": "s", "n2": "0", "value": 4.0},
            ],
        }
        r_mut = circuit_mna.solve_mna(c_mut)
        z11, z22, z12 = complex(2.0, 4.0), complex(4.0, 9.0), complex(0.0, 3.0)
        det = z11 * z22 - z12 ** 2
        i1_exp = 10.0 * z22 / det
        i2_exp = -10.0 * z12 / det
        self.assertLess(abs(r_mut["_raw_currents"]["K1_1"] - i1_exp), TOL)
        self.assertLess(abs(r_mut["_raw_currents"]["K1_2"] - i2_exp), TOL)

        # Ideal transformer: Vs=100, R1=10, n=2, Z_L=5+5j -> Z_in=20+20j
        c_xf = {
            "omega": 100.0,
            "elements": [
                {"type": "V", "name": "Vs", "n1": "1", "n2": "0", "value": 100.0},
                {"type": "R", "name": "R1", "n1": "1", "n2": "p", "value": 10.0},
                {"type": "XFMR", "name": "T1", "p1": "p", "p2": "0", "s1": "s", "s2": "0", "n": 2.0},
                {"type": "Z", "name": "ZL", "n1": "s", "n2": "0", "value": "5+5j"},
            ],
        }
        r_xf = circuit_mna.solve_mna(c_xf)
        i1_xf = 100.0 / complex(30.0, 20.0)
        vp_exp = i1_xf * complex(20.0, 20.0)
        vs_exp = vp_exp / 2.0
        self.assertLess(abs(r_xf["_raw_voltages"]["p"] - vp_exp), TOL)
        self.assertLess(abs(r_xf["_raw_voltages"]["s"] - vs_exp), TOL)

    def test_thevenin_norton_and_millman(self) -> None:
        # Thevenin/Norton with active VCCS: Vth=2V, Zth=1 Ohm, IN=2A
        c_th = {
            "elements": [
                {"type": "V", "name": "Vs", "n1": "1", "n2": "0", "value": 12.0},
                {"type": "R", "name": "R1", "n1": "1", "n2": "a", "value": 6.0},
                {"type": "R", "name": "R2", "n1": "a", "n2": "0", "value": 3.0},
                {"type": "VCCS", "name": "G1", "n1": "a", "n2": "0", "nc1": "a", "nc2": "0", "gain": 0.5},
            ]
        }
        res_th = circuit_mna.solve_thevenin_norton(c_th, "a", "0", omega=0.0)
        self.assertAlmostEqual(res_th["V_th"], 2.0, delta=TOL)
        self.assertAlmostEqual(res_th["Z_th"], 1.0, delta=TOL)
        self.assertAlmostEqual(res_th["I_N"], 2.0, delta=TOL)

        # Millman with E+Z, pure Z, current source, and open branch
        branches = [
            {"name": "B1", "E": 10.0, "Z": "2+0j"},
            {"name": "B2", "Z": "0+2j"},
            {"name": "B3", "I": "1+1j"},
            {"name": "B4", "open": True},
        ]
        res_m = circuit_mna.solve_millman(branches, is_ac=True)
        v_exp = (10.0 / 2.0 + complex(1.0, 1.0)) / (0.5 + 1.0 / 2j)
        v_got = complex(res_m["V_AB"]["re"], res_m["V_AB"]["im"])
        self.assertLess(abs(v_got - v_exp), TOL)

    def test_boucherot_and_rifasamento(self) -> None:
        loads = [
            {"name": "M1", "P": 2000.0, "cosphi": 0.8, "type": "ind"},
            {"name": "M2", "P": 1000.0, "Q": 500.0},
        ]
        res = circuit_transients.solve_rifasamento(loads, v_eff=230.0, freq=50.0, target_cosphi=0.95)
        self.assertAlmostEqual(res["P_tot"], 3000.0, delta=TOL)
        self.assertAlmostEqual(res["Q_tot"], 2000.0, delta=TOL)
        self.assertAlmostEqual(res["S_tot"], math.hypot(3000.0, 2000.0), delta=TOL)
        q_after_exp = 3000.0 * math.tan(math.acos(0.95))
        q_c_exp = 2000.0 - q_after_exp
        c_exp = q_c_exp / (2.0 * math.pi * 50.0 * 230.0 ** 2)
        self.assertAlmostEqual(res["Q_C"], q_c_exp, delta=TOL)
        self.assertAlmostEqual(res["C_farad"], c_exp, delta=1e-9)

    def test_transients_rc_rl_and_rlc_all_regimes(self) -> None:
        # 1st-order RC
        rc = circuit_transients.solve_transient({"type": "RC", "R": 1000.0, "C": 1e-3, "V_s": 10.0, "v_c0": 2.0, "times": [0.0, 1.0, 2.0]})
        self.assertAlmostEqual(rc["tau"], 1.0, delta=TOL)
        self.assertAlmostEqual(rc["samples"]["v_C"]["1"], 10.0 - 8.0 * math.exp(-1.0), delta=TOL)

        # 1st-order RL
        rl = circuit_transients.solve_transient({"type": "RL", "R": 5.0, "L": 2.0, "V_s": 20.0, "i_l0": 1.0, "times": [0.0, 0.4]})
        self.assertAlmostEqual(rl["tau"], 0.4, delta=TOL)
        self.assertAlmostEqual(rl["samples"]["i_L"]["0.4"], 4.0 - 3.0 * math.exp(-1.0), delta=TOL)

        # 2nd-order RLC series overdamped + nonzero ICs verified against SymPy Laplace
        over = circuit_transients.solve_transient({"type": "RLC_series", "R": 5.0, "L": 1.0, "C": 0.25, "V_s": 12.0, "v_c0": 3.0, "i_l0": 2.0, "times": [0.5]})
        self.assertEqual(over["regime"], "overdamped")
        import sympy as sp
        t_s, s_s = sp.symbols("t s", real=True, positive=True)
        vc_lap = sp.laplace_transform(sp.sympify(over["v_C_t"], locals={"t": t_s}), t_s, s_s, noconds=True)
        il_lap = sp.laplace_transform(sp.sympify(over["i_L_t"], locals={"t": t_s}), t_s, s_s, noconds=True)
        self.assertAlmostEqual(float(sp.sympify(over["V_C_s"], locals={"s": s_s}).subs(s_s, 3.7)), float(vc_lap.subs(s_s, 3.7)), delta=TOL)
        self.assertAlmostEqual(float(sp.sympify(over["I_L_s"], locals={"s": s_s}).subs(s_s, 3.7)), float(il_lap.subs(s_s, 3.7)), delta=TOL)

        # 2nd-order RLC series critically damped: v_C(t) = 10 - (10 + 20*t)*e^(-2t)
        crit = circuit_transients.solve_transient({"type": "RLC_series", "R": 4.0, "L": 1.0, "C": 0.25, "V_s": 10.0, "times": [0.5]})
        self.assertEqual(crit["regime"], "critically_damped")
        self.assertAlmostEqual(crit["samples"]["v_C"]["0.5"], 10.0 - 20.0 * math.exp(-1.0), delta=TOL)

        # 2nd-order RLC series underdamped: v_C(t) = 10 - e^(-t)*(10*cos(2t) + 5*sin(2t))
        under = circuit_transients.solve_transient({"type": "RLC_series", "R": 2.0, "L": 1.0, "C": 0.2, "V_s": 10.0, "times": [0.5]})
        self.assertEqual(under["regime"], "underdamped")
        self.assertAlmostEqual(under["samples"]["v_C"]["0.5"], 10.0 - math.exp(-0.5) * (10.0 * math.cos(1.0) + 5.0 * math.sin(1.0)), delta=TOL)

        # 2nd-order RLC parallel underdamped: R=1, L=0.5, C=0.5, I_s=0, v_c0=10, i_l0=0 -> alpha=1, wd=sqrt(3)
        par = circuit_transients.solve_transient({"type": "RLC_parallel", "R": 1.0, "L": 0.5, "C": 0.5, "v_c0": 10.0, "times": [0.5]})
        self.assertEqual(par["regime"], "underdamped")
        wd = math.sqrt(3.0)
        # dv0 = -10/(1*0.5) = -20; b1 = 10, b2 = (-20 + 10)/wd = -10/wd
        v_par_exp = math.exp(-0.5) * (10.0 * math.cos(0.5 * wd) - (10.0 / wd) * math.sin(0.5 * wd))
        self.assertAlmostEqual(par["samples"]["v"]["0.5"], v_par_exp, delta=TOL)

    def test_solve_circuit_cli_smoke(self) -> None:
        payload = json.dumps({
            "elements": [
                {"type": "V", "name": "V1", "n1": "1", "n2": "0", "value": 10.0},
                {"type": "R", "name": "R1", "n1": "1", "n2": "0", "value": 5.0},
            ]
        })
        proc = subprocess.run(
            [sys.executable, os.path.join(TOOLS_DIR, "solve_circuit.py"), "dc", "--json", payload],
            capture_output=True,
            text=True,
            check=True,
        )
        out = json.loads(proc.stdout)
        self.assertAlmostEqual(out["node_voltages"]["1"], 10.0, delta=TOL)
        self.assertAlmostEqual(out["branch_currents"]["V1"], -2.0, delta=TOL)


class TestCheckLinksFixtures(unittest.TestCase):
    """Positive and negative fixtures for check_links.py (PDF bounds, HTML/SVG, dispensa vs master, hook)."""

    def test_pdf_bounds_missing_legacy_and_html_rules(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            pdf_dir = os.path.join(tmp, "01) Materiale", "Riferimenti")
            os.makedirs(pdf_dir)
            pdf_path = os.path.join(pdf_dir, "sample.pdf")
            _make_blank_pdf(pdf_path, 3)

            idx_dir = os.path.join(tmp, ".scratch")
            os.makedirs(idx_dir)
            rel_pdf = os.path.relpath(pdf_path, tmp)
            with open(os.path.join(idx_dir, "pdf_index.json"), "w", encoding="utf-8") as f_out:
                json.dump({rel_pdf: {"mtime": 1, "pages": ["p1", "p2", "p3"]}}, f_out)
            pdf_lookup, idx_err = check_links.load_pdf_index(tmp)
            self.assertIsNone(idx_err)

            encoded_pdf = urllib.parse.quote(pdf_path, safe="/:")
            md_path = os.path.join(tmp, "notes.md")
            with open(md_path, "w", encoding="utf-8") as f_out:
                f_out.write(
                    f"[ok](file://{encoded_pdf}#page=2)\n"
                    f"[oob](file://{encoded_pdf}#page=9)\n"
                    f"[zero](file://{encoded_pdf}#page=0)\n"
                    f"[missing](file://{urllib.parse.quote(os.path.join(pdf_dir, 'nope.pdf'), safe='/:')}#page=1)\n"
                    "[legacy](file:///Users/giuseppetrimarchi/Desktop/Elettrotecnica/foo.pdf#page=1)\n"
                )
            errors: list[str] = []
            stats = {"links": 0, "pdf_citations": 0, "html": 0}
            check_links.validate_file(md_path, tmp, pdf_lookup, stats, errors)
            self.assertEqual(len(errors), 4, f"Errori inattesi: {errors}")

            html_bad = os.path.join(tmp, "bad.html")
            with open(html_bad, "w", encoding="utf-8") as f_out:
                f_out.write('<p>Formula $V=RI$ e \\frac{1}{2}</p><svg id="diag"></svg><script>document.getElementById("diag").className = "x";</script>')
            h_errs: list[str] = []
            check_links.validate_file(html_bad, tmp, pdf_lookup, stats, h_errs)
            self.assertGreaterEqual(len(h_errs), 2)

            html_ok = os.path.join(tmp, "ok.html")
            with open(html_ok, "w", encoding="utf-8") as f_out:
                f_out.write('<math style="font-family: math;"><mi>V</mi><mo>=</mo><mi>R</mi><mi>I</mi></math><svg id="diag"></svg><script>document.getElementById("diag").setAttribute("class", "x");</script>')
            ok_errs: list[str] = []
            check_links.validate_file(html_ok, tmp, pdf_lookup, stats, ok_errs)
            self.assertEqual(ok_errs, [])

    def test_dispensa_vs_master_validation(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            disp_typ = os.path.join(tmp, "01_Topic.typ")
            with open(disp_typ, "w", encoding="utf-8") as f_out:
                f_out.write("#table(\n  [Passo 1], [20 min],\n  [Passo 2], [20 min],\n  [*Totale*], [*40 min*],\n)\n")
            _make_blank_pdf(os.path.join(tmp, "01_Topic.pdf"), 2)

            d_errs: list[str] = []
            check_links.validate_dispensa(disp_typ, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, d_errs)
            self.assertGreaterEqual(len(d_errs), 2)

            master_typ = os.path.join(tmp, "Mappa argomenti.typ")
            with open(master_typ, "w", encoding="utf-8") as f_out:
                f_out.write("#table(\n  [Modulo 1], [45 min],\n)\n")
            _make_blank_pdf(os.path.join(tmp, "Mappa argomenti.pdf"), 2)

            m_errs: list[str] = []
            check_links.validate_dispensa(master_typ, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, m_errs)
            self.assertEqual(m_errs, [])

    def test_scheda_gradino_rules(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            typ_dir = os.path.join(tmp, "Typst")
            os.makedirs(typ_dir)
            name = "Gradino 03 - Energia.typ"
            typ = os.path.join(typ_dir, name)
            pdf = os.path.join(tmp, "Gradino 03 - Energia.pdf")
            cov = os.path.join(typ_dir, "coverage.json")
            with open(typ, "w", encoding="utf-8") as f_out:
                f_out.write("= 1. Condensatore\ntesto\n")
            with open(cov, "w", encoding="utf-8") as f_out:
                json.dump({"dispense": {}}, f_out)
            _make_blank_pdf(pdf, 8)
            errs: list[str] = []
            check_links.validate_dispensa(typ, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, errs)
            self.assertTrue(any("4-6 pagine" in e for e in errs), errs)
            self.assertTrue(any("voce mancante" in e for e in errs), errs)

            _make_blank_pdf(pdf, 5)
            with open(cov, "w", encoding="utf-8") as f_out:
                json.dump({"dispense": {name: {}}}, f_out)
            ok: list[str] = []
            check_links.validate_dispensa(typ, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, ok)
            self.assertEqual(ok, [])

    def test_check_stile_flags_ai_patterns(self) -> None:
        import check_stile
        cattivo = "*Regola.* Sembra un groviglio, ma bastano tre idee.\n*Passo 1.* x\n#passo[Passo 2.] y\n"
        r = check_stile.analizza(cattivo)
        self.assertTrue(r["tic"])
        self.assertIn("regola", r["etichette_vietate"])
        self.assertIn("passo 1", r["etichette_vietate"])
        buono = "Il metodo di Millman dà la tensione tra due nodi. Ogni ramo ha una resistenza e un generatore."
        self.assertEqual(check_stile.analizza(buono)["errori"], [])

    def test_check_stile_struttura_scheda(self) -> None:
        import check_stile
        self.assertTrue(any("manca" in e for e in check_stile.struttura("testo senza marcatori")))
        ok = ("// scheda: prima-di-leggere\nQuanto vale? E poi?\n// scheda: segmento\nIdea.\n"
              "// scheda: perche\nPerché?\n// scheda: perche\nPerché?\n// scheda: controllo\nProva.\n"
              "// scheda: da-solo\nEsercizio.\n// scheda: autotest\nDomande.\n// scheda: soluzioni\nRisposte.\n")
        self.assertEqual(check_stile.struttura(ok), [])
        self.assertTrue(any("decimale" in e for e in check_stile.struttura(ok + "$x = 0.5$\n")))
        self.assertEqual(check_stile.struttura(ok + '$x = "0,5"$\n'), [])

    def test_sezioni_con_analogia_required(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            typ_dir = os.path.join(tmp, "Typst")
            os.makedirs(typ_dir)
            name = "09.1 - Prova.typ"
            with open(os.path.join(typ_dir, name), "w", encoding="utf-8") as f_out:
                f_out.write(
                    "= 1. Resistori\n#analogia-box(\"Analogia: tubo\")[x]\n== 1.1 Serie\ntesto\n"
                    "= 2. Induttori\n== 2.1 Serie\ntesto\n== 2.2 Condensatori\n#analogia-box(\"Analogia: serbatoio\")[y]\n"
                    "= 3. Ultima\ntesto\n= Bibliografia\n#analogia-box(\"fuori\")[z]\n"
                )
            _make_blank_pdf(os.path.join(tmp, "09.1 - Prova.pdf"), 2)
            cov = {"dispense": {name: {"sezioni_con_analogia": ["1", "2.1", "2.2", "3", "4"]}}}
            with open(os.path.join(typ_dir, "coverage.json"), "w", encoding="utf-8") as f_out:
                json.dump(cov, f_out)

            errs: list[str] = []
            check_links.validate_dispensa(os.path.join(typ_dir, name), tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, errs)
            analogia_errs = [e for e in errs if "analogia" in e.lower()]
            self.assertEqual(len(analogia_errs), 3, errs)
            self.assertTrue(any("2.1 Serie" in e for e in analogia_errs))
            self.assertTrue(any("= 3. Ultima" in e for e in analogia_errs))
            self.assertTrue(any("'4'" in e and "assente" in e for e in analogia_errs))

    def test_no_typst_overrides_outside_stile(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            disp_dir = os.path.join(tmp, "03) Dispense", "Typst")
            os.makedirs(disp_dir)
            stile = os.path.join(disp_dir, "_stile.typ")
            with open(stile, "w", encoding="utf-8") as f_out:
                f_out.write("#set text(size: 10.5pt)\n")
            s_errs: list[str] = []
            check_links.validate_file(stile, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, s_errs)
            self.assertEqual(s_errs, [])

            bad_typ = os.path.join(disp_dir, "02 - Test.typ")
            with open(bad_typ, "w", encoding="utf-8") as f_out:
                f_out.write('#set text(size: 8pt)\n#table(\n  inset: 2pt,\n  [A], [B],\n)\n#note("Bad")[*bold*]\n')
            b_errs: list[str] = []
            check_links.validate_file(bad_typ, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, b_errs)
            self.assertTrue(any("Override tipografico vietato" in err for err in b_errs))
            self.assertTrue(any("Box #note/#important/#attention vietato" in err for err in b_errs))
            self.assertTrue(any("Grassetto *...* vietato" in err for err in b_errs))

            space_md = os.path.join(disp_dir, "space.md")
            with open(space_md, "w", encoding="utf-8") as f_out:
                f_out.write("[bad](file://" + tmp + "/with space.pdf#page=1)\n")
            s_space_errs: list[str] = []
            check_links.validate_file(space_md, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, s_space_errs)
            self.assertTrue(any("Spazio non codificato" in err for err in s_space_errs))

            cli_schema = subprocess.run(
                [sys.executable, "-B", os.path.join(TOOLS_DIR, "solve_circuit.py"), "--schema"],
                capture_output=True,
                text=True,
            )
            self.assertEqual(cli_schema.returncode, 0, cli_schema.stderr)
            self.assertIn("millman", cli_schema.stdout)

            jargon_md = os.path.join(tmp, "piano-di-studi.md")
            with open(jargon_md, "w", encoding="utf-8") as f_out:
                f_out.write("Unita U01 con metrica M1 e Backward fading (KLM-GOMS).\n")
            j_errs: list[str] = []
            check_links.validate_file(jargon_md, tmp, {}, {"links": 0, "pdf_citations": 0, "html": 0}, j_errs)
            self.assertTrue(any("Sigla/gergo AI vietato" in err for err in j_errs))

    def test_audit_guards_master_coverage_and_residual(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            disp_root = os.path.join(tmp, "03) Dispense")
            typ_dir = os.path.join(disp_root, "Typst")
            os.makedirs(typ_dir)
            mat_dir = os.path.join(tmp, "01) Materiale", "Teoria")
            os.makedirs(mat_dir)
            _make_blank_pdf(os.path.join(mat_dir, "teoria-01-bipoli.pdf"), 4)
            _make_blank_pdf(os.path.join(mat_dir, "Trifase_Cap-01.pdf"), 2)
            with open(os.path.join(typ_dir, "coverage.json"), "w", encoding="utf-8") as cf:
                json.dump(
                    {"dispense": {"02a - Test.typ": {"required_teoria": ["teoria-01"], "min_figures": 1}}},
                    cf,
                )

            master_typ = os.path.join(typ_dir, "Mappa argomenti.typ")
            with open(master_typ, "w", encoding="utf-8") as f_out:
                f_out.write("#link(\"file://" + tmp + "/01%29%20Materiale/Teoria/teoria-01-bipoli.pdf#page=1\")[t1]\n")
            _make_blank_pdf(os.path.join(disp_root, "Mappa argomenti.pdf"), 2)
            m_errs: list[str] = []
            check_links.validate_master(master_typ, tmp, {"01) materiale/teoria/teoria-01-bipoli.pdf": 4}, {"links": 0, "pdf_citations": 0, "html": 0}, m_errs)
            self.assertEqual(m_errs, [])

            bad_typ = os.path.join(typ_dir, "02a - Test.typ")
            with open(bad_typ, "w", encoding="utf-8") as f_out:
                f_out.write(
                    '#pagebreak()\n'
                    '#strong[Bold]\n'
                    '#text(\n  size: 8pt,\n)[small]\n'
                    '#link("file://' + tmp + '/01%29%20Materiale/Teoria/Trifase_Cap-01.pdf#page=1")[tri]\n'
                    '$\n 2 * 3 = 6\n$\n'
                )
            _make_blank_pdf(os.path.join(disp_root, "02a - Test.pdf"), 2)
            d_errs: list[str] = []
            check_links.validate_dispensa(
                bad_typ,
                tmp,
                {"01) materiale/teoria/teoria-01-bipoli.pdf": 4, "01) materiale/teoria/trifase_cap-01.pdf": 2},
                {"links": 0, "pdf_citations": 0, "html": 0},
                d_errs,
            )
            self.assertTrue(any("#pagebreak()" in err for err in d_errs))
            self.assertTrue(any("#strong" in err for err in d_errs))
            self.assertTrue(any("Override tipografico" in err for err in d_errs))
            self.assertTrue(any("Riferimento Trifase" in err for err in d_errs))
            self.assertTrue(any("manca link a teoria-01" in err for err in d_errs))
            self.assertTrue(any("immagini (< 1" in err for err in d_errs))
            self.assertFalse(any("Grassetto *...* vietato" in err for err in d_errs))

    def test_hook_empty_payload_missing_index_and_broken_link(self) -> None:
        script = os.path.join(TOOLS_DIR, "check_links.py")
        # Empty stdin payload -> exit 0, stdout {}
        proc_empty = subprocess.run([sys.executable, script, "--hook"], input="", capture_output=True, text=True)
        self.assertEqual(proc_empty.returncode, 0)
        self.assertEqual(proc_empty.stdout.strip(), "{}")

        # Broken link in a temporary file inside repo (cleaned up immediately) -> exit 2
        tmp_md = os.path.join(REPO_ROOT, ".tmp_hook_test.md")
        try:
            with open(tmp_md, "w", encoding="utf-8") as f_out:
                f_out.write("[broken](file:///Users/giuseppetrimarchi/Desktop/missing.pdf#page=1)\n")
            payload = json.dumps({"tool_input": {"Path": tmp_md}})
            proc_bad = subprocess.run([sys.executable, script, "--hook"], input=payload, capture_output=True, text=True)
            self.assertEqual(proc_bad.returncode, 2)
            self.assertEqual(proc_bad.stdout.strip(), "{}")
            self.assertIn("FAIL:", proc_bad.stderr)
        finally:
            if os.path.exists(tmp_md):
                os.remove(tmp_md)

        # Missing pdf_index.json during bootstrap -> hook returns 0 on valid file
        with tempfile.TemporaryDirectory() as tmp:
            tools_sub = os.path.join(tmp, "02) Tools")
            os.makedirs(tools_sub)
            hook_copy = os.path.join(tools_sub, "check_links.py")
            with open(script, "r", encoding="utf-8") as src, open(hook_copy, "w", encoding="utf-8") as dst:
                dst.write(src.read())
            ok_md = os.path.join(tmp, "readme.md")
            with open(ok_md, "w", encoding="utf-8") as f_out:
                f_out.write("# Bootstrap ok\n")
            payload = json.dumps({"tool_input": {"Path": ok_md}})
            proc_boot = subprocess.run([sys.executable, hook_copy, "--hook"], input=payload, capture_output=True, text=True)
            self.assertEqual(proc_boot.returncode, 0, proc_boot.stderr)
            self.assertEqual(proc_boot.stdout.strip(), "{}")


class TestSearchAndSyncHelpers(unittest.TestCase):
    """Helper tests for search_materiale.py and sync_portale.py."""

    def test_search_materiale_page_spec_and_sofia_gregorio(self) -> None:
        self.assertEqual(search_materiale.parse_page_spec("1,3-5,3", 10), [1, 3, 4, 5])
        with self.assertRaises(ValueError):
            search_materiale.parse_page_spec("0", 10)
        with self.assertRaises(ValueError):
            search_materiale.parse_page_spec("11", 10)

        idx = search_materiale.load_or_build_index(REPO_ROOT, force_rebuild=False)
        key = search_materiale.resolve_pdf_key(idx, "Sofia Gregorio")
        self.assertIn("sofia gregorio", idx[key]["pages"][0].lower())

    def test_sync_portale_filters_trifase_and_years(self) -> None:
        appunti_html = (
            "<h2>Elettrotecnica</h2>"
            '<a href="/files/Cap1_DC.pdf">Cap 1 DC</a>'
            '<a href="/files/Trifase_Cap-1.pdf">Trifase 1</a>'
            "<h2>Sistemi Elettrici</h2>"
            '<a href="/files/Sistemi_1.pdf">Sistemi</a>'
        )
        teoria = sync_portale.parse_monofase_teoria(appunti_html)
        self.assertEqual([t["local_name"] for t in teoria], ["Cap1_DC.pdf"])

        compiti_html = (
            "<h3>Errata</h3>"
            '<a href="/c/Elenco-Errori-Compiti_20231121.pdf">Errata</a>'
            "<h3>2019</h3>"
            '<a href="/c/Compito_2019.pdf">Compito 2019</a>'
            "<h3>2024</h3>"
            '<a href="/c/Compito_2024.pdf">Compito 2024</a>'
            '<a href="/c/alt/Compito_2024.pdf">Compito 2024 bis</a>'
        )
        compiti = sync_portale.parse_compiti(compiti_html, since=2021)
        names = [c["local_name"] for c in compiti]
        self.assertIn("Elenco-Errori-Compiti_20231121.pdf", names)
        self.assertIn("Compito_2024.pdf", names)
        self.assertIn("Compito_2024_2024_2.pdf", names)
        self.assertNotIn("Compito_2019.pdf", names)

        by_url, by_filename = sync_portale.load_manifest(REPO_ROOT)
        self.assertEqual(len(by_url), 75)
        self.assertIn("Elenco-Errori-Compiti_20231121.pdf", by_filename)
        self.assertEqual(
            by_filename["Elenco-Errori-Compiti_20231121.pdf"],
            "01) Materiale/Riferimenti/errata-compiti.pdf",
        )


class TestLayoutValidator(unittest.TestCase):
    def test_real_dispense_pass_and_cramped_pdf_fails(self) -> None:
        stile_src = os.path.join(REPO_ROOT, "03) Dispense", "Typst", "_stile.typ")
        with tempfile.TemporaryDirectory() as tmp:
            with open(stile_src, "r", encoding="utf-8") as f_in, open(os.path.join(tmp, "_stile.typ"), "w", encoding="utf-8") as f_out:
                f_out.write(f_in.read())
            sample_typ = os.path.join(tmp, "sample.typ")
            sample_pdf = os.path.join(tmp, "sample.pdf")
            with open(sample_typ, "w", encoding="utf-8") as f_out:
                f_out.write(
                    '#import "_stile.typ": *\n'
                    '#show: dispensa-doc.with(title: "Bipoli Lineari", short-title: "Elettrotecnica")\n'
                    '#analogia-box("Analogia")[Un circuito in corrente continua e simile a un impianto idraulico.]\n'
                    '= 1. Convenzioni\n'
                    + "\n".join(f"1. Passaggio numero {i} con spiegazione chiara delle relazioni ai morsetti del componente.\n" for i in range(1, 14))
                )
            subprocess.run(["typst", "compile", sample_typ, sample_pdf], check=True, capture_output=True)
            _, d_errs = check_layout.check_pdf_layout(sample_pdf, profile="handout")
            self.assertEqual(d_errs, [])

            cramped_typ = os.path.join(tmp, "cramped.typ")
            cramped_pdf = os.path.join(tmp, "cramped.pdf")
            with open(cramped_typ, "w", encoding="utf-8") as f_out:
                f_out.write(
                    '#set page(paper: "a4", margin: 1cm)\n'
                    '#set text(size: 9pt)\n'
                    '#set par(leading: 0.25em, spacing: 0.25em)\n'
                    + "\n".join(f"Riga compressa numero {i} con testo continuo per testare il rilevamento.\n" for i in range(1, 20))
                )
            subprocess.run(["typst", "compile", cramped_typ, cramped_pdf], check=True, capture_output=True)
            _, bad_errs = check_layout.check_pdf_layout(cramped_pdf, profile="handout")
            self.assertGreater(len(bad_errs), 0)

    def test_pre_commit_exempts_renamed_dispense_dir(self) -> None:
        hook_path = os.path.join(REPO_ROOT, "hooks", "git", "pre-commit")
        self.assertTrue(os.path.isfile(hook_path), "hooks/git/pre-commit mancante (core.hooksPath = hooks/git)")
        with open(hook_path, "r", encoding="utf-8") as f_in:
            hook_txt = f_in.read()
        self.assertIn('"03) Dispense/"*', hook_txt)
        self.assertNotIn('"04) Dispense/"*', hook_txt)

    def test_commit_msg_hook_enforces_scopes(self) -> None:
        hook_path = os.path.join(REPO_ROOT, "hooks", "git", "commit-msg")
        self.assertTrue(os.path.isfile(hook_path))
        with tempfile.TemporaryDirectory() as tmp:
            msg = os.path.join(tmp, "msg")
            for subject, ok in [("feat(tools): add check", True), ("feat: no scope", False), ("feat(web): bad scope", False)]:
                with open(msg, "w", encoding="utf-8") as f_out:
                    f_out.write(subject + "\n")
                rc = subprocess.run(["sh", hook_path, msg], capture_output=True, cwd=REPO_ROOT).returncode
                self.assertEqual(rc == 0, ok, subject)


if __name__ == "__main__":
    unittest.main()
