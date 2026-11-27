#!/usr/bin/env python3
"""Idempotent portal sync for [1945] Elettrotecnica (monofase only, Prof. B. Azzerboni)."""

import argparse
import html as html_lib
import json
import os
import re
import sys
import urllib.request
from html.parser import HTMLParser
from urllib.parse import unquote, urljoin, urlparse

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST_REL = os.path.join("01) Materiale", "Riferimenti", "portale_manifest.json")
APPUNTI_URL = "https://portale2.unime.it/mrg/materiale-didattico-2/appunti/"
COMPITI_URL = "https://portale2.unime.it/mrg/materiale-didattico-2/compiti_update/"
APPELLI_URL = "https://portale2.unime.it/mrg/appelli-di-esame/"
USER_AGENT = "Mozilla/5.0 (compatible; ElettrotecnicaSync/1.0)"


class SectionLinkParser(HTMLParser):
    """Collects headings (h1-h4) and PDF links in document order."""

    def __init__(self, base_url: str) -> None:
        super().__init__()
        self.base_url = base_url
        self.current_heading = ""
        self._in_heading = None
        self._heading_buf: list[str] = []
        self._current_href: str | None = None
        self._link_buf: list[str] = []
        self.links: list[dict] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        attrs_d = dict(attrs)
        if tag in ("h1", "h2", "h3", "h4"):
            self._in_heading = tag
            self._heading_buf = []
        elif tag == "a" and attrs_d.get("href"):
            self._current_href = urljoin(self.base_url, attrs_d["href"])
            self._link_buf = []

    def handle_endtag(self, tag: str) -> None:
        if tag == self._in_heading:
            text = " ".join("".join(self._heading_buf).split())
            if text:
                self.current_heading = text
            self._in_heading = None
        elif tag == "a" and self._current_href is not None:
            href = self._current_href
            text = " ".join("".join(self._link_buf).split())
            if ".pdf" in urlparse(href).path.lower():
                fname = unquote(os.path.basename(urlparse(href).path))
                self.links.append({
                    "section": self.current_heading,
                    "text": text,
                    "url": href,
                    "filename": fname,
                })
            self._current_href = None

    def handle_data(self, data: str) -> None:
        if self._in_heading:
            self._heading_buf.append(data)
        if self._current_href is not None:
            self._link_buf.append(data)


def fetch_bytes(url: str, timeout: int = 30) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read()


def fetch_html(url: str) -> str:
    return fetch_bytes(url).decode("utf-8", errors="replace")


def parse_monofase_teoria(html_text: str) -> list[dict]:
    parser = SectionLinkParser(APPUNTI_URL)
    parser.feed(html_text)
    selected = []
    seen_names: dict[str, str] = {}
    for item in parser.links:
        sec_low = item["section"].lower()
        fname_low = item["filename"].lower()
        text_low = item["text"].lower()
        if sec_low != "elettrotecnica":
            continue
        if "trifase" in fname_low or "trifase" in text_low:
            continue
        if any(k in sec_low for k in ("sistemi elettrici", "formazione tecnica", "antincendio")):
            continue
        fname = deduplicate_filename(item["filename"], item["url"], seen_names)
        selected.append({**item, "local_name": fname})
    return selected


def extract_year(section: str, text: str, filename: str) -> int | None:
    for src in (section, text, filename):
        m = re.search(r"(20\d{2})", src)
        if m:
            return int(m.group(1))
    return None


def deduplicate_filename(filename: str, url: str, seen: dict[str, str], tag: str = "") -> str:
    if filename not in seen or seen[filename] == url:
        seen[filename] = url
        return filename
    stem, ext = os.path.splitext(filename)
    idx = 2
    while True:
        suffix = f"_{tag}_{idx}" if tag else f"_{idx}"
        cand = f"{stem}{suffix}{ext}"
        if cand not in seen or seen[cand] == url:
            seen[cand] = url
            return cand
        idx += 1


def parse_compiti(html_text: str, since: int | None) -> list[dict]:
    parser = SectionLinkParser(COMPITI_URL)
    parser.feed(html_text)
    selected = []
    seen_names: dict[str, str] = {}
    for item in parser.links:
        fname_low = item["filename"].lower()
        is_errata = "elenco-errori-compiti" in fname_low
        year = extract_year(item["section"], item["text"], item["filename"])
        if not is_errata and since is not None:
            if year is None or year < since:
                continue
        tag = str(year) if year else ""
        fname = deduplicate_filename(item["filename"], item["url"], seen_names, tag=tag)
        selected.append({**item, "year": year, "is_errata": is_errata, "local_name": fname})
    return selected


def parse_appelli_markdown(html_text: str) -> str:
    m = re.search(r"<main[^>]*>(.*?)</main>", html_text, flags=re.S | re.I)
    chunk = m.group(1) if m else html_text
    tables = re.findall(r"<table[^>]*>(.*?)</table>", chunk, flags=re.S | re.I)
    pairs: list[tuple[str, str]] = []
    if tables:
        rows = re.findall(r"<tr[^>]*>(.*?)</tr>", tables[0], flags=re.S | re.I)
        for r in rows:
            cells = re.findall(r"<t[hd][^>]*>(.*?)</t[hd]>", r, flags=re.S | re.I)
            clean = [" ".join(html_lib.unescape(re.sub(r"<[^>]+>", " ", c)).split()) for c in cells]
            if not any(clean) or (clean and clean[0].lower() == "scritto"):
                continue
            for i in range(0, len(clean) - 1, 2):
                scritto, orale = clean[i], clean[i + 1]
                if scritto or orale:
                    pairs.append((scritto, orale))

    lines = [
        "# Appelli d'Esame — Elettrotecnica (AA 2025/2026)",
        "",
        "- **Docente:** Prof. Bruno Azzerboni",
        "- **Corsi:** Elettrotecnica (Ingegneria Elettronica e Informatica / Ingegneria Biomedica)",
        f"- **Fonte:** {APPELLI_URL}",
        "",
        "| # | Scritto | Orale |",
        "|---:|---|---|",
    ]
    for idx, (scritto, orale) in enumerate(pairs, start=1):
        lines.append(f"| {idx} | {scritto} | {orale} |")
    lines.append("")
    return "\n".join(lines)


def find_forbidden_trifase(materiale_dir: str) -> list[str]:
    bad = []
    for root, _, files in os.walk(materiale_dir):
        for f in files:
            if "trifase_cap-" in f.lower():
                bad.append(os.path.relpath(os.path.join(root, f), REPO_ROOT))
    return sorted(bad)


def load_manifest(repo_root: str = REPO_ROOT) -> tuple[dict[str, str], dict[str, str]]:
    manifest_path = os.path.join(repo_root, MANIFEST_REL)
    if not os.path.isfile(manifest_path):
        return {}, {}
    with open(manifest_path, "r", encoding="utf-8") as f_in:
        data = json.load(f_in)
    by_url = data.get("by_url", {})
    by_filename = dict(data.get("by_filename", {}))
    for url, rel_target in by_url.items():
        fname = unquote(os.path.basename(urlparse(url).path))
        by_filename.setdefault(fname, rel_target)
    return by_url, by_filename


def resolve_local_path(
    item: dict,
    default_dir: str,
    by_url: dict[str, str],
    by_filename: dict[str, str],
    repo_root: str = REPO_ROOT,
) -> str:
    rel = by_url.get(item["url"]) or by_filename.get(item["local_name"]) or by_filename.get(item["filename"])
    if rel:
        return os.path.join(repo_root, rel)
    return os.path.join(default_dir, item["local_name"])


def sync_group(
    items: list[dict],
    dest_dir: str,
    dry_run: bool,
    check_only: bool,
    by_url: dict[str, str] | None = None,
    by_filename: dict[str, str] | None = None,
    repo_root: str = REPO_ROOT,
) -> tuple[int, int, list[str]]:
    by_url = by_url or {}
    by_filename = by_filename or {}
    os.makedirs(dest_dir, exist_ok=True)
    present = 0
    downloaded = 0
    missing = []
    for item in items:
        dst = resolve_local_path(item, dest_dir, by_url, by_filename, repo_root=repo_root)
        rel_dst = os.path.relpath(dst, repo_root)
        if os.path.isfile(dst) and os.path.getsize(dst) > 0:
            present += 1
            continue
        missing.append(rel_dst)
        if check_only:
            continue
        if dry_run:
            print(f"  [DRY-RUN] Scaricherebbe: {rel_dst}")
            continue
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        data = fetch_bytes(item["url"])
        with open(dst, "wb") as f_out:
            f_out.write(data)
        downloaded += 1
        print(f"  [OK] {rel_dst} ({len(data) // 1024} KB)")
    return present, downloaded, missing


def main() -> None:
    parser = argparse.ArgumentParser(description="Sincronizza materiale monofase e compiti da portale2.unime.it/mrg/.")
    parser.add_argument("--check", action="store_true", help="Verifica presenza locale senza scaricare (exit 0 se completo)")
    parser.add_argument("--dry-run", action="store_true", help="Mostra cosa verrebbe scaricato senza scrivere su disco")
    parser.add_argument("--since", type=int, default=2021, help="Anno minimo dei compiti da sincronizzare (default: 2021)")
    parser.add_argument("--all-years", action="store_true", help="Sincronizza tutti gli anni di compiti (2012-2026)")
    args = parser.parse_args()

    since = None if args.all_years else args.since
    teoria_dir = os.path.join(REPO_ROOT, "01) Materiale", "Teoria")
    tracce_dir = os.path.join(REPO_ROOT, "01) Materiale", "Soluzioni")
    rif_dir = os.path.join(REPO_ROOT, "01) Materiale", "Riferimenti")
    materiale_dir = os.path.join(REPO_ROOT, "01) Materiale")

    by_url, by_filename = load_manifest(REPO_ROOT)
    teoria_items = parse_monofase_teoria(fetch_html(APPUNTI_URL))
    compiti_items = parse_compiti(fetch_html(COMPITI_URL), since=since)

    t_pres, t_dl, t_miss = sync_group(teoria_items, teoria_dir, args.dry_run, args.check, by_url, by_filename)
    c_pres, c_dl, c_miss = sync_group(compiti_items, tracce_dir, args.dry_run, args.check, by_url, by_filename)

    appelli_path = os.path.join(rif_dir, "appelli_2025_2026.md")
    if not args.check and not args.dry_run:
        os.makedirs(rif_dir, exist_ok=True)
        md = parse_appelli_markdown(fetch_html(APPELLI_URL))
        with open(appelli_path, "w", encoding="utf-8") as f_out:
            f_out.write(md)
        print(f"  [OK] {os.path.relpath(appelli_path, REPO_ROOT)}")
    elif args.dry_run and not os.path.isfile(appelli_path):
        print(f"  [DRY-RUN] Scriverebbe: {os.path.relpath(appelli_path, REPO_ROOT)}")

    trifase_found = find_forbidden_trifase(materiale_dir)
    year_label = "tutti gli anni" if since is None else f"{since}+"
    print(f"\nRiepilogo portale (monofase, compiti {year_label}):")
    print(f"  Teoria monofase: {len(teoria_items)} sul portale | {t_pres} gia presenti | {t_dl} scaricati | {len(t_miss) - t_dl} mancanti")
    print(f"  Tracce + errata: {len(compiti_items)} sul portale | {c_pres} gia presenti | {c_dl} scaricati | {len(c_miss) - c_dl} mancanti")
    print(f"  Trifase esclusi: {len(trifase_found)} presenti localmente (atteso: 0)")

    if args.check:
        if t_miss:
            print("  Teoria mancante:", ", ".join(t_miss))
        if c_miss:
            print("  Tracce mancanti:", ", ".join(c_miss))
        if trifase_found:
            print("  File Trifase vietati:", ", ".join(trifase_found))
        if t_miss or c_miss or trifase_found:
            sys.exit(1)
        print("PASS: Corpus portale allineato (0 mancanti, 0 Trifase).")


if __name__ == "__main__":
    main()
