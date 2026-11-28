---
name: dispensa-typst
disable-model-invocation: true
description: Crea, compila e valida dispense Typst (stile design.md in _stile.typ) e pack NotebookLM per Blocchi 01..05 (sottoblocchi 01.1..05.2) di [1945] Elettrotecnica.
---

# Dispensa Typst d'Esame — Blocchi `01..05` (`01.1..05.2`)

Segui `AGENTS.md` (`grounded`, `crop-first`, `verify-math`, `human-italian`, solo monofase). Lo stile unico tarato su `design.md` è definito esclusivamente in [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/_stile.typ).

## Costrutti Tipografici Consentiti
Nelle dispense dentro `03) Dispense/Typst/` usa solo:
- `#import "_stile.typ": *` e `#show: dispensa-doc.with(...)`;
- `#analogia-box("Analogia: ...")[...]` (una per ogni concetto nuovo o controintuitivo) e `#attenzione-box("Errore tipico: ...")[...]`;
- titoli `=`, `==`, `===`, elenchi `1.` / `-`, formule `$...$`, `#table(...)` e `#figure(image("../figures/..."), caption: [...])`. Lascia tutta la formattazione a `_stile.typ` (validata da `check_links.py --dispensa`).

## Principio Didattico ("Zero Muri Tecnici")
Lo studente parte spesso da `1/5` e lavora a tempo pieno: la dispensa deve spiegare tutto da zero senza salti.
- **Sequenza fissa per ogni concetto:** `1) Intuizione fisica + Analogia quotidiana` → `2) Definizione e convenzione dei segni` → `3) Formula centrata` → `4) Esempio svolto passo-passo con ogni passaggio algebrico esplicito`.
- Aggiungi un passaggio in più piuttosto che darlo per scontato; specifica sempre *quando* una formula vale e *quando* è inapplicabile.

## Flusso in 5 Passi (per ogni Sottoblocco `01.1..05.2`)

### 1. Raccolta Fonti Complete & Copertura (`coverage.json`)
- Leggi `teoria-XX` ufficiali + i sotto-PDF in `01) Materiale/Appunti/Divisi/` (`Sofia-Gregorio-Blocco-0X-...pdf` e `Docsity-Blocco-0X-...pdf`) + `RELAZIONI.md` + `errata-compiti.pdf`.
- **Importante per `Sofia Gregorio` (scansioni):** ispeziona le pagine assegnate in `coverage.json` con `python3 -B "02) Tools/render_page.py" "<pdf>" <pag>` e `read_file` per estrarre **tutti** gli esercizi ed esempi svolti a lezione (con le convenzioni esatte del Prof. Azzerboni).
- Registra la dispensa in `03) Dispense/Typst/coverage.json` (`dispense.<nome>.typ`) con `required_teoria` e `min_figures`.
*Done when:* tutte le pagine di `teoria-XX` e `Sofia Gregorio` del sottoblocco sono state ispezionate e registrate in `coverage.json`.

### 2. Verifica Matematica & Ritaglio Figure (`crop-first`)
- Verifica ogni esempio numerico ed esercizio inserito in dispensa con `python3 -B "02) Tools/solve_circuit.py"` (`checks.passed == true`) o con script `python3 -B -c` SymPy/NumPy sugli argomenti fuori solver (`teoria-12, 25, 28..30`).
- Per ogni figura/circuito: esegui `render_page.py "<pdf>" <pag> --grid`, poi `--crop x0,y0,x1,y1 --pad 0.05 --output "03) Dispense/figures/<blocco>/<nome>.png"` (300 DPI) e ispezionala con `read_file`.

### 3. Stesura Dispensa (`03) Dispense/Typst/<01.1> - <Titolo>.typ`) + Pack Studio
- **Dispensa PDF:** `2–14` pagine A4, testo normale senza grassetti (per evidenziare sul tablet), italiano naturale accessibile (`human-italian`). Chiudi sempre con:
  - **"Esercizi Ufficiali di Verifica"** (tracce consigliate da `01) Materiale/Soluzioni/` per allenarsi a massa nel weekend);
  - **"Come capire se sei pronto (`3/5`)"** (2–3 controlli concreti a libro chiuso).
- **Pack NotebookLM (`03) Dispense/packs/<01.1> - <Titolo>.md`):** genera sempre insieme alla dispensa:
  - elenco esatto dei PDF da caricare su **NotebookLM** (`Dispensa PDF` + `teoria-XX` + `Sofia Gregorio Blocco 0X` + `Docsity Blocco 0X`);
  - prompt audio pronto (`<= 1000` caratteri) usando [`01-prompt-audio-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/01-prompt-audio-notebooklm.md). *(Per `thea.study` non servono prompt né flashcard manuali: lo studente carica direttamente il PDF della dispensa.)*

### 4. Compilazione, Controlli Automatici e Rendering PNG (Comando Unico)
```bash
typst compile --root "03) Dispense" "03) Dispense/Typst/<file>.typ" "03) Dispense/<file>.pdf" && \
python3 -B "02) Tools/check_links.py" --dispensa "03) Dispense/Typst/<file>.typ" && \
python3 -B "02) Tools/check_layout.py" "03) Dispense/<file>.pdf" --profile handout && \
python3 -B "02) Tools/render_page.py" "03) Dispense/<file>.pdf" --all-pages
```
Ispeziona con `read_file` le immagini PNG generate in `.scratch/rendered_pages/` per confermare assenza di tagli, testi schiacciati o figure illeggibili.

### 5. Revisione Indipendente (Subagente `research` in sola lettura)
Delega a 1 subagente `research` in sola lettura una checklist binaria `PASS/FAIL`: (a) copertura 100% di `teoria-XX` + esercizi `Sofia Gregorio`, programma solo monofase; (b) conti verificati con `solve_circuit.py`/SymPy; (c) ispezione visiva PNG di tutte le pagine.
