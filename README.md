# `[1945]` Elettrotecnica — Prof. Bruno Azzerboni & Anna Giordano

Repository per lo studio, il tutoring interattivo e la preparazione dell'esame di **Elettrotecnica** (`9 CFU`, `ING-IND/31`, Università degli Studi di Messina — A.A. 2026/2027, Prof. Bruno Azzerboni & Anna Giordano).

> **Modalità Esame 2026/2027**: Scritto max **`27/30`** (soglia di ammissione all'orale **`15/30`**) + Orale **`-4 / +4`** sommato al voto dello scritto (lode per `>= 30/30` con preparazione eccezionale in entrambe le prove).

> **Programma d'Esame (SOLO MONOFASE / NO TRIFASE)**: Il piano di studi copre esclusivamente circuiti **monofase** (`Trifase_Cap-*`, Sistemi Elettrici e Antincendio sono esclusi). All'esame il Prof. Azzerboni chiede esplicitamente se i sistemi trifase rientrano nel proprio piano di studi.

---

## Struttura del Repository

| Cartella / File | Contenuto e Finalità |
|---|---|
| [`01) Materiale/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/) | Corpus ufficiale sincronizzato via `portale_manifest.json`: 30 PDF monofase `teoria-01..30` in `Teoria/` (+ `Elettrotecnica.xlsx`), 3 PDF in `Appunti/` (`Sofia Gregorio`, `Docsity`, `Impianti`), `Riferimenti/` (`report ELETTROTECNICA.pdf`, `Argomenti.md`, [`RELAZIONI.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/RELAZIONI.md), [`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1)), `Tracce/` (tracce spoiler-free) e 44 appelli risolti 2021–2026 (`soluzione-YYYY-MM-DD.pdf`) in `Soluzioni/` |
| [`02) Esercizi svolti/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/) | Svolgimenti tracciati nei 10 moduli del syllabus (`01_Concetti_Base_Bipoli` .. `10_Transitori_Laplace_Linee`) e registro simulazioni/errori ricorrenti [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md) |
| [`03) Tools/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Tools/) | CLI Python per sync portale (`sync_portale.py`), ricerca PDF (`search_materiale.py`), ritagli 300 DPI (`render_page.py`), solver simbolico/numerico (`solve_circuit.py`), validatore link/Typst (`check_links.py`), check ambiente (`check_env.py`) e test (`test_tools.py`) |
| [`04) Dispense/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/) | Mappa Master [`00_Mappa_Master_Argomenti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/00_Mappa_Master_Argomenti.pdf#page=1) (Pareto 80/20 + checklist 10 moduli orali), formulario rapido [`Formulario_Monofase_Cheatsheet.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/Formulario_Monofase_Cheatsheet.pdf#page=1) e Golden Template [`01_Potenza_AC_Boucherot_e_Rifasamento.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/01_Potenza_AC_Boucherot_e_Rifasamento.pdf#page=1) (dispense Typst `4–5` pagine chiuse) |
| [`.agents/`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/) | Skill locali ([`tutor-elettrotecnica`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/SKILL.md), [`dispensa-typst`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/dispensa-typst/SKILL.md)) e hook `PostToolUse` ([`hooks.json`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/hooks.json)) |
| [`AGENTS.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/AGENTS.md) | Regole operative vincolanti, invarianti universali, percorsi canonici e comandi CLI |

---

## Metriche di Qualità Repo & Exam-Readiness

- **Repo Quality Metrics**:
  - `sync_portale.py --check` -> **`0`** PDF monofase mancanti o obsoleti (30 Teoria + 44 Tracce 2021–2026 + Errata).
  - Indice `.scratch/pdf_index.json` -> **`100%`** pulito via `pdftotext` (inclusa `Elettrotecnica - Sofia Gregorio.pdf` senza corruzione CMap).
  - `check_links.py` -> **`0`** link `file://`, citazioni pagina PDF, widget HTML/SVG o file Typst non conformi.
  - `unittest` (`test_tools.py`) -> **`100%`** pass su benchmark circuitali (`< 1e-6`), fixture link/hook e pre-commit.
- **Exam-Readiness Metrics** (tracciati in [`00_Mappa_Master_Argomenti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/00_Mappa_Master_Argomenti.pdf#page=3) e [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md)):
  - **Pareto 80/20 (44 appelli 2021–2026, 37 testuali + 7 scansionati)**: Potenza AC/Boucherot/Rifasamento (`75,7%`), Regime sinusoidale/Fasori (`73,0%`), DC & Teoremi (`51,4%`), Transitori RC/RL/RLC (`45,9%`), Mutui/Trasformatore (`29,7%`).
  - **Scritto**: media **`>= 22/27`** (ammissione `>= 15/30`, orale `-4/+4` sommato) su almeno **`5`** prove cronometrate 2024–2026 verificate con `solve_circuit.py`.
  - **Orale**: **`10/10`** moduli del syllabus ([`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2)) coperti e registro [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md) azzerato.

---

## Invarianti Universali

1. **`grounded`**: usare solo definizioni, convenzioni e formule di `01) Materiale/`, citando sempre file e pagina con `file://` (`%28`/`%29` codificati) e verificando [`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1).
2. **`crop-first`**: prima di leggere schemi, pallini mutui, versi controllati o grafici nei PDF, ritagliare con `render_page.py --crop x0,y0,x1,y1 --pad 0.05` (300 DPI) e ispezionare l'immagine. Nei widget `.html` usare solo MathML Core (`<math style="font-family: math;">`) e `<tspan>` SVG.
3. **`zero-skips`**: esplicitare convenzione (utilizzatore/generatore), trasformazioni fasoriali/Laplace, ogni passaggio algebrico e ogni unità di misura.
4. **`verify-math`**: verificare numericamente/simbolicamente ogni circuito (DC, AC, Thévenin/Norton, Millman, controllati, mutui, Boucherot/rifasamento monofase, transitori RC/RL/RLC) con `03) Tools/solve_circuit.py` prima di consegnare soluzioni o voti `/30`.

---

## Comandi Rapidi da Terminale

```bash
# 1. Verifica dipendenze Python, Typst, Poppler e indice PDF
python3 "03) Tools/check_env.py"

# 2. Controllo aggiornamenti sul portale docente (solo monofase, 2021-2026)
python3 "03) Tools/sync_portale.py" --check

# 3. Ricerca istantanea e inventario del corpus PDF
python3 "03) Tools/search_materiale.py" --inventory
python3 "03) Tools/search_materiale.py" "Boucherot"

# 4. Rendering griglia (150 DPI) e ritaglio isolato (300 DPI) di una pagina PDF
python3 "03) Tools/render_page.py" "01) Materiale/Riferimenti/report ELETTROTECNICA.pdf" 1 --grid

# 5. Verifica simbolica/numerica di circuiti (DC, AC, Thevenin/Norton, Millman, Rifasamento, Transitori)
python3 "03) Tools/solve_circuit.py" --help

# 6. Compilazione e validazione Mappa Master / Dispense Typst e di tutti i link del repository
typst compile "04) Dispense/00_Mappa_Master_Argomenti.typ"
python3 "03) Tools/check_links.py" --master "04) Dispense/00_Mappa_Master_Argomenti.typ"
python3 "03) Tools/check_links.py"

# 7. Suite automatica di test (solver < 1e-6, link/hook, indice PDF, pre-commit)
python3 -m unittest discover -s "03) Tools" -p "test_*.py" -v
```
