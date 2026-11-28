---
name: dispensa-typst
disable-model-invocation: true
description: Crea, compila e valida dispense Typst (2-14 pp. A4 stile classico 12pt, Blu Reale #0038a8) e mappe master per [1945] Elettrotecnica.
---

# Dispensa Typst d'Esame — Stile Classico 12pt (`#0038a8`) & Copertura 100%

Segui `AGENTS.md` (`grounded`, `crop-first`, `verify-math`, solo monofase). Lo stile unico (`12pt`, margini `2.5 cm`, zero grassetti nel corpo) è bloccato in [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/_stile.typ).

## Costrutti Tipografici Consentiti
Nelle dispense dentro `03) Dispense/Typst/` usa solo:
- `#import "_stile.typ": *` e `#show: dispensa-doc.with(...)`;
- `#analogia-box("Analogia: ...")[...]` (inseriscine una per ogni concetto nuovo o controintuitivo) e `#attenzione-box("...")[...]`;
- titoli `=`, `==`, elenchi `1.` / `-`, formule `$...$` e `#table(...)` standard senza override tipografici (le violazioni come `#set text`, `#pagebreak`, `#strong`, `*...*` o `Trifase_Cap-*` sono bloccate da `check_links.py`).

## Flusso in 5 Passi

### 1. Mappatura Fonti e Copertura (`coverage.json`)
- Consulta `01) Materiale/Riferimenti/Argomenti.md`, `RELAZIONI.md`, `errata-compiti.pdf`, tutti i `teoria-XX` dell'unità, [`Sofia Gregorio`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=1) e `Docsity`.
- Registra la nuova dispensa in `03) Dispense/Typst/coverage.json` (`required_teoria` + `min_figures`) e spunta pagina per pagina ogni teorema, caso particolare e figura di `teoria-XX` prima di scrivere.
*Done when*: voce aggiunta in `Typst/coverage.json` e checklist completa dei concetti e delle figure presenti nei PDF assegnati.

### 2. Verifica Matematica & Ritaglio Figure (`crop-first`)
- Verifica ogni esempio numerico con `python3 -B "02) Tools/solve_circuit.py"` (`checks.passed == true`) o con script `python3 -B -c` SymPy/NumPy sugli argomenti fuori solver (`teoria-12, 25, 28..30`).
- Per ogni figura (da `Teoria/`, `Sofia Gregorio` o `Docsity`): esegui `render_page.py "<pdf>" <pag> --grid`, poi `--crop x0,y0,x1,y1 --pad 0.05 --output "03) Dispense/figures/<modulo>/<nome>.png"` (300 DPI) e ispezionala con `read_file`.
*Done when*: esempi verificati numericamente e tutte le figure ispezionate come PNG puliti.

### 3. Stesura in Typst (`03) Dispense/Typst/` & Granularità)
- **Dispense (`03) Dispense/Typst/<01..15> - <Argomento>.typ`)**: flusso naturale di **`2–14` pagine A4**, zero grassetti nel corpo (per evidenziare sul tablet), più `#analogia-box(...)` sui nodi concettuali, spiegazioni granulari passo-passo (`1. Spiegazione semplice` -> `formula centrata`), 1–2 esempi svolti completi, zero sigle o gergo AI (rispetta `human-italian`).
- **Pack argomento (`03) Dispense/packs/<01..15> - <Argomento>.md`)**: genera insieme alla dispensa anche il file pack usando [`audio-prompt-template.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/packs/audio-prompt-template.md) (~1000 caratteri) + `6–8` domande e flashcard per TheaStudy (`Domanda 1..`, `Flashcard 1..`).
- **Formulario (`Formulario monofase.typ`, se presente)**: usa `formulario-doc`.
- Cita sempre con `#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...#page=N")[...]` (`%28`/`%29` e `%20` codificati) e immagini con `../figures/...`.
*Done when*: file `.typ` salvato in `03) Dispense/Typst/` con copertura 100% di `coverage.json`.

### 4. Stadio 1 — Compilazione, Copertura, Link & Layout
```bash
typst compile --root "03) Dispense" "03) Dispense/Typst/<file>.typ" "03) Dispense/<file>.pdf"
python3 -B "02) Tools/check_links.py" --dispensa "03) Dispense/Typst/<file>.typ"
python3 -B "02) Tools/check_layout.py" "03) Dispense/<file>.pdf"
```
*(Usa `--master` per `Mappa argomenti.typ` e `--profile formulario` su `Formulario monofase.pdf`.)*
*Done when*: `typst compile`, `check_links.py` e `check_layout.py` escono con `0` errori.

### 5. Stadio 2 — Contrarian Indipendente (`Model: "inherit"`, sola lettura)
Lancia 1 subagente Contrarian indipendente su modello `inherit` con checklist binaria `PASS/FAIL` per ogni `teoria-XX` assegnato: (a) copertura completa di teoremi, casi limite e assenza di contenuti trifase; (b) conti e segni verificati contro `solve_circuit.py`/SymPy; (c) ispezione visiva PNG di tutte le pagine (stile classico 12pt `#0038a8`, analogie multiple, crop nitidi, zero tagli).
*Done when*: il Contrarian restituisce `0 BLOCKER` e `PASS` su ogni `teoria-XX` di `coverage.json`.
