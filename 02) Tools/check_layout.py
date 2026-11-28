#!/usr/bin/env python3
"""Deterministic PDF vertical-breathing and margin validator (Butterick + WCAG 2.2 AA).

Measures real rendered line bounding boxes via `pdftotext -bbox-layout` + `pypdf`:
  - Butterick Practical Typography: line spacing 120%-145% (1.22x+ for handouts), generous margins.
  - WCAG 2.2 SC 1.4.12 resilience: non-colliding vertical gaps and safe page boundaries.
"""

from __future__ import annotations

import argparse
import os
import statistics
import subprocess
import sys
import xml.etree.ElementTree as ET

from pypdf import PdfReader

PROFILES = {
    "handout": {
        "min_ratio": 1.22,
        "min_gap": 2.2,
        "min_side_margin": 36.0,
        "min_vert_margin": 18.0,
        "min_last_fill": 10.0,
    },
    "formulario": {
        "min_ratio": 1.15,
        "min_gap": 1.1,
        "min_side_margin": 24.0,
        "min_vert_margin": 18.0,
        "min_last_fill": 15.0,
    },
}


def _extract_page_boxes(pdf_path: str, page_num: int, page_w: float, page_h: float, profile: str) -> dict:
    xml_raw = subprocess.check_output(
        ["pdftotext", "-f", str(page_num), "-l", str(page_num), "-bbox-layout", pdf_path, "-"],
        stderr=subprocess.DEVNULL,
    ).decode("utf-8", errors="replace")
    root = ET.fromstring(xml_raw)
    ns = {"x": "http://www.w3.org/1999/xhtml"}

    all_boxes = []
    body_boxes = []
    for line in root.findall(".//x:line", ns):
        x0 = float(line.attrib["xMin"])
        y0 = float(line.attrib["yMin"])
        x1 = float(line.attrib["xMax"])
        y1 = float(line.attrib["yMax"])
        txt = " ".join((w.text or "") for w in line.findall("x:word", ns)).strip()
        if not txt or (y1 - y0) <= 0.5:
            continue
        all_boxes.append((x0, y0, x1, y1, txt))
        # Exclude top running header and bottom running footer from vertical rhythm checks.
        if y0 > 46.0 and y1 < page_h - 40.0:
            body_boxes.append((x0, y0, x1, y1, txt))

    if not body_boxes:
        return {"empty": True, "page": page_num}

    streams = [body_boxes]
    if profile == "formulario":
        mid = page_w * 0.48
        left = [b for b in body_boxes if b[0] < mid and b[2] <= page_w * 0.54]
        right = [b for b in body_boxes if b[0] >= mid * 0.92]
        if left and right:
            streams = [left, right]

    steps, gaps, line_heights = [], [], []
    for stream in streams:
        # Filter out math subscripts (< 7.2 pt) and pure diacritic/radical lines (e.g. dot accent, sqrt bar).
        prose_stream = [b for b in stream if (b[3] - b[1]) >= 7.2 and any(ch.isalnum() for ch in b[4])]
        stream_sorted = sorted(prose_stream, key=lambda b: (b[1], b[0]))
        rows: list[list[tuple[float, float, float, float, str]]] = []
        for box in stream_sorted:
            if not rows or abs(box[1] - rows[-1][0][1]) > 4.5:
                rows.append([box])
            else:
                rows[-1].append(box)
        prose_rows = [row for row in rows if len(row) < 3]
        active_rows = prose_rows if len(prose_rows) >= 2 else rows
        merged = []
        for row in active_rows:
            ry0 = min(b[1] for b in row)
            ry1 = max(b[3] for b in row)
            merged.append((ry0, ry1, ry1 - ry0))
        for ry0, ry1, rh in merged:
            if 7.2 <= rh <= 20.0:
                line_heights.append(rh)
        for i in range(len(merged) - 1):
            step = merged[i + 1][0] - merged[i][0]
            gap = merged[i + 1][0] - merged[i][1]
            # Consider prose/list/heading transitions (skip huge empty section jumps > 40 pt).
            if 6.0 <= step <= 40.0:
                steps.append(step)
            if -2.0 <= gap <= 25.0:
                gaps.append(gap)

    med_h = statistics.median(line_heights) if line_heights else 10.0
    med_step = statistics.median(steps) if steps else med_h
    med_gap = statistics.median(gaps) if gaps else 0.0
    ratio = med_step / med_h if med_h else 0.0

    min_x = min(b[0] for b in all_boxes)
    max_x = max(b[2] for b in all_boxes)
    min_y = min(b[1] for b in all_boxes)
    max_y = max(b[3] for b in all_boxes)
    used_h = max(b[3] for b in body_boxes) - min(b[1] for b in body_boxes)
    fill_pct = (used_h / max(1.0, page_h - 90.0)) * 100.0

    return {
        "empty": False,
        "page": page_num,
        "med_h": med_h,
        "med_step": med_step,
        "ratio": ratio,
        "med_gap": med_gap,
        "left_margin": min_x,
        "right_margin": page_w - max_x,
        "top_margin": min_y,
        "bottom_margin": page_h - max_y,
        "fill_pct": fill_pct,
    }


def check_pdf_layout(pdf_path: str, profile: str = "handout") -> tuple[list[dict], list[str]]:
    if profile not in PROFILES:
        raise ValueError(f"Profilo sconosciuto: {profile}")
    rules = PROFILES[profile]
    reader = PdfReader(pdf_path)
    n_pages = len(reader.pages)
    rows: list[dict] = []
    errors: list[str] = []

    for idx, page in enumerate(reader.pages, 1):
        box = page.mediabox
        w, h = float(box.width), float(box.height)
        m = _extract_page_boxes(pdf_path, idx, w, h, profile)
        rows.append(m)
        if m.get("empty"):
            errors.append(f"p.{idx}: pagina priva di testo body")
            continue
        if m["ratio"] < rules["min_ratio"]:
            errors.append(
                f"p.{idx}: rapporto passo/riga {m['ratio']:.2f}x < {rules['min_ratio']:.2f}x (med_step={m['med_step']:.2f}pt, med_h={m['med_h']:.2f}pt)"
            )
        if m["med_gap"] < rules["min_gap"]:
            errors.append(f"p.{idx}: gap mediano {m['med_gap']:.2f}pt < {rules['min_gap']:.2f}pt")
        if m["left_margin"] < rules["min_side_margin"] or m["right_margin"] < rules["min_side_margin"]:
            errors.append(
                f"p.{idx}: margine laterale stretto (L={m['left_margin']:.1f}pt, R={m['right_margin']:.1f}pt < {rules['min_side_margin']}pt)"
            )
        if m["top_margin"] < rules["min_vert_margin"] or m["bottom_margin"] < rules["min_vert_margin"]:
            errors.append(
                f"p.{idx}: margine verticale stretto (T={m['top_margin']:.1f}pt, B={m['bottom_margin']:.1f}pt < {rules['min_vert_margin']}pt)"
            )
        if idx == n_pages and m["fill_pct"] < rules["min_last_fill"]:
            errors.append(f"p.{idx}: ultima pagina quasi vuota ({m['fill_pct']:.1f}% < {rules['min_last_fill']}%)")

    return rows, errors


def main() -> None:
    parser = argparse.ArgumentParser(description="Verifica deterministica respiro verticale e margini PDF (Butterick + WCAG AA).")
    parser.add_argument("pdf", help="Percorso del PDF compilato da verificare")
    parser.add_argument("--profile", choices=sorted(PROFILES.keys()), default="handout", help="Profilo soglie (default: handout)")
    args = parser.parse_args()

    if not os.path.isfile(args.pdf):
        print(f"FAIL: File non trovato: {args.pdf}", file=sys.stderr)
        sys.exit(1)

    rows, errors = check_pdf_layout(args.pdf, profile=args.profile)
    print(f"Layout check ({args.profile}): {args.pdf}")
    for m in rows:
        if m.get("empty"):
            print(f"  p.{m['page']}: EMPTY")
        else:
            print(
                f"  p.{m['page']}: ratio={m['ratio']:.2f}x | gap={m['med_gap']:.2f}pt | "
                f"margins(L={m['left_margin']:.0f},R={m['right_margin']:.0f},T={m['top_margin']:.0f},B={m['bottom_margin']:.0f})pt | fill={m['fill_pct']:.0f}%"
            )

    if errors:
        print(f"FAIL: {len(errors)} violazioni rilevate:")
        for e in errors:
            print(f"  - {e}")
        sys.exit(1)

    print(f"PASS: Tutti i {len(rows)} fogli rispettano le soglie {args.profile} (Butterick + WCAG 2.2 AA).")
    sys.exit(0)


if __name__ == "__main__":
    main()
