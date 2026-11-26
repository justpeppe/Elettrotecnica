---
name: dispensa-typst
description: Genera, compila e valida dispense teoriche d'esame in Typst per [1945] Elettrotecnica (UniME, Prof. Bruno Azzerboni — SOLO monofase, no Trifase): 4-5 pagine A4 chiuse in 04) Dispense/, budget <= 30 min, ritagli isolati --crop a 300 DPI, verifica numerica con solve_circuit.py e controllo automatico con check_links.py (--dispensa o --master). Attivare con /dispensa-typst o quando lo studente chiede di creare, rigenerare o verificare una dispensa teorica o la mappa master in Typst.
---

# Dispensa Typst d'Esame — Elettrotecnica (Budget 30 Minuti)

Protocollo per creare, compilare e validare le dispense in `04) Dispense/` sul materiale ufficiale del Prof. Bruno Azzerboni (`01) Materiale/`).

> **Nota di Programma (SOLO MONOFASE / NO TRIFASE)**: Escludi sempre argomenti trifase (`Trifase_Cap-*`), Sistemi Elettrici e Antincendio.

## 1. Calibrazione Dispensa (`4–5 pagine`, `<= 30 min`) vs Mappa Master
- **Dispensa di argomento (`04) Dispense/<XX>_<Argomento>.typ`)**:
  - **Ambito**: un singolo modulo o sotto-modulo di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2) (max `3–4` schemi ritagliati, `1–2` derivazioni algebriche complete, `1` esempio numerico verificato con `solve_circuit.py`).
  - **Typst chiuso**: compilare con `typst compile` in esattamente **`4–5` pagine A4** a sezioni chiuse (`#pagebreak()`, zero titoli o righe orfane).
  - **Tabella iniziale**: inserire `Mappa di Svolgimento` in Pagina 1 con tempi parziali (`somma <= 30 min`, target `26–28 min`) e riga `Totale` coerente con la somma delle righe (verificata automaticamente da `check_links.py --dispensa`).
- **Mappa Master (`04) Dispense/00_Mappa_Master_Argomenti.typ`)**:
  - Esente dal vincolo `4–5` pagine e `<= 30 min`; validare sempre con `check_links.py --master` (che verifica link `file://`, limiti pagina contro `.scratch/pdf_index.json`, immagini `#image(...)` e presenza del PDF compilato).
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
Includere in dispensa solo valori coerenti con il solver (`< 1e-6`) e citare eventuali errata di [Elenco-Errori-Compiti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Elenco-Errori-Compiti_20231121.pdf#page=1) se si richiama una traccia storica.

## 4. Gate a 2 Stadi (Prima del Rilascio)
1. **Stadio 1 (deterministico)**: compilare il `.pdf` ed eseguire il validatore:
   ```bash
   typst compile "04) Dispense/<file>.typ" "04) Dispense/<file>.pdf"
   python3 "03) Tools/check_links.py" --dispensa "04) Dispense/<file>.typ"
   ```
   *(Per `00_Mappa_Master_Argomenti.typ` usare `--master` al posto di `--dispensa`.)*
   Correggere pagine (`4–5`), tempi (`<= 30 min`), immagini mancanti o link fuori limite prima di passare allo Stadio 2.
2. **Stadio 2 (audit visivo e teorico)**: renderizzare le pagine del PDF compilato con `render_page.py` e ispezionarle con `read_file` per confermare crop puliti (zero testo/bordi spuri), formule leggibili, assenza di overflow/orfane e piena aderenza al programma monofase del Prof. Azzerboni.
