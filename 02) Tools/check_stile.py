#!/usr/bin/env python3
"""Controlli deterministici di stile per le schede (.typ o .md).

Regole e soglie: docs/research/2026-12-10-scrivere-schede-senza-stile-ai.md
(soglie proposte, da tarare sulle schede approvate dallo studente).

Uso: python3 -B "02) Tools/check_stile.py" <file> [--json]
Esce con 1 se almeno un controllo bloccante fallisce.
"""
import argparse
import json
import re
import sys

SOGLIE = {
    "gulpease_min": 50,          # Lucisano-Piemontese 1988; obiettivo proposto sul solo testo
    "frase_media_max": 20,       # parole; proposta (Guida ITTIG-Crusca 2011: "periodi brevi")
    "frase_max": 35,             # parole; proposta
    "etichetta_ripetuta_max": 2,  # stessa etichetta in grassetto per scheda
    "gerundi_ogni_10_frasi": 1,
    "prosa_min": 0.55,           # quota di caratteri di prosa sul totale
}

TIC = [
    r"è (?:fondamentale|cruciale|essenziale)", r"gioca(?:no)? un ruolo", r"in un mondo in cui",
    r"non solo\b.{0,60}\bma anche", r"(?:va|vale la pena) (?:sottolineat|notat)", r"è importante notare",
    r"\b(?:in sintesi|in conclusione|in definitiva)\b", r"\bviaggio\b", r"\bpanorama\b", r"\bsvelare\b",
    r"\bapprofondire\b", r"\bsfruttare\b", r"a 360 gradi", r"bastano (?:due|tre|poche) ",
    r"\bsembra\b[^.]{0,40}\bma\b", r" — ", r"vogliamo saper", r"\bimmagina\b", r"\bfacciamo un passo\b",
]
ETICHETTE_VIETATE = [r"^passo\s*\d", r"^regola$", r"^intuizione$", r"^tappa\s*\d", r"^step\b"]


def estrai_prosa(testo: str) -> tuple[str, int]:
    """Toglie formule, comandi Typst/Markdown e codice. Ritorna (prosa, caratteri totali)."""
    totale = len(re.sub(r"\s+", "", testo))
    t = re.sub(r"```.*?```", " ", testo, flags=re.S)
    t = re.sub(r"(?m)^#(?:import|show|set|let)\b.*$", " ", t)
    t = re.sub(r"\$[^$]*\$", " ", t)
    t = re.sub(r"#[a-z-]+\((?:[^()]|\([^()]*\))*\)", " ", t)
    t = re.sub(r"#[a-z-]+", " ", t)
    t = re.sub(r"(?m)^\s*(?:=+|#+)\s", " ", t)
    t = re.sub(r"[\[\]*_`|>]", " ", t)
    return t, totale


def frasi(prosa: str) -> list[str]:
    pezzi = re.split(r"(?<=[.!?:;])\s+|\n\s*\n|\n\s*[-+]\s", prosa)
    return [p.strip() for p in pezzi if len(re.findall(r"[A-Za-zÀ-ÿ]+", p)) >= 3]


def gulpease(fr: list[str]) -> float:
    parole = [w for f in fr for w in re.findall(r"[A-Za-zÀ-ÿ0-9]+", f)]
    if not parole:
        return 100.0
    lettere = sum(len(w) for w in parole)
    return 89 + (300 * len(fr) - 10 * lettere) / len(parole)


def etichette(testo: str) -> dict[str, int]:
    trovate = re.findall(r"(?m)(?:^|\n)\s*(?:\*([^*\n]{1,40}?)\.?\*|#passo\[([^\]]+)\])", testo)
    conta: dict[str, int] = {}
    for a, b in trovate:
        e = (a or b).strip().rstrip(".").lower()
        conta[e] = conta.get(e, 0) + 1
    return conta


def analizza(testo: str) -> dict:
    prosa, totale = estrai_prosa(testo)
    fr = frasi(prosa)
    lung = [len(re.findall(r"[A-Za-zÀ-ÿ0-9]+", f)) for f in fr]
    et = etichette(testo)
    righe = testo.splitlines()
    tic = [{"riga": i + 1, "tic": m.group(0)} for i, r in enumerate(righe) for p in TIC
           for m in re.finditer(p, r, flags=re.I)]
    lunghe = [f[:80] for f, n in zip(fr, lung) if n > SOGLIE["frase_max"]]
    gerundi = sum(len(re.findall(r"\b\w+(?:ando|endo)\b", f)) for f in fr)
    prosa_quota = len(re.sub(r"\s+", "", prosa)) / totale if totale else 1.0
    vietate = sorted({e for e in et for p in ETICHETTE_VIETATE if re.search(p, e)})
    ripetute = {e: n for e, n in et.items() if n > SOGLIE["etichetta_ripetuta_max"]}
    r = {
        "frasi": len(fr),
        "gulpease": round(gulpease(fr), 1),
        "frase_media": round(sum(lung) / len(lung), 1) if lung else 0,
        "frasi_troppo_lunghe": lunghe,
        "tic": tic,
        "etichette_vietate": vietate,
        "etichette_ripetute": ripetute,
        "gerundi": gerundi,
        "prosa_quota": round(prosa_quota, 2),
    }
    r["errori"] = [msg for ok, msg in [
        (r["gulpease"] >= SOGLIE["gulpease_min"], f"Gulpease {r['gulpease']} < {SOGLIE['gulpease_min']}"),
        (r["frase_media"] <= SOGLIE["frase_media_max"], f"frase media {r['frase_media']} parole > {SOGLIE['frase_media_max']}"),
        (not lunghe, f"{len(lunghe)} frasi oltre {SOGLIE['frase_max']} parole"),
        (not tic, f"{len(tic)} espressioni da evitare"),
        (not vietate, f"etichette fisse: {', '.join(vietate)}"),
        (not ripetute, f"etichette ripetute: {ripetute}"),
    ] if not ok]
    r["avvisi"] = [msg for ok, msg in [
        (gerundi * 10 <= max(len(fr), 10) * SOGLIE["gerundi_ogni_10_frasi"], f"{gerundi} gerundi su {len(fr)} frasi"),
        (prosa_quota >= SOGLIE["prosa_min"], f"prosa {prosa_quota:.0%} < {SOGLIE['prosa_min']:.0%}"),
    ] if not ok]
    return r


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("file")
    ap.add_argument("--json", action="store_true")
    a = ap.parse_args()
    with open(a.file, encoding="utf-8") as f:
        r = analizza(f.read())
    if a.json:
        print(json.dumps(r, ensure_ascii=False, indent=2))
    else:
        print(f"Gulpease {r['gulpease']} · frase media {r['frase_media']} · {r['frasi']} frasi · prosa {r['prosa_quota']:.0%}")
        for t in r["tic"]:
            print(f"  riga {t['riga']}: «{t['tic']}»")
        for f in r["frasi_troppo_lunghe"]:
            print(f"  frase lunga: {f}…")
        for m in r["avvisi"]:
            print(f"AVVISO: {m}")
        print("PASS" if not r["errori"] else "FAIL: " + "; ".join(r["errori"]))
    sys.exit(1 if r["errori"] else 0)


if __name__ == "__main__":
    main()
