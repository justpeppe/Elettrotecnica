#!/usr/bin/env python3
"""Unit tests for circuit_verify (topology linter + SVG preview) and solve_circuit verify CLI."""

import json
import os
import subprocess
import sys
import tempfile
import unittest

TOOLS_DIR = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, TOOLS_DIR)

from circuit_verify import lint_netlist, render_netlist_svg


class TestCircuitVerify(unittest.TestCase):
    def test_valid_netlist_passes_and_renders_svg(self) -> None:
        spec = {
            "elements": [
                {"type": "V", "name": "E1", "n1": "a", "n2": "0", "value": 12.0},
                {"type": "R", "name": "R1", "n1": "a", "n2": "b", "value": 4.0},
                {"type": "R", "name": "R2", "n1": "b", "n2": "0", "value": 2.0},
            ]
        }
        res = lint_netlist(spec)
        self.assertTrue(res["ok"])
        self.assertEqual(res["errors"], [])
        self.assertEqual(res["node_count"], 3)
        self.assertEqual(res["element_count"], 3)

        with tempfile.TemporaryDirectory() as tmp:
            svg_path = os.path.join(tmp, "preview.svg")
            out = render_netlist_svg(spec, svg_path)
            self.assertTrue(os.path.exists(out))
            with open(out, "r", encoding="utf-8") as f_in:
                svg = f_in.read()
            self.assertIn("<svg", svg)
            self.assertIn("E1=12.0", svg)
            self.assertIn("R1=4.0", svg)

    def test_catches_floating_short_parallel_v_and_missing_ground(self) -> None:
        bad_spec = {
            "elements": [
                {"type": "V", "name": "E1", "n1": "a", "n2": "b", "value": 10.0},
                {"type": "V", "name": "E2", "n1": "b", "n2": "a", "value": 5.0},
                {"type": "R", "name": "R1", "n1": "a", "n2": "a", "value": 3.0},
                {"type": "R", "name": "R2", "n1": "b", "n2": "c", "value": 6.0},
            ]
        }
        res = lint_netlist(bad_spec)
        self.assertFalse(res["ok"])
        joined = "\n".join(res["errors"])
        self.assertIn("massa", joined)
        self.assertIn("parallelo", joined)
        self.assertIn("corto", joined)
        self.assertIn("floating", joined)

    def test_cli_verify_and_preview(self) -> None:
        spec = {
            "elements": [
                {"type": "V", "name": "E1", "n1": "a", "n2": "0", "value": 10.0},
                {"type": "R", "name": "R1", "n1": "a", "n2": "0", "value": 5.0},
            ]
        }
        with tempfile.TemporaryDirectory() as tmp:
            svg_path = os.path.join(tmp, "net.svg")
            proc = subprocess.run(
                [
                    sys.executable,
                    "-B",
                    os.path.join(TOOLS_DIR, "solve_circuit.py"),
                    "verify",
                    "--json",
                    json.dumps(spec),
                    "--preview",
                    svg_path,
                ],
                capture_output=True,
                text=True,
                check=False,
            )
            self.assertEqual(proc.returncode, 0, proc.stderr)
            payload = json.loads(proc.stdout)
            self.assertTrue(payload["ok"])
            self.assertTrue(os.path.exists(svg_path))


if __name__ == "__main__":
    unittest.main()
