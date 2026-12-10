# `[1945]` Elettrotecnica — Archivio di Studio (Solo Monofase)

> **Corso:** Elettrotecnica (`[1945]`, UniME, Prof. B. Azzerboni & A. Giordano) · **Programma:** **solo monofase** (esclusi `Trifase_Cap-*`, Sistemi Elettrici e Antincendio).
> **Esame:** scritto `0–27/30` (ammissione `>= 15/30`) + orale `-4/+4` sommato allo scritto (lode `>= 30/30`). Vedi [`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2).

## Dove Trovi Cosa

| Percorso | Contenuto |
|---|---|
| [`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md) | Come lavoriamo: gradino della sera, metodo scritto, controlli di padronanza, decisioni |
| [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md) | Scala a gradini `1..11` partendo dai compiti d'esame, con scadenze calcolate da [`calendario_scala.py`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/calendario_scala.py) |
| [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md) | Registro serale (minuti reali), errori (`Concetto` vs `Calcolo`) e simulazioni a tempo (`90 min`) |
| [`01) Materiale/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/) | Fonti ufficiali: `Teoria/` (`teoria-01..30`), `Appunti/Divisi/` (`Sofia Gregorio` e `Docsity` per blocco, solo monofase), `Riferimenti/` ([`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1)), `Soluzioni/` (44 prove 2021–2026) |
| [`02) Tools/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Tools/) | Script Python per verifica circuiti, ritagli 300 DPI, ricerca PDF e controlli automatici (usare `python3 -B`) |
| [`03) Dispense/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/) | Schede di gradino `4–6` pp (`Gradino NN - Titolo`), sorgenti Typst in [`Typst/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/) |
| [`04) Esercizi svolti/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Esercizi%20svolti/) | Esercizi risolti verificati (`Blocco_01_Reti_DC` .. `Blocco_05_Orale_Rari`) |
| [`06) Archivio/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/) | Vecchie dispense `01.1..01.4`, pack NotebookLM e piani superati (`dispense-v1/`) |
| [`05) Prompt/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/README.md) | Modelli di prompt pronti (audio NotebookLM, dispense, dubbi/orale, esercizi guidati, PDF esercizi, analisi errori, ricalibrazione) |

## Avvio Rapido

```bash
python3 -B "02) Tools/check_env.py"
python3 -B "02) Tools/check_links.py"
python3 -B -m unittest discover -s "02) Tools" -p "test_*.py" -v
```
