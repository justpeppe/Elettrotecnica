#!/usr/bin/env python3
"""Checks Python packages, system binaries, and .scratch/pdf_index.json readiness."""

import importlib.util
import os
import shutil
import sys


def main() -> None:
    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    idx_path = os.path.join(repo_root, ".scratch", "pdf_index.json")

    checks = [
        ("Indice PDF (.scratch/pdf_index.json)", os.path.isfile(idx_path) and os.path.getsize(idx_path) > 2, True),
        ("Python: Pillow (PIL)", importlib.util.find_spec("PIL") is not None, True),
        ("Python: numpy", importlib.util.find_spec("numpy") is not None, True),
        ("Python: pypdf", importlib.util.find_spec("pypdf") is not None, True),
        ("Python: sympy", importlib.util.find_spec("sympy") is not None, True),
        ("Python: scipy", importlib.util.find_spec("scipy") is not None, True),
        ("CLI: typst", shutil.which("typst") is not None, True),
        ("CLI: pdftoppm (poppler)", shutil.which("pdftoppm") is not None, True),
        ("CLI: pdftotext (poppler)", shutil.which("pdftotext") is not None, True),
    ]

    missing_required = []
    for label, ok, required in checks:
        status = "OK" if ok else ("MANCANTE [BLOCCANTE]" if required else "MANCANTE [OPZIONALE]")
        print(f"  {status:22s} {label}")
        if not ok and required:
            missing_required.append(label)

    if missing_required:
        print('\nPer installare i pacchetti Python mancanti: pip install -r "02) Tools/requirements.txt"')
        sys.exit(1)
    print("\nPASS: Ambiente verificato.")


if __name__ == "__main__":
    main()
