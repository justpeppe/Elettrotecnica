#!/usr/bin/env python3
"""Renders PDF pages with mtime cache, decimal coordinate --grid preview (150 DPI), and 300 DPI --crop."""

import argparse
import os
import shutil
import subprocess


def _is_fresh(target_path: str, source_path: str) -> bool:
    return os.path.isfile(target_path) and os.path.getmtime(target_path) >= os.path.getmtime(source_path)


def _ensure_page_png(pdf_path: str, page_num: int, out_prefix: str, dpi: int) -> str:
    expected_png = f"{out_prefix}.png"
    if _is_fresh(expected_png, pdf_path):
        return expected_png
    cmd = [
        "pdftoppm",
        "-png",
        "-r", str(dpi),
        "-aa", "yes",
        "-f", str(page_num),
        "-l", str(page_num),
        "-singlefile",
        pdf_path,
        out_prefix,
    ]
    subprocess.run(cmd, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    return expected_png


def _draw_grid(png_path: str, target_path: str) -> str:
    from PIL import Image, ImageDraw, ImageFont

    img = Image.open(png_path).convert("RGB")
    draw = ImageDraw.Draw(img)
    w, h = img.size
    try:
        font = ImageFont.load_default(size=max(14, int(min(w, h) * 0.018)))
    except TypeError:
        font = ImageFont.load_default()

    # Decimal 0.1..0.9 grid lines with white pills on borders for single-pass --crop selection.
    for step in range(1, 10):
        frac = step / 10.0
        label = f"{frac:.1f}"
        x = int(frac * w)
        y = int(frac * h)
        draw.line([(x, 0), (x, h)], fill=(2, 132, 199), width=1)
        draw.line([(0, y), (w, y)], fill=(220, 38, 38), width=1)

        placements = (
            (x + 3, 4, (2, 132, 199)),
            (x + 3, h - 24, (2, 132, 199)),
            (4, y + 2, (220, 38, 38)),
            (w - 38, y + 2, (220, 38, 38)),
        )
        for lx, ly, color in placements:
            bbox = draw.textbbox((lx, ly), label, font=font)
            draw.rectangle((bbox[0] - 2, bbox[1] - 1, bbox[2] + 2, bbox[3] + 1), fill=(255, 255, 255))
            draw.text((lx, ly), label, fill=color, font=font)

    os.makedirs(os.path.dirname(os.path.abspath(target_path)), exist_ok=True)
    img.save(target_path)
    return target_path


def render_page(
    pdf_path: str,
    page_num: int,
    crop_box: str | None = None,
    pad: float = 0.05,
    output_path: str | None = None,
    auto_crop: bool = False,
    grid: bool = False,
) -> str:
    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    resolved_pdf = pdf_path if os.path.isabs(pdf_path) else os.path.join(repo_root, pdf_path)
    if not os.path.isfile(resolved_pdf):
        if os.path.isfile(pdf_path):
            resolved_pdf = os.path.abspath(pdf_path)
        else:
            raise FileNotFoundError(f"File non trovato: {pdf_path}")

    output_dir = os.path.join(repo_root, ".scratch", "rendered_pages")
    os.makedirs(output_dir, exist_ok=True)

    base_name = os.path.splitext(os.path.basename(resolved_pdf))[0]
    out_prefix = os.path.join(output_dir, f"{base_name}_p{page_num}")

    if grid:
        target_grid = output_path or f"{out_prefix}_grid.png"
        if _is_fresh(target_grid, resolved_pdf):
            return target_grid
        base_150 = _ensure_page_png(resolved_pdf, page_num, f"{out_prefix}_150dpi", 150)
        return _draw_grid(base_150, target_grid)

    expected_png = _ensure_page_png(resolved_pdf, page_num, out_prefix, 300)

    if crop_box or auto_crop:
        import numpy as np
        from PIL import Image

        img = Image.open(expected_png)
        w, h = img.size

        if auto_crop:
            gray = np.array(img.convert("L"))
            non_white = np.where(gray < 250)
            if len(non_white[0]) > 0:
                y0, y1 = int(np.min(non_white[0])), int(np.max(non_white[0]))
                x0, x1 = int(np.min(non_white[1])), int(np.max(non_white[1]))
                coords = [x0 / w, y0 / h, x1 / w, y1 / h]
            else:
                coords = [0.0, 0.0, 1.0, 1.0]
        else:
            coords = [float(x.strip()) for x in crop_box.split(",")]
            if len(coords) != 4:
                raise ValueError("Crop box deve avere formato x0,y0,x1,y1 (valori in 0.0..1.0)")

        dx = (coords[2] - coords[0]) * pad
        dy = (coords[3] - coords[1]) * pad
        c_x0 = max(0.0, coords[0] - dx)
        c_y0 = max(0.0, coords[1] - dy)
        c_x1 = min(1.0, coords[2] + dx)
        c_y1 = min(1.0, coords[3] + dy)

        cropped = img.crop((int(c_x0 * w), int(c_y0 * h), int(c_x1 * w), int(c_y1 * h)))
        target_path = output_path or f"{out_prefix}_crop.png"
        os.makedirs(os.path.dirname(os.path.abspath(target_path)), exist_ok=True)
        cropped.save(target_path)
        gray_crop = np.array(cropped.convert("L"))
        white_frac = float(np.mean(gray_crop >= 250)) if gray_crop.size else 1.0
        if white_frac > 0.995:
            cw, ch = cropped.size
            print(f"WARN: crop quasi vuoto ({white_frac * 100:.1f}% bianco, {cw}x{ch}) -> {target_path}", file=sys.stderr)
        return target_path

    if output_path and output_path != expected_png:
        os.makedirs(os.path.dirname(os.path.abspath(output_path)), exist_ok=True)
        shutil.copy2(expected_png, output_path)
        return output_path

    return expected_png


def main() -> None:
    parser = argparse.ArgumentParser(description="Rendering pagine PDF (con cache mtime, --grid 150 DPI, --crop 300 DPI e --all-pages).")
    parser.add_argument("pdf_path", help="Percorso del file PDF")
    parser.add_argument("page_num", nargs="?", type=int, default=None, help="Numero di pagina (1-based; opzionale con --all-pages)")
    parser.add_argument("--grid", action="store_true", help="Anteprima 150 DPI con griglia normalizzata 0.1..0.9")
    parser.add_argument("--crop", dest="crop_box", default=None, help="Coordinate normalizzate x0,y0,x1,y1 (0.0..1.0)")
    parser.add_argument("--pad", dest="pad", type=float, default=0.05, help="Margine percentuale anti-troncamento (default: 0.05)")
    parser.add_argument("--output", dest="output_path", default=None, help="Percorso PNG di destinazione")
    parser.add_argument("--auto-crop", dest="auto_crop", action="store_true", help="Ritaglia automaticamente il contenuto non bianco")
    parser.add_argument("--all-pages", dest="all_pages", action="store_true", help="Renderizza tutte le pagine del PDF in .scratch/rendered_pages/")

    args = parser.parse_args()
    if args.all_pages:
        from pypdf import PdfReader

        repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        resolved_pdf = args.pdf_path if os.path.isabs(args.pdf_path) else os.path.join(repo_root, args.pdf_path)
        n_pages = len(PdfReader(resolved_pdf).pages)
        for p in range(1, n_pages + 1):
            print(render_page(args.pdf_path, p))
        return

    if args.page_num is None:
        parser.error("Specificare page_num oppure --all-pages")

    result = render_page(
        args.pdf_path,
        args.page_num,
        crop_box=args.crop_box,
        pad=args.pad,
        output_path=args.output_path,
        auto_crop=args.auto_crop,
        grid=args.grid,
    )
    print(result)


if __name__ == "__main__":
    main()
