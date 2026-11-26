#!/usr/bin/env python3
"""Builds, inventories, reads pages from, and queries '.scratch/pdf_index.json' using pdftotext."""

import argparse
import json
import os
import re
import shutil
import subprocess
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def get_index_path(repo_root: str = REPO_ROOT) -> str:
    scratch_dir = os.path.join(repo_root, ".scratch")
    os.makedirs(scratch_dir, exist_ok=True)
    return os.path.join(scratch_dir, "pdf_index.json")


def get_page_count(pdf_path: str) -> int:
    if shutil.which("pdfinfo"):
        res = subprocess.run(["pdfinfo", pdf_path], capture_output=True, text=True, check=False)
        if res.returncode == 0:
            m = re.search(r"^Pages:\s+(\d+)", res.stdout, flags=re.M)
            if m:
                return int(m.group(1))
    from pypdf import PdfReader

    return len(PdfReader(pdf_path).pages)


def extract_pages_pdftotext(pdf_path: str, n_pages: int) -> list[str] | None:
    if not shutil.which("pdftotext"):
        return None
    res = subprocess.run(["pdftotext", pdf_path, "-"], capture_output=True, check=False)
    if res.returncode != 0:
        return None
    text = res.stdout.decode("utf-8", errors="replace")
    parts = text.split("\x0c")
    if parts and parts[-1] == "":
        parts = parts[:-1]
    if len(parts) == n_pages:
        return parts
    # Fallback to per-page pdftotext if a page contained an embedded form feed.
    pages = []
    for p in range(1, n_pages + 1):
        r = subprocess.run(["pdftotext", "-f", str(p), "-l", str(p), pdf_path, "-"], capture_output=True, check=False)
        pages.append(r.stdout.decode("utf-8", errors="replace") if r.returncode == 0 else "")
    return pages


def extract_pdf_pages(pdf_path: str) -> list[str]:
    n_pages = get_page_count(pdf_path)
    pages = extract_pages_pdftotext(pdf_path, n_pages)
    if pages is not None:
        return pages
    from pypdf import PdfReader

    reader = PdfReader(pdf_path)
    return [page.extract_text() or "" for page in reader.pages]


def build_index(repo_root: str = REPO_ROOT) -> dict:
    materiale_dir = os.path.join(repo_root, "01) Materiale")
    index = {}
    for root, dirs, files in os.walk(materiale_dir):
        dirs[:] = [d for d in sorted(dirs) if d != "bak"]
        for f in sorted(files):
            if not f.lower().endswith(".pdf"):
                continue
            full_path = os.path.join(root, f)
            rel_path = os.path.relpath(full_path, repo_root)
            try:
                pages = extract_pdf_pages(full_path)
                index[rel_path] = {"mtime": os.path.getmtime(full_path), "pages": pages}
            except Exception as exc:
                index[rel_path] = {"mtime": 0, "pages": [], "error": str(exc)}
    with open(get_index_path(repo_root), "w", encoding="utf-8") as f_out:
        json.dump(index, f_out, ensure_ascii=False)
    return index


def load_or_build_index(repo_root: str = REPO_ROOT, force_rebuild: bool = False) -> dict:
    idx_path = get_index_path(repo_root)
    if not force_rebuild and os.path.exists(idx_path):
        with open(idx_path, "r", encoding="utf-8") as f_in:
            return json.load(f_in)
    return build_index(repo_root)


def print_inventory(index: dict, folder_filter: str | None = None) -> None:
    grouped: dict[str, list[tuple[str, int]]] = {}
    for rel_path, data in sorted(index.items()):
        if folder_filter and folder_filter.lower() not in rel_path.lower():
            continue
        parent = os.path.dirname(rel_path)
        grouped.setdefault(parent, []).append((os.path.basename(rel_path), len(data.get("pages", []))))

    print("=== INDICE PDF 01) Materiale/ ===")
    for folder, items in sorted(grouped.items()):
        print(f"\n[{folder}] ({len(items)} PDF)")
        for name, n_pages in items:
            print(f"  - {name} ({n_pages} pp)")

    for top in ("02) Esercizi svolti", "04) Dispense"):
        top_dir = os.path.join(REPO_ROOT, top)
        if not os.path.isdir(top_dir):
            continue
        entries = [e for e in sorted(os.listdir(top_dir)) if e != "bak" and not e.startswith(".")]
        if folder_filter and folder_filter.lower() not in top.lower():
            entries = [e for e in entries if folder_filter.lower() in e.lower()]
        if entries:
            print(f"\n[{top}/] ({len(entries)} voci)")
            for e in entries:
                print(f"  - {e}")


def parse_page_spec(spec: str, max_pages: int) -> list[int]:
    pages = []
    for part in spec.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            a_str, b_str = part.split("-", 1)
            a, b = int(a_str), int(b_str)
            if a > b or a < 1 or b > max_pages:
                raise ValueError(f"Intervallo '{part}' fuori limiti (valido: 1..{max_pages})")
            pages.extend(range(a, b + 1))
        else:
            p = int(part)
            if p < 1 or p > max_pages:
                raise ValueError(f"Pagina {p} fuori limiti (valido: 1..{max_pages})")
            pages.append(p)
    return list(dict.fromkeys(pages))


def resolve_pdf_key(index: dict, query: str) -> str:
    norm_q = os.path.normpath(query)
    if norm_q in index:
        return norm_q
    q_low = query.lower().strip()
    q_stem = q_low[:-4] if q_low.endswith(".pdf") else q_low

    exact = [
        k for k in sorted(index)
        if os.path.basename(k).lower() == q_low or os.path.splitext(os.path.basename(k))[0].lower() == q_stem
    ]
    if len(exact) == 1:
        return exact[0]

    matches = exact or [k for k in sorted(index) if q_low in k.lower()]
    if len(matches) == 1:
        return matches[0]
    if not matches:
        print(f"Nessun PDF trovato per '{query}'. Usa --inventory per la lista completa.", file=sys.stderr)
    else:
        print(f"'{query}' corrisponde a {len(matches)} PDF; specifica un nome piu preciso:", file=sys.stderr)
        for m in matches:
            print(f"  - {m}", file=sys.stderr)
    sys.exit(1)


def read_pages(index: dict, pdf_query: str, page_spec: str) -> None:
    rel_path = resolve_pdf_key(index, pdf_query)
    pages_data = index[rel_path].get("pages", [])
    try:
        nums = parse_page_spec(page_spec, len(pages_data))
    except ValueError as exc:
        print(f"Errore in '{rel_path}': {exc}", file=sys.stderr)
        sys.exit(1)

    for p in nums:
        print(f"\n=== {rel_path} — Pagina {p}/{len(pages_data)} ===")
        print(pages_data[p - 1].strip() or "(pagina priva di testo estraibile)")


def search_corpus(index: dict, queries: list[str], folder_filter: str | None = None, max_hits: int = 25) -> int:
    q_lower = [q.lower() for q in queries]
    hits = 0
    for rel_path, data in sorted(index.items()):
        if folder_filter and folder_filter.lower() not in rel_path.lower():
            continue
        for page_idx, text in enumerate(data.get("pages", [])):
            t_low = text.lower()
            if all(q in t_low for q in q_lower):
                print(f"[{rel_path} — Pagina {page_idx + 1}]")
                shown = 0
                for line in text.splitlines():
                    if any(q in line.lower() for q in q_lower):
                        print(f"  {line.strip()}")
                        shown += 1
                        if shown >= 4:
                            break
                hits += 1
                if hits >= max_hits:
                    print(f"... (troncato a {max_hits} risultati)")
                    return hits
    return hits


def main() -> None:
    parser = argparse.ArgumentParser(description="Ricerca, inventario e lettura rapida da .scratch/pdf_index.json.")
    parser.add_argument("--rebuild", action="store_true", help="Rigenera .scratch/pdf_index.json da 01) Materiale/")
    parser.add_argument("--inventory", action="store_true", help="Elenca tutti i PDF indicizzati con numero di pagine")
    parser.add_argument("--read", nargs=2, metavar=("PDF", "PAGINE"), help="Stampa le pagine (es. 5, 5-10, 5,7-9)")
    parser.add_argument("--filter", dest="folder_filter", default=None, help="Filtra per sottocartella")
    parser.add_argument("queries", nargs="*", help="Termini da cercare nel corpus")
    args = parser.parse_args()

    index = load_or_build_index(REPO_ROOT, force_rebuild=args.rebuild)
    if args.rebuild and not (args.inventory or args.read or args.queries):
        print(f"Indice PDF rigenerato con successo ({len(index)} PDF).")
        return
    if args.inventory:
        print_inventory(index, folder_filter=args.folder_filter)
        return
    if args.read:
        read_pages(index, args.read[0], args.read[1])
        return
    if not args.queries:
        parser.print_help()
        sys.exit(1)
    search_corpus(index, args.queries, folder_filter=args.folder_filter)


if __name__ == "__main__":
    main()
