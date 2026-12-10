#!/usr/bin/env python3
"""Validates file:// PDF links/pages, HTML/MathML/SVG widget rules, Typst dispense/master maps, and PostToolUse hooks."""

import argparse
import json
import os
import pathlib
import re
import sys
import urllib.parse
from html.parser import HTMLParser


class MathMLAndSVGChecker(HTMLParser):
    """Checks HTML visible text for uncompiled LaTeX/$...$ and collects SVG element IDs."""

    def __init__(self) -> None:
        super().__init__()
        self.in_script = False
        self.in_style = False
        self.in_math = False
        self.svg_depth = 0
        self.svg_ids: set[str] = set()
        self.errors: list[tuple[int, str]] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        tag_l = tag.lower()
        attrs_dict = dict(attrs)
        if tag_l == "script":
            self.in_script = True
        elif tag_l == "style":
            self.in_style = True
        elif tag_l == "math":
            self.in_math = True
        elif tag_l == "svg":
            self.svg_depth += 1
        if self.svg_depth > 0 and attrs_dict.get("id"):
            self.svg_ids.add(attrs_dict["id"])

    def handle_endtag(self, tag: str) -> None:
        tag_l = tag.lower()
        if tag_l == "script":
            self.in_script = False
        elif tag_l == "style":
            self.in_style = False
        elif tag_l == "math":
            self.in_math = False
        elif tag_l == "svg" and self.svg_depth > 0:
            self.svg_depth -= 1

    def handle_data(self, data: str) -> None:
        if self.in_script or self.in_style or self.in_math:
            return
        line_no = self.getpos()[0]
        if re.search(r"\\(implies|tau|cdot|frac|text\{|le\b|ge\b|omega\b|varphi\b)", data):
            self.errors.append(
                (line_no, f"Sintassi LaTeX grezza in nodo testo visibile (usare MathML Core o entita HTML): {data.strip()[:60]}")
            )
        elif re.search(r"(?<!\$)\$(?!\$|\s)[^\$\n]+\$", data):
            self.errors.append(
                (line_no, f"Matematica in dollari $...$ non compilata nel DOM (usare <math style=\"font-family: math;\">): {data.strip()[:60]}")
            )


def load_pdf_index(repo_root: str) -> tuple[dict[str, int], str | None]:
    idx_path = os.path.join(repo_root, ".scratch", "pdf_index.json")
    if not os.path.exists(idx_path):
        return {}, "Indice PDF mancante (.scratch/pdf_index.json): eseguire 'python3 \"02) Tools/search_materiale.py\" --rebuild'."
    try:
        with open(idx_path, "r", encoding="utf-8") as f_in:
            raw = json.load(f_in)
        lookup: dict[str, int] = {}
        for k, v in raw.items():
            count = len(v.get("pages", []))
            lookup[os.path.normpath(k)] = count
            lookup[os.path.basename(k)] = count
        return lookup, None
    except Exception as exc:
        return {}, f"Indice PDF illeggibile (.scratch/pdf_index.json): {exc}"


def _extract_pages_from_text(text: str) -> list[int]:
    pages = []
    for pm in re.finditer(r"\b(?:p\.|pp\.|pag\.|pagine|pagina)\s*(\d+)(?:\s*[-–]\s*(\d+))?", text, re.IGNORECASE):
        pages.append(int(pm.group(1)))
        if pm.group(2):
            pages.append(int(pm.group(2)))
    return pages


def _is_inside_repo(local_path: str, repo_root: str) -> bool:
    try:
        rel = os.path.relpath(os.path.realpath(local_path), os.path.realpath(repo_root))
        return rel == "." or not (rel == ".." or rel.startswith(".." + os.sep))
    except ValueError:
        return False


def _validate_link_target(
    rel: str,
    line_no: int,
    label: str,
    url: str,
    page_context: str,
    repo_root: str,
    pdf_lookup: dict[str, int],
    stats: dict[str, int],
    errors: list[str],
) -> None:
    stats["links"] += 1
    parsed = urllib.parse.urlparse(url)
    if "(" in parsed.path or ")" in parsed.path:
        errors.append(f"{rel}:{line_no} Parentesi non codificate (%28/%29) in URL file:// ({label}) -> {url}")

    local_path = os.path.normpath(urllib.parse.unquote(parsed.path))
    if "/Desktop/" in local_path or local_path.endswith("/Desktop"):
        errors.append(f"{rel}:{line_no} Prefisso legacy /Desktop/ vietato ({label}) -> {local_path}")
        return
    if not _is_inside_repo(local_path, repo_root):
        errors.append(f"{rel}:{line_no} Link file:// esterno al repository ({label}) -> {local_path}")
        return
    if not os.path.exists(local_path):
        errors.append(f"{rel}:{line_no} Destinazione inesistente ({label}) -> {local_path}")
        return
    if not (local_path.lower().endswith(".pdf") and pdf_lookup):
        return

    rel_pdf = os.path.normpath(os.path.relpath(local_path, repo_root))
    base_pdf = os.path.basename(local_path)
    max_pages = pdf_lookup.get(rel_pdf) or pdf_lookup.get(base_pdf)
    if not max_pages:
        return

    cited_pages: list[int] = []
    if parsed.fragment and "page=" in parsed.fragment:
        m_pg = re.search(r"page=(-?\d+)", parsed.fragment)
        if m_pg:
            cited_pages.append(int(m_pg.group(1)))
    cited_pages.extend(_extract_pages_from_text(label + " " + page_context))

    for cp in cited_pages:
        stats["pdf_citations"] += 1
        if cp > max_pages:
            errors.append(f"{rel}:{line_no} Citazione pagina PDF fuori limiti: cita pagina {cp}, ma {base_pdf} ha solo {max_pages} pagine!")
        elif cp < 1:
            errors.append(f"{rel}:{line_no} Pagina PDF non valida (< 1): {cp} in {base_pdf}")


def _extract_typst_tables(text: str) -> list[str]:
    """Extracts top-level #table(...) body strings using parenthesis balancing."""
    tables: list[str] = []
    for m in re.finditer(r"#table\s*\(", text):
        start = m.end()
        depth = 1
        i = start
        in_str = False
        while i < len(text) and depth > 0:
            ch = text[i]
            if ch == '"' and (i == 0 or text[i - 1] != "\\"):
                in_str = not in_str
            elif not in_str:
                if ch == "(":
                    depth += 1
                elif ch == ")":
                    depth -= 1
            i += 1
        if depth == 0:
            tables.append(text[start : i - 1])
    return tables


def _strip_allowed_typst_bold(text: str) -> str:
    """Masks comments, headings, math, code spans, URLs, and #table(...) blocks before bold checks."""
    out = list(text)
    for tbl_m in re.finditer(r"#table\s*\(", text):
        depth = 1
        i = tbl_m.end()
        in_str = False
        while i < len(text) and depth > 0:
            ch = text[i]
            if ch == '"' and (i == 0 or text[i - 1] != "\\"):
                in_str = not in_str
            elif not in_str:
                if ch == "(":
                    depth += 1
                elif ch == ")":
                    depth -= 1
            i += 1
        for k in range(tbl_m.start(), i):
            if out[k] != "\n":
                out[k] = " "
    cleaned = "".join(out)
    cleaned = re.sub(r"//[^\n]*", "", cleaned)
    cleaned = re.sub(r"^\s*=+[^\n]*", "", cleaned, flags=re.M)
    cleaned = re.sub(r"`[^`\n]*`", "", cleaned)
    cleaned = re.sub(r"file://[^\s)\"]+", "", cleaned)
    cleaned = re.sub(r"\$[^$]*\$", "", cleaned, flags=re.S)
    return cleaned


def _resolve_compiled_pdf(typ_path: str) -> str:
    typ_dir = os.path.dirname(typ_path)
    if os.path.basename(typ_dir) == "Typst":
        return os.path.join(os.path.dirname(typ_dir), os.path.splitext(os.path.basename(typ_path))[0] + ".pdf")
    return os.path.splitext(typ_path)[0] + ".pdf"


def _missing_analogia(text: str, sez: str) -> str | None:
    # A declared section (heading number like "3" or "4.1") must contain #analogia-box before its next same-or-higher heading.
    lines = re.split(r"(?m)^=\s+Bibliografia\b", text, maxsplit=1)[0].splitlines()
    head_re = re.compile(r"^(=+)\s+" + re.escape(sez) + r"\.?\s")
    for start, line in enumerate(lines):
        match = head_re.match(line)
        if match:
            level = len(match.group(1))
            break
    else:
        return f"sezione '{sez}' dichiarata in sezioni_con_analogia ma assente nella dispensa"
    end = len(lines)
    for j in range(start + 1, len(lines)):
        nxt = re.match(r"^(=+)\s", lines[j])
        if nxt and len(nxt.group(1)) <= level:
            end = j
            break
    if any(re.search(r"(#analogia-box|#intuizione\b|_Intuizione[.:]?_)", ln) for ln in lines[start:end]):
        return None
    return f"sezione '{lines[start].strip()}' senza analogia/intuizione (#intuizione o #analogia-box richiesta da sezioni_con_analogia in coverage.json)"


def _resolve_dispense_root(typ_path: str) -> str:
    typ_dir = os.path.dirname(typ_path)
    return os.path.dirname(typ_dir) if os.path.basename(typ_dir) == "Typst" else typ_dir


AI_JARGON_RE = re.compile(
    r"\b(?:U\d{2}|D\d{2}|W\d{2}|M[1-4])\b|"
    r"(?i:\b(?:KLM-GOMS|Core\s*80%|Backward\s+fading|Pre-training|Interleaving|Idea\s+Units?|Successive\s+Relearning|Effortful\s+retrieval|Fisica\s+II|Elettronica\s+Digitale)\b)"
)
STUDENT_MD_NAMES = {"readme.md", "metodo-di-studio.md", "piano-di-studi.md", "lacune.md"}


def _check_human_italian(rel: str, text: str, errors: list[str]) -> None:
    for idx, line in enumerate(text.splitlines(), 1):
        cleaned = re.sub(r"\$[^$\n]*\$", "", line)
        cleaned = re.sub(r"file://[^\s)\"]+", "", cleaned)
        m = AI_JARGON_RE.search(cleaned)
        if m:
            errors.append(f"{rel}:{idx} Sigla/gergo AI vietato nei file per lo studente ({m.group(0)}): usare italiano naturale")


def _check_pack_prompt_length(rel: str, text: str, errors: list[str]) -> None:
    for m in re.finditer(r"```text\s*\n(.*?)\n```", text, re.DOTALL):
        prompt_len = len(m.group(1).strip())
        if prompt_len > 5000:
            errors.append(f"{rel}: prompt NotebookLM lungo {prompt_len} caratteri (> 5000 caratteri max)")


def validate_file(
    file_path: str,
    repo_root: str,
    pdf_lookup: dict[str, int],
    stats: dict[str, int],
    errors: list[str],
) -> None:
    rel = os.path.relpath(file_path, repo_root)
    low = file_path.lower()

    if low.endswith(".md"):
        with open(file_path, "r", encoding="utf-8", errors="ignore") as f_obj:
            lines = f_obj.readlines()
        in_raw_svg = False
        parts_low = [p.lower() for p in pathlib.Path(os.path.abspath(file_path)).parts]
        if os.path.basename(low) in STUDENT_MD_NAMES or ("03) dispense" in parts_low and "packs" in parts_low) or "05) prompt" in parts_low:
            text_all = "".join(lines)
            _check_human_italian(rel, text_all, errors)
            if "packs" in parts_low:
                _check_pack_prompt_length(rel, text_all, errors)
        for i, line in enumerate(lines):
            if re.match(r"^\s*```(svg|xml)\b", line, re.IGNORECASE):
                in_raw_svg = True
            elif in_raw_svg and re.match(r"^\s*```", line):
                in_raw_svg = False
            elif in_raw_svg and "<svg" in line.lower():
                errors.append(f"{rel}:{i+1} Blocco <svg> grezzo in Markdown vietato (usare .html con generative_ui)")

            matches = list(re.finditer(r"\[([^\]]+)\]\((file://[^)]+)\)", line))
            for idx, m in enumerate(matches):
                label, url = m.groups()
                if " " in url:
                    errors.append(f"{rel}:{i+1} Spazio non codificato in link file:// (usare %20): {url}")
                    continue
                end_pos = m.end()
                if end_pos < len(line) and line[end_pos:end_pos + 5].strip().startswith("%20"):
                    errors.append(f"{rel}:{i+1} Link troncato prematuramente (codificare %28/%29): {line[m.start():end_pos+20]}")

                next_bound = matches[idx + 1].start() if idx + 1 < len(matches) else len(line)
                prev_bound = matches[idx - 1].end() if idx > 0 else 0
                right_seg = re.split(r"[,;]", line[end_pos:min(next_bound, end_pos + 30)], maxsplit=1)[0]
                ctx = right_seg
                if not _extract_pages_from_text(label + " " + right_seg):
                    left_seg = re.split(r"[,;]", line[max(prev_bound, m.start() - 30):m.start()])[-1]
                    ctx = left_seg + " " + right_seg
                _validate_link_target(rel, i + 1, label, url, ctx, repo_root, pdf_lookup, stats, errors)
                if "trifase_cap-" in url.lower():
                    errors.append(f"{rel}:{i+1} Riferimento Trifase vietato (programma solo monofase): {url}")

    elif low.endswith(".typ"):
        with open(file_path, "r", encoding="utf-8", errors="ignore") as f_obj:
            content = f_obj.read()
        lines = content.splitlines()
        base_dir = os.path.dirname(file_path)
        in_dispense = "03) Dispense" in pathlib.Path(os.path.abspath(file_path)).parts and os.path.basename(file_path) != "_stile.typ"
        is_handout = in_dispense and not is_master_map(file_path)
        override_msg = (
            "Override tipografico vietato fuori da _stile.typ "
            "(usa il template bloccato senza modificare size/leading/spacing/margin/inset)"
        )
        for lm in re.finditer(r'#link\(\s*"(file://[^"]+)"\s*\)\[([^\]]*)\]', content, re.S):
            url, label = lm.groups()
            line_no = content.count("\n", 0, lm.start()) + 1
            ctx = content[lm.end() : lm.end() + 35]
            _validate_link_target(rel, line_no, label, url, ctx, repo_root, pdf_lookup, stats, errors)
            if "trifase_cap-" in url.lower():
                errors.append(f"{rel}:{line_no} Riferimento Trifase vietato (programma solo monofase): {url}")

        block_kind = ""
        paren_depth = 0
        for i, line in enumerate(lines):
            for im in re.finditer(r'\bimage\(\s*"([^"]+)"', line):
                img_rel = im.group(1)
                img_path = os.path.normpath(os.path.join(base_dir, img_rel))
                if not os.path.exists(img_path):
                    errors.append(f"{rel}:{i+1} Immagine Typst inesistente: {img_rel}")
            for cm in re.finditer(r'#coppia-figure\(\s*"([^"]+)"\s*,[^,]+,\s*"([^"]+)"', line):
                for img_rel in cm.groups():
                    img_path = os.path.normpath(os.path.join(base_dir, img_rel))
                    if not os.path.exists(img_path):
                        errors.append(f"{rel}:{i+1} Immagine Typst inesistente in #coppia-figure: {img_rel}")
            for tm in re.finditer(r'#testo-figura\(\s*"([^"]+)"', line):
                img_rel = tm.group(1)
                img_path = os.path.normpath(os.path.join(base_dir, img_rel))
                if not os.path.exists(img_path):
                    errors.append(f"{rel}:{i+1} Immagine Typst inesistente in #testo-figura: {img_rel}")

            if not in_dispense:
                continue
            code = re.sub(r"//.*", "", line)
            if not code.strip():
                continue

            if is_handout and re.search(r"#(?:note|important|attention)\s*(?:\(|\[)", code):
                errors.append(f"{rel}:{i+1} Box #note/#important/#attention vietato nelle dispense: usare analogia-box o attenzione-box")
            if is_handout and re.search(r"#(?:pagebreak|colbreak)\s*\(", code):
                errors.append(f"{rel}:{i+1} Comando #{ 'pagebreak' if 'pagebreak' in code else 'colbreak' }() vietato nelle dispense")
            if is_handout and re.search(r"#strong\s*(?:\[|\()", code):
                errors.append(f"{rel}:{i+1} Grassetto #strong vietato nel corpo delle dispense (stile tablet Blu Reale)")

            # Track single- and multi-line #set / #show / #table / #text parameter blocks via paren balance.
            if not block_kind:
                if re.search(r"#set\s+(?:text|par|page|list|enum)\s*\(", code):
                    block_kind = "set"
                    paren_depth = 0
                elif re.search(r"#show\b[^:\n]*:\s*[^(\n]*\(", code):
                    block_kind = "show"
                    paren_depth = 0
                elif re.search(r"#table\s*\(", code):
                    block_kind = "table"
                    paren_depth = 0
                elif re.search(r"(?<![A-Za-z0-9_-])#?text\s*\(", code):
                    block_kind = "text"
                    paren_depth = 0

            bad = bool(re.search(r"(?<![A-Za-z0-9_-])#?text\s*\([^)]*\bsize\s*:", code))
            if is_handout and re.search(r'(?<![A-Za-z0-9_-])#?text\s*\([^)]*\bweight\s*:\s*"bold"', code):
                errors.append(f"{rel}:{i+1} Grassetto weight:\"bold\" vietato nel corpo delle dispense")
            if block_kind == "set" and re.search(r"\b(?:size|leading|spacing|margin)\b", code):
                bad = True
            elif block_kind == "show" and re.search(r"\b(?:size|leading|spacing|margin-x|margin-y|margin)\s*:", code):
                bad = True
            elif block_kind == "table" and re.search(r"\binset\s*:", code):
                bad = True
            elif block_kind == "text":
                if re.search(r"\bsize\s*:", code):
                    bad = True
                if is_handout and re.search(r'\bweight\s*:\s*"bold"', code):
                    errors.append(f"{rel}:{i+1} Grassetto weight:\"bold\" vietato nel corpo delle dispense")
            if bad:
                errors.append(f"{rel}:{i+1} {override_msg}")

            if block_kind:
                paren_depth += code.count("(") - code.count(")")
                if paren_depth <= 0:
                    block_kind = ""
                    paren_depth = 0

        if is_handout:
            prose_only = _strip_allowed_typst_bold(content)
            for i, line in enumerate(prose_only.splitlines()):
                if re.search(r"(?<![A-Za-z0-9\\])\*([^*\n]+?)\*(?![A-Za-z0-9])", line):
                    errors.append(f"{rel}:{i+1} Grassetto *...* vietato nel corpo delle dispense (stile tablet Blu Reale)")
            _check_human_italian(rel, prose_only, errors)

    elif low.endswith(".html"):
        stats["html"] += 1
        with open(file_path, "r", encoding="utf-8", errors="ignore") as f_obj:
            content = f_obj.read()

        checker = MathMLAndSVGChecker()
        checker.feed(content)
        for err_line, err_msg in checker.errors:
            errors.append(f"{rel}:{err_line} {err_msg}")

        id_pat = "|".join(re.escape(sid) for sid in sorted(checker.svg_ids)) if checker.svg_ids else ""
        for i, line in enumerate(content.splitlines()):
            hit = bool(re.search(r"getElementById\(['\"](?:layer|svg)[^'\"]*['\"]\)\.className\s*=", line)) or bool(
                re.search(r"\bsvg\w*\.className\s*=", line, re.IGNORECASE)
            )
            if not hit and id_pat:
                hit = bool(re.search(rf"(?:getElementById\(['\"](?:{id_pat})['\"]\)|\b(?:{id_pat}))\s*\.className\s*=", line))
            if hit:
                errors.append(
                    f"{rel}:{i+1} Bug W3C SVGAnimatedString: vietato usare .className = su nodi SVG (usare .style.display o .setAttribute('class', ...))"
                )


def is_master_map(typ_path: str) -> bool:
    name = os.path.basename(typ_path)
    return name in {"Mappa argomenti.typ", "Formulario monofase.typ"} or name.startswith(("00_Mappa_Master", "Formulario_"))


def validate_master(
    typ_path: str,
    repo_root: str,
    pdf_lookup: dict[str, int],
    stats: dict[str, int],
    errors: list[str],
) -> None:
    if not os.path.isfile(typ_path):
        errors.append(f"Mappa master non trovata: {typ_path}")
        return
    validate_file(typ_path, repo_root, pdf_lookup, stats, errors)

    pdf_path = _resolve_compiled_pdf(typ_path)
    rel_typ = os.path.relpath(typ_path, repo_root)
    if not os.path.isfile(pdf_path):
        errors.append(f"{rel_typ}: PDF compilato mancante ({os.path.basename(pdf_path)}). Eseguire 'typst compile'.")
    else:
        try:
            from pypdf import PdfReader

            n_pages = len(PdfReader(pdf_path).pages)
            if n_pages < 1:
                errors.append(f"{os.path.relpath(pdf_path, repo_root)}: PDF compilato vuoto (0 pagine).")
        except Exception as exc:
            errors.append(f"{os.path.relpath(pdf_path, repo_root)}: impossibile verificare PDF compilato ({exc})")


def validate_dispensa(
    typ_path: str,
    repo_root: str,
    pdf_lookup: dict[str, int],
    stats: dict[str, int],
    errors: list[str],
) -> None:
    if is_master_map(typ_path):
        validate_master(typ_path, repo_root, pdf_lookup, stats, errors)
        return
    if not os.path.isfile(typ_path):
        errors.append(f"Dispensa non trovata: {typ_path}")
        return
    validate_file(typ_path, repo_root, pdf_lookup, stats, errors)

    pdf_path = _resolve_compiled_pdf(typ_path)
    rel_typ = os.path.relpath(typ_path, repo_root)
    if not os.path.isfile(pdf_path):
        errors.append(f"{rel_typ}: PDF compilato mancante ({os.path.basename(pdf_path)}). Eseguire 'typst compile'.")
    else:
        try:
            from pypdf import PdfReader

            n_pages = len(PdfReader(pdf_path).pages)
            if _is_scheda_gradino(typ_path):
                min_p, max_p = 4, 6
            else:
                min_p, max_p = (1 if os.path.basename(typ_path).startswith("piano-settimana-") else 2), 28
            if not (min_p <= n_pages <= max_p):
                errors.append(f"{os.path.relpath(pdf_path, repo_root)}: ha {n_pages} pagine (richieste {min_p}-{max_p} pagine naturali).")
        except Exception as exc:
            errors.append(f"{os.path.relpath(pdf_path, repo_root)}: impossibile verificare pagine PDF ({exc})")

    with open(typ_path, encoding="utf-8", errors="ignore") as f_in:
        text = f_in.read()

    if re.match(r"^\d{2}\.\d+\b", os.path.basename(typ_path)) or _is_scheda_gradino(typ_path):
        body_before_bib = re.split(r"(?m)^=\s+Bibliografia\b", text, maxsplit=1)[0]
        body_without_header = re.sub(r"#show:\s*dispensa-doc\.with\([\s\S]*?\)\s*", "", body_before_bib, count=1)
        inline_src_re = re.compile(
            r"(?i)(?:\b(?:teoria-\d+|Sofia(?:\s+Gregorio)?|Docsity)\b[^.\n]{0,30}\b(?:p\.|pp\.|pag\.))|"
            r"(?:\(\s*(?:da\s+)?(?:teoria-\d+|Sofia(?:\s+Gregorio)?|Docsity)\b)"
        )
        for raw_line in body_without_header.splitlines():
            if inline_src_re.search(raw_line):
                errors.append(
                    f"{rel_typ}: citazione fonte/pagina fuori da '= Bibliografia' (usa tono manuale naturale): {raw_line.strip()[:80]}"
                )

    cov_typ = os.path.join(_resolve_dispense_root(typ_path), "Typst", "coverage.json")
    cov_root = os.path.join(_resolve_dispense_root(typ_path), "coverage.json")
    cov_path = cov_typ if os.path.isfile(cov_typ) else cov_root
    if os.path.isfile(cov_path):
        try:
            with open(cov_path, encoding="utf-8") as cf:
                cov = json.load(cf)
            entry = (cov.get("dispense") or {}).get(os.path.basename(typ_path))
            is_subblock_dispensa = bool(re.match(r"^\d{2}\.\d+\b", os.path.basename(typ_path))) or _is_scheda_gradino(typ_path)
            if is_subblock_dispensa and not isinstance(entry, dict):
                errors.append(f"{rel_typ}: voce mancante in coverage.json['dispense'] (obbligatoria per schede Gradino NN e sottoblocchi 01.1..05.2)")
            elif isinstance(entry, dict):
                pack_path = os.path.join(_resolve_dispense_root(typ_path), "packs", os.path.splitext(os.path.basename(typ_path))[0] + ".md")
                pack_text = ""
                if os.path.isfile(pack_path):
                    with open(pack_path, encoding="utf-8") as pf:
                        pack_text = pf.read()
                for req in entry.get("required_teoria", []):
                    in_typ = bool(re.search(rf'#link\(\s*"file://[^"]*/{re.escape(req)}[^"]*\.pdf', text))
                    in_pack = bool(re.search(rf'{re.escape(req)}[^"\s\)]*\.pdf', pack_text))
                    if not (in_typ or in_pack):
                        errors.append(f"{rel_typ}: copertura incompleta, manca link a {req} dichiarato in coverage.json (né in .typ né in packs/)")
                min_figs = int(entry.get("min_figures", 0))
                n_figs = (
                    len(re.findall(r'\bimage\(\s*"[^"]+"', text))
                    + 2 * len(re.findall(r'#coppia-figure\s*\(', text))
                    + len(re.findall(r'#testo-figura\s*\(', text))
                )
                if n_figs < min_figs:
                    errors.append(f"{rel_typ}: trovate {n_figs} immagini (< {min_figs} minime dichiarate in coverage.json)")
                for sez in entry.get("sezioni_con_analogia", []):
                    msg = _missing_analogia(text, str(sez))
                    if msg:
                        errors.append(f"{rel_typ}: {msg}")
        except Exception as exc:
            errors.append(f"{rel_typ}: coverage.json non leggibile ({exc})")

    for tbl_body in _extract_typst_tables(text):
        partial_sum = 0.0
        has_rows = False
        declared_total = None
        for row_line in tbl_body.splitlines():
            mins = re.findall(r"\[\s*\*?\s*(\d+(?:\.\d+)?)\s*min\s*\*?\s*\]", row_line, re.I)
            if not mins:
                continue
            val = float(mins[-1])
            if "totale" in row_line.lower():
                declared_total = val
            else:
                partial_sum += val
                has_rows = True
        if has_rows or declared_total is not None:
            if has_rows and partial_sum > 30.0:
                errors.append(f"{rel_typ}: somma Mappa di Svolgimento = {partial_sum:.1f} min (> 30.0 min consentiti)")
            if declared_total is not None and (declared_total > 30.0 or (has_rows and abs(partial_sum - declared_total) > 0.15)):
                errors.append(
                    f"{rel_typ}: totale Mappa di Svolgimento incoerente (somma righe = {partial_sum:.1f} min, totale dichiarato = {declared_total:.1f} min)"
                )


def _extract_hook_target(repo_root: str) -> str:
    raw = sys.stdin.read().strip()
    if not raw:
        return ""
    try:
        payload = json.loads(raw)
    except Exception:
        return ""
    if not isinstance(payload, dict):
        return ""
    args = (payload.get("toolCall") or {}).get("args") or payload.get("tool_input") or payload.get("args") or {}
    if not isinstance(args, dict):
        args = {}
    path_val = args.get("Path") or args.get("TargetFile") or args.get("file_path") or args.get("path") or payload.get("path") or ""
    if not path_val:
        return ""
    if not os.path.isabs(path_val):
        base = payload.get("cwd") or repo_root
        path_val = os.path.join(base, path_val)
    return os.path.normpath(path_val)


def _is_scheda_gradino(typ_path: str) -> bool:
    """Schede della scala in piano-di-studi.md: Gradino NN - Titolo.typ, 4-6 pagine."""
    return bool(re.match(r"^Gradino \d{2} - ", os.path.basename(typ_path)))


def main() -> None:
    parser = argparse.ArgumentParser(description="Validatore deterministico link PDF, HTML/SVG e dispense/mappe Typst.")
    parser.add_argument("--hook", action="store_true", help="Modalita PostToolUse: valida solo il file ricevuto da stdin JSON")
    parser.add_argument("--dispensa", metavar="FILE_TYP", default=None, help="Verifica una dispensa .typ (PDF 2-28 pp, schede Gradino NN 4-6 pp, coverage.json, budget <= 30 min se presente)")
    parser.add_argument("--master", metavar="FILE_TYP", default=None, help="Verifica una mappa master .typ (link, immagini, PDF compilato)")
    parser.add_argument("files", nargs="*", help="Percorsi opzionali di file specifici da verificare")
    args = parser.parse_args()

    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    errors: list[str] = []
    stats = {"links": 0, "pdf_citations": 0, "html": 0}
    pdf_lookup, idx_err = load_pdf_index(repo_root)

    if args.hook:
        target = _extract_hook_target(repo_root)
        # PostToolUse contract: always emit {} on stdout; errors go to stderr with exit 2.
        # Missing pdf_index.json is tolerated during bootstrap in hook mode.
        if target and os.path.isfile(target):
            try:
                rel_parts = pathlib.Path(os.path.relpath(target, repo_root)).parts
                if not any(part in (".git", ".scratch", "bak", "..") for part in rel_parts):
                    validate_file(target, repo_root, pdf_lookup, stats, errors)
            except ValueError:
                pass
        print("{}")
        if errors:
            label = os.path.relpath(target, repo_root) if target else "<stdin>"
            msg = f"FAIL: Trovati {len(errors)} errori su {label}:\n" + "\n".join(f"  - {e}" for e in errors)
            print(msg, file=sys.stderr)
            sys.exit(2)
        sys.exit(0)

    if idx_err:
        errors.append(idx_err)

    if args.master:
        typ_target = args.master if os.path.isabs(args.master) else os.path.join(repo_root, args.master)
        validate_master(typ_target, repo_root, pdf_lookup, stats, errors)
    elif args.dispensa:
        typ_target = args.dispensa if os.path.isabs(args.dispensa) else os.path.join(repo_root, args.dispensa)
        validate_dispensa(typ_target, repo_root, pdf_lookup, stats, errors)
    elif args.files:
        for raw_f in args.files:
            fp = raw_f if os.path.isabs(raw_f) else os.path.join(repo_root, raw_f)
            if not os.path.isfile(fp):
                errors.append(f"File non trovato: {raw_f}")
                continue
            parts = pathlib.Path(os.path.abspath(fp)).parts
            if fp.lower().endswith(".typ") and "03) Dispense" in parts and os.path.basename(fp) != "_stile.typ":
                validate_dispensa(fp, repo_root, pdf_lookup, stats, errors)
            else:
                validate_file(fp, repo_root, pdf_lookup, stats, errors)
    else:
        for root, dirs, files in os.walk(repo_root):
            dirs[:] = [d for d in dirs if d not in (".git", ".scratch", "bak")]
            for f in files:
                fp = os.path.join(root, f)
                parts = pathlib.Path(os.path.abspath(fp)).parts
                if f.lower().endswith(".typ") and "03) Dispense" in parts and f != "_stile.typ":
                    validate_dispensa(fp, repo_root, pdf_lookup, stats, errors)
                else:
                    validate_file(fp, repo_root, pdf_lookup, stats, errors)

    if errors:
        msg = (
            f"FAIL: Trovati {len(errors)} errori ({stats['links']} link, {stats['pdf_citations']} citazioni PDF, "
            f"{stats['html']} widget HTML/SVG verificati):\n"
            + "\n".join(f"  - {e}" for e in errors)
        )
        print(msg)
        sys.exit(1)

    if args.master:
        target_desc = f"Mappa master {os.path.basename(args.master)} conforme"
    elif args.dispensa:
        target_desc = f"Dispensa {os.path.basename(args.dispensa)} conforme"
    else:
        target_desc = (
            f"Tutti i {stats['links']} collegamenti ({stats['pdf_citations']} citazioni PDF verificate contro indice) "
            f"e {stats['html']} widget HTML/SVG sono conformi"
        )
    print(f"PASS: {target_desc}.")
    sys.exit(0)


if __name__ == "__main__":
    main()
