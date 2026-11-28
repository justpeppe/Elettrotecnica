# `[1945]` Elettrotecnica — Archivio di Studio (Solo Monofase)

> **Corso:** Elettrotecnica (`[1945]`, UniME, Prof. B. Azzerboni & A. Giordano) · **Programma:** **solo monofase** (esclusi `Trifase_Cap-*`, Sistemi Elettrici e Antincendio).
> **Esame:** scritto `0–27/30` (ammissione `>= 15/30`) + orale `-4/+4` sommato allo scritto (lode `>= 30/30`). Vedi [`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2).

## Dove Trovi Cosa

| Percorso | Contenuto |
|---|---|
| [`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md) | Come lavoriamo (ciclo 4 passi, routine lun–ven, metodo scritto e 4 controlli semplici) |
| [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md) | Calendario dei 15 argomenti (`01..15`) sui 30 PDF ufficiali + prove d'esame consigliate |
| [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md) | Registro personale errori (`Concetto` vs `Calcolo`) e tabella simulazioni cronometrate (`90 min`) |
| [`01) Materiale/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/) | Fonti ufficiali: `Teoria/` (`teoria-01..30`), `Appunti/` (`Sofia Gregorio`, `Docsity`, `Impianti`), `Riferimenti/` ([`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1)), `Soluzioni/` (44 prove 2021–2026) |
| [`02) Tools/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Tools/) | Script Python per verifica circuiti, ritagli 300 DPI, ricerca PDF e controlli automatici (usare `python3 -B`) |
| [`03) Dispense/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/) | Dispense PDF per tablet (`01..15`), pacchetti NotebookLM/quiz in `packs/` (con [`audio-prompt-template.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/packs/audio-prompt-template.md)), sorgenti Typst in [`Typst/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/) |
| [`04) Esercizi svolti/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Esercizi%20svolti/) | Esercizi risolti verificati (sottocartelle create man mano che svolgi gli esercizi) |

## Avvio Rapido

```bash
python3 -B "02) Tools/check_env.py"
python3 -B "02) Tools/check_links.py"
python3 -B -m unittest discover -s "02) Tools" -p "test_*.py" -v
```
