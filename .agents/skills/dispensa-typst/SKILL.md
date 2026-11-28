---
name: dispensa-typst
disable-model-invocation: true
description: Genera, compila e valida dispense Typst da manuale (con griglia figure completa, commento attivo e Bibliografia) + Scheda Operativa (NotebookLM, esercizi post-lettura, autoverifica 3/5) per i sottoblocchi 01.1..05.2 di [1945] Elettrotecnica.
---

# Dispensa Typst d'Esame — Flusso Deterministico in 5 Fasi (`01.1..05.2`)

Segui `AGENTS.md` (`grounded`, `crop-first`, `verify-math`, `human-italian`, solo monofase). Lo stile grafico è bloccato in [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/_stile.typ).

## Costrutti Tipografici Consentiti (in `03) Dispense/Typst/`)
Usa solo: `#import "_stile.typ": *`, `#show: dispensa-doc.with(...)`, `#analogia-box("Analogia: ...")[...]`, `#attenzione-box("Errore tipico: ...")[...]`, `#figure(image("../figures/..."), caption: [...])`, `#coppia-figure("../figures/...", [...], "../figures/...", [...])`, `#testo-figura("../figures/...", [...], img-width: 34%)[...]`, titoli `=`/`==`/`===`, elenchi `1.`/`-`, formule `$...$`, `#table(...)` e `#link("file://...")[...]` (nella sola `= Bibliografia`). Testo normale senza grassetti nel corpo.

**Modello di riferimento (Golden Template):** prima di scrivere una nuova dispensa, consulta come esempio di impaginazione, tono `1/5` e struttura [`01.1 - Bipoli, Serie-Parallelo, Partitori e Stella-Triangolo.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/01.1%20-%20Bipoli%2C%20Serie-Parallelo%2C%20Partitori%20e%20Stella-Triangolo.typ) e la relativa Scheda Operativa [`packs/01.1 - Bipoli, Serie-Parallelo, Partitori e Stella-Triangolo.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/packs/01.1%20-%20Bipoli%2C%20Serie-Parallelo%2C%20Partitori%20e%20Stella-Triangolo.md).

## Griglia di Valutazione Figure & Impaginazione Attiva (Obbligatoria prima di scrivere)
Priorità visiva: preferisci sempre gli schemi puliti di `teoria-XX` quando esistono; usa `Sofia Gregorio` (o `Docsity`) per tutto ciò che compare solo a lezione. Classifica ogni figura delle fonti in 4 livelli:
- **Livello 1 (Sempre dentro):** ogni schema di un concetto, bipolo, collegamento o caratteristica $V$-$I$ + lo schema iniziale di ogni esempio/esercizio svolto.
- **Livello 2 (Step intermedi esercizi d'aula):** ogni schema intermedio in cui cambia la topologia del circuito (es. dopo eliminazione corto, dopo serie/parallelo, dopo $Y \to \Delta$).
- **Livello 3 (Solo se aggiunge intuizione):** confronti visivi chiave (es. casi limite cortocircuito vs circuito aperto).
- **Livello 4 (Esclusa):** copertine, duplicati identici o puri calcoli senza circuito/grafico.

**Regola di Impaginazione Attiva (scegli il layout per le proporzioni della figura):**
- Schemi larghi orizzontali → `#figure(image(..., width: 75%..88%), caption: [...])`.
- Coppie logiche con proporzioni simili (`serie / parallelo`, `prima -> dopo`) → `#coppia-figure(...)`.
- Schemi verticali, stretti o compatti (es. rami in parallelo verticali, mini-circuiti di un singolo step) → `#testo-figura("...", [...], img-width: 30%..42%)[testo e formula a sinistra]` per evitare di sprecare mezza pagina bianca ai lati dell'immagine.

**Regola del Commento Attivo & Zero Immaginazione:** ogni figura o `#coppia-figure` inserita va spiegata nel paragrafo adiacente (indicare nodi, versi delle frecce, perché due rami sono in serie/parallelo, cosa cambia dallo schema precedente al successivo). **Ogni esempio o esercizio svolto deve mostrare il proprio schema visivo** (ritagliato da `Sofia Gregorio`/`teoria-XX` se presente nelle fonti, oppure riferito esplicitamente allo schema della stessa sezione): lo studente non deve mai immaginare il circuito a mente.

## Stile da Manuale Naturale, Livello `1/5` & Impaginazione
- **Accessibilità livello `1/5` (obbligatoria in scrittura e review):** lo studente parte da `1/5` e lavora a tempo pieno. Spiega ogni termine, simbolo e convenzione alla prima comparsa in italiano semplice e diretto, esplicitando ogni passaggio algebrico senza salti.
- **Tono pulito:** scrivi come un vero libro di testo universitario. Zero rimandi a pagine o PDF nei titoli, nelle didascalie o nel corpo (es. mai `(teoria-01 p. 7)` o `(Sofia p. 25)` nel testo). Le fonti vivono solo nella sezione finale discreta **`= Bibliografia`**.
- **Capitoli su pagina nuova & rientri elenchi:** `_stile.typ` manda automaticamente a pagina nuova ogni capitolo di livello 1 (`= 2.`, `= 3.`, ..., `= Bibliografia`), mentre i sottoparagrafi (`== 1.1`, `== 1.2`) restano continui. Negli elenchi numerati o puntati, indenta sempre (2 spazi) eventuali righe/formule di continuazione che appartengono allo stesso punto; per passi lunghi multi-paragrafo usa sottotitoli `=== Passo 1 — ...` invece di punti numerati seguiti da testo non rientrato.
- **Sequenza fissa per concetto:** `Analogia quotidiana` → `Definizione e convenzione segni` → `Schema commentato attivamente` → `Formula centrata (con ipotesi di validità)` → `Esempio svolto con schema e ogni passaggio algebrico`.
- **Cosa entra / cosa esce (guardrail `2–28` pagine):** includi 100% dei concetti del sottoblocco, tutte le figure Livello 1–2, 1 esempio pulito per formula e gli esercizi d'aula di sintesi. Lascia fuori dalla Dispensa PDF le liste di esercizi da fare, l'autoverifica `3/5` e NotebookLM: vanno nella **Scheda Operativa** in `03) Dispense/packs/`.

---

## Flusso Operativo in 5 Fasi (Ottimizzato per Token via Subagenti `flash`)

### Fase 1 — Scout Fonti & Manifesto Figure (Subagente `research`, `Model: "flash"`)
Isola la lettura pesante delle immagini nel subagente: l'agente principale **non carica** nel proprio contesto le pagine intere di `Sofia Gregorio` o `teoria-XX`.
1. Esegui in un comando `pdftotext` su `teoria-XX`, `Docsity` (pagine del sottoblocco da `coverage.json`) ed `errata-compiti.pdf`, e renderizza in `.scratch/rendered_pages/` le pagine con schemi di `teoria-XX` e le pagine assegnate di `Sofia Gregorio`.
2. Lancia 1 subagente `research` (`Model: "flash"`) che ispeziona testo + PNG renderizzati e restituisce un **Manifesto Compatto (solo testo)** da salvare in `.scratch/dispensa-<XX.Y>-manifest.md` con:
   - elenco completo di concetti, definizioni, convenzioni e formule;
   - dati, passaggi e eventuali refusi manoscritti di tutti gli esercizi d'aula;
   - **Tabella Inventario Figure (Livelli 1–4)** con file, pagina, cosa mostra, layout (`singola` o `#coppia-figure`) e box `--crop x0,y0,x1,y1` stimato.
*Done when:* `.scratch/dispensa-<XX.Y>-manifest.md` è salvato e ogni figura delle fonti è classificata nei Livelli 1–4.

### Fase 2 — Verifica Matematica & Ritaglio Batch (`crop-first`)
1. Verifica in **un solo comando** tutti gli esempi numerici ed esercizi d'aula con `python3 -B "02) Tools/solve_circuit.py"` (`checks.passed == true`) o `python3 -B -c` SymPy/NumPy.
2. Ritaglia in **un solo comando** tutte le figure Livello 1–2 (e Livello 3 scelte) in `03) Dispense/figures/<XX.Y>/<nome>.png` a 300 DPI con `render_page.py --crop ... --pad 0.02`.
3. Ispeziona i ritagli generati con `read_file` (batch parallelo) e rifinisci subito eventuali bordi o pedici tagliati.
*Done when:* tutti i conti sono verificati (`passed == true`) e tutti i ritagli Livello 1–2 sono nitidi e integri.

### Fase 3 — Stesura Dispensa Pulita + Scheda Operativa (1 Turno Parallelo)
Scrivi in parallelo:
1. **Dispensa (`03) Dispense/Typst/<XX.Y> - <Titolo>.typ`):** testo da manuale naturale senza citazioni pagine/PDF fuori da `= Bibliografia`, tutte le figure Livello 1–2 con commento attivo, chiusura con sola **`= Bibliografia`** (link `file://` ai PDF usati).
2. **Scheda Operativa (`03) Dispense/packs/<XX.Y> - <Titolo>.md`):** strutturata in 3 blocchi ordinati:
   - `## 1. Pack NotebookLM`: elenco esatto dei PDF da caricare + prompt audio pronto (`<= 1000` caratteri da [`01-prompt-audio-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/01-prompt-audio-notebooklm.md)) + nota `thea.study`.
   - `## 2. Percorso Post-Lettura (Esercizi in Ordine)`: scaletta numerata `1 -> 2 -> 3 -> 4` di cosa fare su carta appena finita la dispensa (esercizi guidati d'aula + tracce ufficiali da `01) Materiale/Soluzioni/`).
   - `## 3. Autoverifica (Livello 3/5)`: 3 controlli concreti a libro chiuso prima di passare al sottoblocco successivo.
3. **Copertura (`03) Dispense/Typst/coverage.json`):** registra la dispensa in `dispense.<file>.typ` con `required_teoria`, `sofia_pages`, `docsity_pages` e `min_figures` pari al numero effettivo di figure Livello 1–2.
*Done when:* `.typ`, Scheda Operativa `.md` e `coverage.json` sono salvati.

### Fase 4 — Compilazione, Gate Automatici & Rendering PNG (Comando Unico)
```bash
typst compile --root "03) Dispense" "03) Dispense/Typst/<file>.typ" "03) Dispense/<file>.pdf" && \
python3 -B "02) Tools/check_links.py" --dispensa "03) Dispense/Typst/<file>.typ" && \
python3 -B "02) Tools/check_links.py" "03) Dispense/packs/<file>.md" && \
python3 -B "02) Tools/check_layout.py" "03) Dispense/<file>.pdf" --profile handout && \
python3 -B "02) Tools/render_page.py" "03) Dispense/<file>.pdf" --all-pages
```
*Done when:* l'intera catena termina con `exit 0` (`PASS` su link, pulizia testo, layout Butterick/WCAG e PNG renderizzati).

### Fase 5 — Review Finale Indipendente (Subagente `research`, `Model: "flash"`)
L'agente principale **non carica** tutte le PNG finali nel proprio contesto: delega l'ispezione completa a 1 subagente `research` (`Model: "flash"`) con checklist binaria `PASS/FAIL`:
- **(a) Copertura & Solo Monofase:** 100% di `teoria-XX` + esercizi `Sofia Gregorio` + `Docsity`, zero trifase.
- **(b) Griglia Figure, Commento Attivo & Zero Immaginazione:** tutte le figure Livello 1–2 del Manifesto sono presenti, nitide e argomentate nel testo accanto; ogni esempio/esercizio svolto ha il proprio schema visivo (nessun circuito lasciato all'immaginazione).
- **(c) Accessibilità `1/5`, Matematica, Pulizia Manuale & Scheda Operativa:** spiegazioni semplici e complete per livello `1/5` (zero salti logici o gergo non spiegato), conti coerenti con `solve_circuit.py`/SymPy, zero citazioni pagine/PDF fuori da `= Bibliografia`, prompt NotebookLM `<= 1000` caratteri.
- **(d) Ispezione Visiva PNG (`p1..pN`):** ogni capitolo `=` (dal `2.` in poi) inizia su pagina nuova, nessun punto elenco con testo di continuazione non rientrato, nessuna pagina tagliata, nessuna formula fuori margine, nessun pedice mozzato nelle figure.

Se emergono `FAIL`, l'agente principale apre solo le pagine segnalate, applica i fix (massimo 2 round) e riesegue la Fase 4.
*Done when:* tutti i 4 punti `(a)–(d)` sono `PASS` e la Fase 4 termina con `exit 0`.
