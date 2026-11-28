# `[1945]` Elettrotecnica — Archivio di Studio (Solo Monofase)

> **Corso:** Elettrotecnica (`[1945]`, UniME, Prof. B. Azzerboni & A. Giordano) · **Programma:** **solo monofase** (esclusi `Trifase_Cap-*`, Sistemi Elettrici e Antincendio).
> **Esame:** scritto `0–27/30` (ammissione `>= 15/30`) + orale `-4/+4` sommato allo scritto (lode `>= 30/30`). Vedi [`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2).

## Dove Trovi Cosa

| Percorso | Contenuto |
|---|---|
| [`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md) | Come lavoriamo (ciclo 4 passi, routine lun–ven, metodo scritto, metriche M1–M4) |
| [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md) | Calendario delle 15 unità sui 30 PDF ufficiali + prove d'esame consigliate |
| [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md) | Registro personale errori `C`/`A` e tabella simulazioni cronometrate (`90 min`) |
| [`01) Materiale/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/) | Fonti ufficiali: `Teoria/` (`teoria-01..30`), `Appunti/` (`Sofia Gregorio`, `Docsity`, `Impianti`), `Riferimenti/` ([`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1)), `Soluzioni/` (44 prove 2021–2026) |
| [`02) Tools/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Tools/) | Script Python per verifica circuiti, ritagli 300 DPI, ricerca PDF e controlli automatici (usare `python3 -B`) |
| [`03) Dispense/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/) | PDF pronti per tablet ([`Mappa argomenti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Mappa%20argomenti.pdf#page=1), [`Formulario monofase.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Formulario%20monofase.pdf#page=1), dispense), sorgenti in [`Typst/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/), figure e pacchetti NotebookLM/quiz in `packs/` |
| [`04) Esercizi svolti/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Esercizi%20svolti/) | Esercizi risolti verificati (sottocartelle create on-demand per modulo) |

## Avvio Rapido

```bash
python3 -B "02) Tools/check_env.py"
python3 -B "02) Tools/check_links.py"
typst compile --root "03) Dispense" "03) Dispense/Typst/Mappa argomenti.typ" "03) Dispense/Mappa argomenti.pdf"
python3 -B -m unittest discover -s "02) Tools" -p "test_*.py" -v
```
