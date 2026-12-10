#!/usr/bin/env python3
"""Controlli deterministici di stile per le schede (.typ o .md).

Regole e soglie: docs/research/2026-12-10-scrivere-schede-senza-stile-ai.md
(soglie proposte, da tarare sulle schede approvate dallo studente).

Uso: python3 -B "02) Tools/check_stile.py" <file> [--scheda] [--json]
--scheda aggiunge i controlli di struttura (marcatori `// scheda: ...`,
vedi .agents/skills/dispensa-typst/references/processo-scheda.md).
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
    "segmento_parole_max": 450,  # circa 10 minuti di lettura per apprendere; proposta
}

ORDINE = ["prima-di-leggere", "segmento", "esercizio", "autotest", "soluzioni"]

TIC = [
    r"è (?:fondamentale|cruciale|essenziale)", r"gioca(?:no)? un ruolo", r"in un mondo in cui",
    r"non solo\b.{0,60}\bma anche", r"(?:va|vale la pena) (?:sottolineat|notat)", r"è importante notare",
    r"\b(?:in sintesi|in conclusione|in definitiva)\b", r"\bviaggio\b", r"\bpanorama\b", r"\bsvelare\b",
    r"\bapprofondire\b", r"\bsfruttare\b", r"a 360 gradi", r"bastano (?:due|tre|poche) ",
    r"\bsembra\b[^.]{0,40}\bma\b", r" — ", r"vogliamo saper", r"(?:errore|sbaglio) (?:più )?(?:comune|frequente)", r"\bimmagina\b", r"\bfacciamo un passo\b",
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


def struttura(testo: str) -> list[str]:
    """Controlli fissi sui marcatori // scheda: <nome>. Ritorna gli errori."""
    marc = [(m.start(), m.group(1)) for m in re.finditer(r"(?m)^\s*//\s*scheda:\s*([a-z-]+)", testo)]
    nomi = [n for _, n in marc]
    err = []
    tappe = ["esercizio" if n in ("completa", "da-solo") else n for n in nomi]
    pos = []
    for tappa in ORDINE:
        if tappa not in tappe:
            err.append(f"manca il marcatore '{tappa if tappa != 'esercizio' else 'completa o da-solo'}'")
        else:
            pos.append(tappe.index(tappa))
    if pos != sorted(pos):
        err.append("ordine sbagliato: prima-di-leggere, segmento, esercizio, autotest, soluzioni")
    for minimo, nome in ((2, "perche"), (1, "controllo")):
        if nomi.count(nome) < minimo:
            err.append(f"servono almeno {minimo} marcatori '{nome}' (trovati {nomi.count(nome)})")
    confini = marc + [(len(testo), "fine")]
    for (inizio, nome), (fine, _) in zip(confini, confini[1:]):
        blocco = testo[inizio:fine]
        if nome == "prima-di-leggere" and blocco.count("?") < 2:
            err.append("dopo 'prima-di-leggere' servono almeno 2 domande")
    seg = [i for i, (_, n) in enumerate(marc) if n == "segmento"]
    for k, i in enumerate(seg):
        fine = next((p for p, n in marc[i + 1:] if n in ("segmento", "completa", "da-solo", "autotest", "soluzioni")), len(testo))
        prosa, _ = estrai_prosa(testo[marc[i][0]:fine])
        n = len(re.findall(r"[A-Za-zÀ-ÿ]+", prosa))
        if n > SOGLIE["segmento_parole_max"]:
            err.append(f"segmento {k + 1}: {n} parole > {SOGLIE['segmento_parole_max']}")
    for riga, r in enumerate(testo.splitlines(), 1):
        for f in re.findall(r"\$[^$]*\$", r):
            if re.search(r'(?<!["\w])\d+\.\d+(?![^"]*")', f):
                err.append(f"riga {riga}: decimale col punto in una formula ({f[:30]})")
    return err


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("file")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--scheda", action="store_true", help="controlla anche struttura e marcatori")
    a = ap.parse_args()
    with open(a.file, encoding="utf-8") as f:
        testo = f.read()
    r = analizza(testo)
    if a.scheda:
        r["errori"] += struttura(testo)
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
