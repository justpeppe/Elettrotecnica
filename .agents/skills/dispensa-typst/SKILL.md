---
name: dispensa-typst
description: Genera, compila e valida dispense teoriche d'esame in Typst per [1945] Elettrotecnica (UniME, Prof. Bruno Azzerboni — SOLO monofase, no Trifase): 4-5 pagine A4 chiuse in 04) Dispense/, budget KLM-GOMS <= 26-28 min, ritagli isolati --crop a 300 DPI, verifica numerica con solve_circuit.py e audit a 2 stadi (check_links.py + subagente Contrarian indipendente). Attivare con /dispensa-typst o quando lo studente chiede di creare, rigenerare o verificare una dispensa teorica o la mappa master in Typst.
---

# Dispensa Typst d'Esame — Elettrotecnica (Budget 30 Minuti)

Protocollo per creare, compilare e validare le dispense in `04) Dispense/` sul materiale ufficiale del Prof. Bruno Azzerboni (`01) Materiale/`). Golden Template di riferimento per stile, density e impaginazione: [01_Potenza_AC_Boucherot_e_Rifasamento.typ](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/01_Potenza_AC_Boucherot_e_Rifasamento.typ).

> **Nota di Programma (SOLO MONOFASE / NO TRIFASE)**: Escludi sempre argomenti trifase (`Trifase_Cap-*`), Sistemi Elettrici e Antincendio.

## 1. Calibrazione KLM-GOMS (`4–5 pagine`, `26–28 min` reali) vs Mappa Master
- **Dispensa di argomento (`04) Dispense/<XX>_<Argomento>.typ`)**:
  - **Ambito**: un singolo modulo o sotto-modulo di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2) (max `3–4` schemi ritagliati, `1–2` derivazioni algebriche complete, `1` esempio numerico verificato con `solve_circuit.py`).
  - **Budget KLM-GOMS (`target 26–28 min`, cap `<= 30 min`)**: stima il tempo *reale* di scrittura e disegno a mano su foglio d'esame:
    - **Schemi e diagrammi quotati** (`3–4` figure semplici / triangoli / fasori): `~6–8 min` (~2 min/schema).
    - **Derivazioni e formule chiave** (passaggi algebrici espliciti + unità SI): `~11–12 min`.
    - **Esempio numerico + commenti fisici / casi limite**: `~8–9 min`.
  - **Typst chiuso**: compilare con `typst compile` in esattamente **`4–5` pagine A4** a sezioni chiuse (`#pagebreak()`, zero titoli o righe orfane).
  - **Tabella iniziale**: inserire `Mappa di Svolgimento` in Pagina 1 con tempi parziali (`somma <= 30 min`, target `26–28 min`) e riga `Totale` coerente con la somma delle righe (verificata automaticamente da `check_links.py --dispensa`).
- **Mappa Master (`04) Dispense/00_Mappa_Master_Argomenti.typ`)** e **Formulario (`04) Dispense/Formulario_Monofase_Cheatsheet.typ`)**:
  - Esenti dal vincolo `4–5` pagine e `<= 30 min`; validare sempre con `check_links.py --master` (che verifica link `file://`, limiti pagina contro `.scratch/pdf_index.json`, immagini `#image(...)` e presenza del PDF compilato).
- **Fonti**: `#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...#page=N")[...]` validato su `.scratch/pdf_index.json` (`%28`/`%29` codificati; ogni formula accompagnata da convenzione, ipotesi e unità di misura).

## 2. Ritaglio Esclusivo Figure (`crop-first`)
Vietato inserire pagine intere di PDF nelle dispense: ritagliare solo la singola figura, schema o grafico.
1. **Griglia 150 DPI**: `python3 "03) Tools/render_page.py" "<pdf>" <pag> --grid`, poi ispezionare con `read_file`.
2. **Crop 300 DPI**: `python3 "03) Tools/render_page.py" "<pdf>" <pag> --crop x0,y0,x1,y1 --pad 0.05 --output "04) Dispense/figures/<modulo>/<nome>.png"` (margini integri su pallini, frecce e assi), verificare con `read_file` e includere con `#image("figures/<modulo>/<nome>.png")`.

## 3. Verifica Numerica Obbligatoria (`verify-math`)
Ogni esempio svolto o tabella numerica inclusa in dispensa (circuito DC, AC fasoriale, Thévenin/Norton, Millman, generatori controllati, mutuo accoppiamento, Boucherot/rifasamento monofase, transitorio RC/RL/RLC) deve essere verificata prima della compilazione con:
```bash
python3 "03) Tools/solve_circuit.py" <subcommand> ...
```
Includere in dispensa solo valori coerenti con il solver (`< 1e-6`) e citare eventuali errata di [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1) se si richiama una traccia storica.

## 4. Gate a 2 Stadi (Prima del Rilascio)
1. **Stadio 1 (deterministico — 0 token)**: compilare il `.pdf` ed eseguire il validatore:
   ```bash
   typst compile "04) Dispense/<file>.typ" "04) Dispense/<file>.pdf"
   python3 "03) Tools/check_links.py" --dispensa "04) Dispense/<file>.typ"
   ```
   *(Per `00_Mappa_Master_Argomenti.typ` o `Formulario_Monofase_Cheatsheet.typ` usare `--master` al posto di `--dispensa`.)*
   Correggere pagine (`4–5`), tempi (`<= 30 min`), immagini mancanti o link fuori limite prima di passare allo Stadio 2.
2. **Stadio 2 (Subagente Contrarian indipendente — `Model: "flash"`, read-only)**: a Stadio 1 `PASS`, lanciare obbligatoriamente 1 subagente Contrarian indipendente (`Model: "flash"`, sola lettura) che verifichi in autonomia:
   - **(a) Fedeltà 100% alle fonti**: confronto con `01) Materiale/Teoria/teoria-XX-*.pdf` (convenzioni, simboli, zero contenuti Trifase o fuori programma).
   - **(b) Matematica verificata**: ogni calcolo/esempio confermato da `03) Tools/solve_circuit.py` e coerente con `errata-compiti.pdf`.
   - **(c) Timing KLM-GOMS realistico**: verifica che lo svolgimento completo a mano (schemi + formule + testo) rientri davvero in `26–28 min` (`<= 30 min`).
   - **(d) Ispezione visiva PNG di ogni pagina**: renderizzare tutte le pagine del `.pdf` compilato con `render_page.py` e ispezionarle con `read_file` per confermare zero overflow, zero righe/titoli orfani, zero formule sovrapposte e crop puliti senza bordi spuri.
