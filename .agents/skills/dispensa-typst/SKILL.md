---
name: dispensa-typst
disable-model-invocation: true
description: Crea, compila e valida dispense Typst (4-8 pp. A4 naturali, stile clean Blu Reale per tablet) e mappe master per [1945] Elettrotecnica.
---

# Dispensa Typst d'Esame — Stile Unico Blu Reale (`#0038a8`) & Budget 26–28 Minuti

Segui `AGENTS.md` (`grounded`, `crop-first`, `verify-math`, solo monofase). Lo stile unico è bloccato in [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/_stile.typ) sopra Typst Universe (`@preview/non-boring-notes:0.3.1` per dispense/mappe e `@preview/cram-snap:0.2.2` per il formulario).

## Stile Tablet Clean & Divieto Assoluto di Override Tipografici
Nei file `.typ` di `03) Dispense/` (escluso `_stile.typ`) è **vietato**:
- scrivere `#set text(size: ...)`, `#set par(leading/spacing: ...)`, `#set page(margin: ...)`, `#set list/enum(spacing: ...)` o `text(size: ...)`;
- passare `size`, `leading`, `spacing`, `margin`, `margin-x`, `margin-y` nei parametri di `#show:`;
- impostare `inset:` personalizzati nei `#table(...)` o inserire `#pagebreak()` artificiali per schiacciare il contenuto;
- **nelle dispense d'esame (`XX - <Argomento>.typ`)**: usare `#note`, `#important`, `#attention` (usare esclusivamente `#analogia-box("Titolo")[...]` e `#attenzione-box("Titolo")[...]`) o inserire grassetti `*...*` nel corpo della prosa (testo pulito per evidenziare sul tablet; grassetti ammessi solo nei titoli e nelle intestazioni/Totale di `#table`). *(Le master map `Mappa argomenti.typ` e `Formulario monofase.typ` sono esenti dal divieto di grassetti.)*

Se una dispensa risulta troppo lunga, **asciuga la prosa**, non rimpicciolire mai i font. `check_links.py` blocca automaticamente ogni violazione.

## Sequenza di Produzione (5 Passi)

### 1. Fonti & Figure (`crop-first`)
- Ancora il testo a `01) Materiale/Teoria/teoria-01..30` e verifica eventuali errata in [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1).
- Per ogni figura: `render_page.py "<pdf>" <pag> --grid`, poi `--crop x0,y0,x1,y1 --pad 0.05 --output "03) Dispense/figures/<modulo>/<nome>.png"` (300 DPI). Ispeziona ogni PNG con `read_file` prima di includerlo con `#image(...)`.
*Done when*: fonti mappate con `#page=N` validi e tutti i ritagli ispezionati a 300 DPI.

### 2. Verifica Matematica (`verify-math`)
- Verifica ogni esempio numerico o tabella con `python3 "02) Tools/solve_circuit.py" <subcommand> ...` (`< 1e-6`).
*Done when*: tutti i valori stampati in dispensa coincidono con l'output reale di `solve_circuit.py`.

### 3. Stesura in Typst (`_stile.typ` & Granularità)
- **Dispense d'esame (`03) Dispense/XX - <Argomento>.typ`)**: importa `#import "_stile.typ": *` e `#show: dispensa-doc.with(...)`; flusso naturale di **`4–8` pagine A4**, zero grassetti nel corpo, `#analogia-box("Idea in parole semplici")[...]` per l'intuizione, dimostrazioni numerate granulari passo-passo, e `#table(...)` `Mappa di Svolgimento` calibrata su **`26–28 min`** reali (`<= 30 min`, riga `Totale` coerente).
- **Mappe e Formulario (`Mappa argomenti.typ`, `Formulario monofase.typ`)**: usano rispettivamente `dispensa-doc` e `formulario-doc` (esenti dal limite `4–8` pp. / `30 min`).
- Cita sempre con `#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...#page=N")[...]` (`%28`/`%29` e `%20` codificati).
*Done when*: file `.typ` salvato con `#import "_stile.typ": *`, zero override, zero grassetti in prosa e link codificati.

### 4. Stadio 1 — Compilazione, Link, No-Override & Respiro Verticale
```bash
typst compile "03) Dispense/<file>.typ" "03) Dispense/<file>.pdf"
python3 "02) Tools/check_links.py" --dispensa "03) Dispense/<file>.typ"
python3 "02) Tools/check_layout.py" "03) Dispense/<file>.pdf"
```
*(Usa `--master` per `Mappa argomenti.typ` e `--profile formulario` su `Formulario monofase.pdf`.)*
*Done when*: `typst compile` (zero font warning), `check_links.py` e `check_layout.py` escono tutti con `0` errori.

### 5. Stadio 2 — Contrarian Indipendente (`Model: "flash"`, sola lettura)
Lancia 1 subagente Contrarian indipendente che verifichi: (a) fedeltà a `teoria-01..30` e assenza di contenuti trifase, (b) valori numerici su `solve_circuit.py`, (c) realismo KLM-GOMS `<= 28 min`, (d) ispezione visiva PNG di tutte le pagine (`render_page.py` + `read_file`: stile Blu Reale `#0038a8`, zero grassetti in prosa, zero overflow, zero tabelle compresse, crop puliti).
*Done when*: il Contrarian restituisce `0 BLOCKER` su tutti e 4 i punti.
