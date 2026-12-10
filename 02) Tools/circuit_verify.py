#!/usr/bin/env python3
"""Topology linter and zero-dependency SVG preview for circuit netlists."""

from collections import defaultdict, deque
from html import escape
import math
import os
from typing import Any


def _format_value(elem: dict[str, Any]) -> str:
    etype = str(elem.get("type", "")).upper()
    if etype in ("VCVS", "VCCS", "CCVS", "CCCS"):
        gain = elem.get("gain", "?")
        ctrl = elem.get("ctrl")
        if ctrl:
            return f"g={gain} ({ctrl})"
        return f"g={gain} ({elem.get('nc1','?')}-{elem.get('nc2','?')})"
    if etype == "MUTUAL":
        return f"L1={elem.get('L1')}, L2={elem.get('L2')}, M={elem.get('M')}"
    if etype == "XFMR":
        return f"n={elem.get('n')}"
    val = elem.get("value", "?")
    if isinstance(val, dict):
        return f"{val.get('mag', '?')}∠{val.get('phase_deg', 0)}°"
    return str(val)


def _extract_branches(elem: dict[str, Any]) -> list[tuple[str, str, str]]:
    """Return list of (n1, n2, suffix) branches for a netlist element."""
    etype = str(elem.get("type", "")).upper()
    if etype in ("MUTUAL", "XFMR"):
        return [
            (str(elem.get("p1", "")), str(elem.get("p2", "")), "prim"),
            (str(elem.get("s1", "")), str(elem.get("s2", "")), "sec"),
        ]
    return [(str(elem.get("n1", "")), str(elem.get("n2", "")), "")]


def lint_netlist(spec: dict[str, Any]) -> dict[str, Any]:
    """Validate netlist topology before MNA solving to catch AI transcription bugs."""
    elements = spec.get("elements")
    errors: list[str] = []
    warnings: list[str] = []

    if not isinstance(elements, list) or not elements:
        return {
            "ok": False,
            "errors": ["Netlist vuota o campo 'elements' mancante."],
            "warnings": [],
            "node_count": 0,
            "element_count": 0,
        }

    seen_names: set[str] = set()
    adj: dict[str, list[str]] = defaultdict(list)
    degree: dict[str, int] = defaultdict(int)
    v_pairs: dict[tuple[str, str], list[str]] = defaultdict(list)
    all_nodes: set[str] = set()

    for idx, elem in enumerate(elements):
        etype = str(elem.get("type", "")).upper()
        name = str(elem.get("name", f"elem_{idx}"))

        if name in seen_names:
            errors.append(f"Nome componente duplicato: '{name}'.")
        seen_names.add(name)

        for n1, n2, suffix in _extract_branches(elem):
            label = f"{name}({suffix})" if suffix else name
            if not n1 or not n2:
                errors.append(f"Nodo mancante in '{label}'.")
                continue
            all_nodes.add(n1)
            all_nodes.add(n2)
            if n1 == n2:
                errors.append(f"Componente in corto su stesso nodo: '{label}' ({n1} -> {n2}).")
            adj[n1].append(n2)
            adj[n2].append(n1)
            degree[n1] += 1
            degree[n2] += 1

            if etype == "V":
                pair = tuple(sorted((n1, n2)))
                v_pairs[pair].append(name)

    if "0" not in all_nodes:
        errors.append("Nodo di riferimento '0' (massa) assente nella netlist.")

    for pair, names in v_pairs.items():
        if len(names) > 1:
            errors.append(
                f"Generatori ideali di tensione in parallelo tra {pair[0]} e {pair[1]}: {', '.join(names)}."
            )

    for node, deg in sorted(degree.items()):
        if deg < 2:
            errors.append(f"Nodo appeso (floating, grado {deg}): '{node}'.")

    # Check connectivity from ground node "0".
    if "0" in all_nodes:
        visited: set[str] = {"0"}
        queue: deque[str] = deque(["0"])
        while queue:
            cur = queue.popleft()
            for nxt in adj[cur]:
                if nxt not in visited:
                    visited.add(nxt)
                    queue.append(nxt)
        disconnected = sorted(all_nodes - visited)
        if disconnected:
            warnings.append(
                f"Nodi non connessi galvanicamente al nodo '0': {', '.join(disconnected)}."
            )

    return {
        "ok": len(errors) == 0,
        "errors": errors,
        "warnings": warnings,
        "node_count": len(all_nodes),
        "element_count": len(elements),
    }


def render_netlist_svg(spec: dict[str, Any], out_path: str) -> str:
    """Render a clean zero-dependency SVG topology preview for fast visual verification."""
    elements = spec.get("elements", [])
    nodes_set: set[str] = set()
    edges: list[dict[str, Any]] = []

    for idx, elem in enumerate(elements):
        etype = str(elem.get("type", "")).upper()
        name = str(elem.get("name", f"E{idx}"))
        val_str = _format_value(elem)
        for n1, n2, suffix in _extract_branches(elem):
            if not n1 or not n2:
                continue
            nodes_set.add(n1)
            nodes_set.add(n2)
            label = f"{name}[{suffix}]={val_str}" if suffix else f"{name}={val_str}"
            edges.append({"n1": n1, "n2": n2, "type": etype, "label": label})

    # Place ground "0" at bottom, other nodes evenly around a circle.
    other_nodes = sorted(n for n in nodes_set if n != "0")
    ordered_nodes = (["0"] if "0" in nodes_set else []) + other_nodes

    width, height = 760, 520
    cx, cy = width / 2.0, height / 2.0 + 10.0
    radius = 175.0
    coords: dict[str, tuple[float, float]] = {}

    total = max(len(ordered_nodes), 1)
    for i, node in enumerate(ordered_nodes):
        angle = math.pi / 2.0 + (2.0 * math.pi * i) / total
        coords[node] = (cx + radius * math.cos(angle), cy + radius * math.sin(angle))

    # Group parallel edges between the same unordered node pair so curves do not overlap.
    pair_counts: dict[tuple[str, str], int] = defaultdict(int)
    pair_seen: dict[tuple[str, str], int] = defaultdict(int)
    for e in edges:
        pair_counts[tuple(sorted((e["n1"], e["n2"])))] += 1

    color_map = {
        "V": "#c0392b",
        "I": "#d35400",
        "VCVS": "#2980b9",
        "VCCS": "#2980b9",
        "CCVS": "#2980b9",
        "CCCS": "#2980b9",
        "MUTUAL": "#8e44ad",
        "XFMR": "#8e44ad",
    }

    svg_lines = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}">',
        '  <defs>',
        '    <marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">',
        '      <path d="M 0 1 L 10 5 L 0 9 z" fill="#444"/>',
        '    </marker>',
        '  </defs>',
        f'  <rect width="{width}" height="{height}" fill="#fafafa"/>',
        '  <text x="20" y="28" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Verifica Topologia Netlist (n1 -&gt; n2)</text>',
        '  <text x="20" y="46" font-family="sans-serif" font-size="11" fill="#666">Rosso/Arancio: generatori indipendenti | Blu: controllati | Grigio: passivi | Viola: mutui/xfmr</text>',
    ]

    for e in edges:
        n1, n2 = e["n1"], e["n2"]
        x1, y1 = coords[n1]
        x2, y2 = coords[n2]
        pair = tuple(sorted((n1, n2)))
        k = pair_seen[pair]
        pair_seen[pair] += 1
        cnt = pair_counts[pair]
        color = color_map.get(e["type"], "#2c3e50")
        directed = e["type"] in ("V", "I", "VCVS", "VCCS", "CCVS", "CCCS")
        marker = ' marker-end="url(#arrow)"' if directed else ""

        dx, dy = x2 - x1, y2 - y1
        dist = math.hypot(dx, dy) or 1.0
        # Pull endpoints back from node circle radius.
        ux, uy = dx / dist, dy / dist
        sx, sy = x1 + ux * 22.0, y1 + uy * 22.0
        ex, ey = x2 - ux * 22.0, y2 - uy * 22.0

        # Offset control point perpendicular to edge for parallel branches.
        offset = (k - (cnt - 1) / 2.0) * 58.0
        mx, my = (sx + ex) / 2.0, (sy + ey) / 2.0
        nx, ny = -uy, ux
        ctrl_x, ctrl_y = mx + nx * offset, my + ny * offset
        lbl_x, lbl_y = (sx + 2 * ctrl_x + ex) / 4.0, (sy + 2 * ctrl_y + ey) / 4.0

        svg_lines.append(
            f'  <path d="M {sx:.1f} {sy:.1f} Q {ctrl_x:.1f} {ctrl_y:.1f} {ex:.1f} {ey:.1f}" '
            f'fill="none" stroke="{color}" stroke-width="2.2"{marker}/>'
        )
        lbl = escape(e["label"])
        box_w = max(56, len(e["label"]) * 6.8 + 12)
        svg_lines.append(
            f'  <rect x="{lbl_x - box_w/2:.1f}" y="{lbl_y - 10:.1f}" width="{box_w:.1f}" height="20" '
            f'rx="4" fill="#ffffff" stroke="{color}" stroke-width="1"/>'
        )
        svg_lines.append(
            f'  <text x="{lbl_x:.1f}" y="{lbl_y + 4:.1f}" text-anchor="middle" '
            f'font-family="monospace" font-size="11" fill="#111">{lbl}</text>'
        )

    for node, (nx, ny) in coords.items():
        fill = "#111111" if node == "0" else "#ffffff"
        text_fill = "#ffffff" if node == "0" else "#111111"
        svg_lines.append(
            f'  <circle cx="{nx:.1f}" cy="{ny:.1f}" r="18" fill="{fill}" stroke="#111111" stroke-width="2"/>'
        )
        svg_lines.append(
            f'  <text x="{nx:.1f}" y="{ny + 4:.1f}" text-anchor="middle" '
            f'font-family="sans-serif" font-size="12" font-weight="bold" fill="{text_fill}">{escape(node)}</text>'
        )

    svg_lines.append("</svg>")

    parent = os.path.dirname(os.path.abspath(out_path))
    if parent:
        os.makedirs(parent, exist_ok=True)
    with open(out_path, "w", encoding="utf-8") as f_out:
        f_out.write("\n".join(svg_lines) + "\n")
    return out_path
