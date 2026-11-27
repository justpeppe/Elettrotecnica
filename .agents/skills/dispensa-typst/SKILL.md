---
name: dispensa-typst
disable-model-invocation: true
description: Compila e valida dispense Typst d'esame (4-5 pp. A4) o mappe master per [1945] Elettrotecnica.
---

# Dispensa Typst d'Esame — Elettrotecnica (Budget 26–28 Minuti)

Protocollo per creare, compilare e validare le dispense in `04) Dispense/` sulle fonti di `01) Materiale/` (applica `AGENTS.md`: solo monofase, `grounded`, `crop-first`, `verify-math`). Golden Template di stile e impaginazione: [01_Potenza_AC_Boucherot_e_Rifasamento.typ](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/01_Potenza_AC_Boucherot_e_Rifasamento.typ).

## 1. Calibrazione KLM-GOMS (`4–5 pagine`, `26–28 min` reali) vs Mappa Master
- **Dispensa di argomento (`04) Dispense/<XX>_<Argomento>.typ`)**:
  - **Ambito**: un modulo o sotto-modulo di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2) (`3–4` schemi ritagliati, `1–2` derivazioni algebriche complete, `1` esempio numerico verificato con `solve_circuit.py`).
  - **Budget KLM-GOMS (`target 26–28 min`, cap `<= 30 min`)**: schemi quotati `~6–8 min`, derivazioni/unità `~11–12 min`, esempio/commenti `~8–9 min`.
  - **Impaginazione e tabella iniziale**: esattamente **`4–5` pagine A4** a sezioni chiuse (`#pagebreak()`, zero righe/titoli orfani); Pagina 1 apre con `Mappa di Svolgimento` (tempi parziali `<= 30 min`, riga `Totale` coerente).
- **Mappa Master (`00_Mappa_Master_Argomenti.typ`) e Formulario (`Formulario_Monofase_Cheatsheet.typ`)**: esenti dal cap `4–5 pp.` / `30 min`; validare con `check_links.py --master`.
- **Citazioni**: `#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...#page=N")[...]` validato su `.scratch/pdf_index.json` (`%28`/`%29` codificati).

## 2. Figure (`crop-first`) & Calcoli (`verify-math`)
1. **Griglia & Crop**: `python3 "03) Tools/render_page.py" "<pdf>" <pag> --grid`, poi `--crop x0,y0,x1,y1 --pad 0.05 --output "04) Dispense/figures/<modulo>/<nome>.png"` (300 DPI). Ispeziona ogni PNG con `read_file` prima di includerlo con `#image("figures/<modulo>/<nome>.png")`.
2. **Solver**: verifica ogni valore numerico con `python3 "03) Tools/solve_circuit.py" <subcommand> ...` (`< 1e-6`) e controlla [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1).

## 3. Gate a 2 Stadi
1. **Stadio 1 (deterministico)**:
   ```bash
   typst compile "04) Dispense/<file>.typ" "04) Dispense/<file>.pdf"
   python3 "03) Tools/check_links.py" --dispensa "04) Dispense/<file>.typ"
   ```
   *(Usare `--master` per `00_Mappa_Master_Argomenti.typ` e `Formulario_Monofase_Cheatsheet.typ`.)*
   *Done when*: compilazione `exit 0` e validatore `PASS`.
2. **Stadio 2 (Subagente Contrarian indipendente — `Model: "flash"`, sola lettura)**: lancia 1 subagente Contrarian che verifichi: (a) fedeltà 100% a `teoria-01..30` e assenza di contenuti trifase, (b) conti confermati da `solve_circuit.py`, (c) realismo KLM-GOMS `<= 28 min`, (d) ispezione visiva PNG di tutte le pagine (`render_page.py` + `read_file`: zero overflow, crop puliti).
   *Done when*: il Contrarian restituisce `0 BLOCKER` su tutti e 4 i punti.
