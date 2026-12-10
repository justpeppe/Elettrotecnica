# Agent Guidelines — `[1945]` ELETTROTECNICA

> **Scope**: Repo `[1945] ELETTROTECNICA` (UniME, Prof. B. Azzerboni). Nello studio usa le skill locali, non i ticket di `flow.md`.
> **Programma (SOLO MONOFASE)**: Esame solo **monofase** (escludi sistemi trifase, Impianti e Antincendio).

## Invarianti Universali
- **`grounded`**: Usa **solo** definizioni, convenzioni, procedimenti e formule di `01) Materiale/` (verifica sempre `Riferimenti/errata-compiti.pdf`). Cita file e pagina con link `file://` assoluti e chiudi ogni spiegazione con **`Grounded Truth & Fonti`**, marcando `unverified` ogni dato assente.
- **`crop-first`**: Prima di leggere schemi, formule o pagine scansionate (`Sofia Gregorio`) esegui `render_page.py "<pdf>" <pag> [--grid | --crop ... --pad 0.05]` e ispeziona il PNG.
- **`zero-skips`**: Esplicita ogni passaggio algebrico, convenzione (utilizzatore/generatore), fasori/Laplace e unità di misura.
- **`verify-math`**: Verifica ogni circuito con `solve_circuit.py` (`checks.passed == true`) o SymPy/NumPy via `python3 -B -c` (fuori solver: `teoria-12, 25, 28..30`) prima di consegnare soluzioni o voti `/30`.
- **`persist`**: Salva decisioni, avanzamenti e prompt riutilizzabili in `metodo-di-studio.md`, `piano-di-studi.md`, `lacune.md`.
- **`human-italian`**: Nei file per lo studente usa italiano naturale. Lo studio segue la **scala a gradini `1..11`** di `piano-di-studi.md`; le schede si chiamano `Gradino NN - Titolo` (controllate da `check_links.py`).
- **`evidence`**: Ogni stima di tempi o scadenze mostra calcolo, fonte e prova (script e log in `docs/research/`); senza dati scrivi `unverified` e scegli il caso pessimista.

## Percorsi
- `01) Materiale/` — Fonti: `Teoria/` (`teoria-01..30`), `Appunti/Divisi/`, `Riferimenti/` (`RELAZIONI.md`, errata), `Soluzioni/`.
- `02) Tools/` — Script CLI Python: `python3 -B "02) Tools/<script>.py" --help`.
- `03) Dispense/` — Schede di gradino `4–6` pp e sorgenti `Typst/` (stile solo in `_stile.typ`, copertura in `coverage.json`).
- `06) Archivio/` — Dispense `01.1..01.4` e piani vecchi (`dispense-v1/`): si consultano, non si estendono.
- `04) Esercizi/` — Sessioni temporanee (gitignored); archivio verificato in `04) Esercizi svolti/`.
- `05) Prompt/` — Prompt pronti (indice in `README.md`); `docs/research/` — ricerche sul metodo.

## Skill Locali
Sorgente in `.agents/skills/`, collegata in `.claude/skills/`.
- Esercizi, voto `/30`, tracce e dubbi -> `tutor-elettrotecnica`
- Schede di gradino `4–6` pagine (su richiesta) -> `dispensa-typst`

## Verifica
- Ricerca fonti: `python3 -B "02) Tools/search_materiale.py" [--read "<pdf>" <pag> | "<query>"]`
- Stile delle schede: `python3 -B "02) Tools/check_stile.py" <file.typ>` (`PASS` obbligatorio prima della revisione a freddo)
- Test: `python3 -B -m unittest discover -s "02) Tools" -p "test_*.py" -v`

## Commit e versionamento
- Formato `type(scope): descrizione` (max 15 parole); scope: `dispense`, `tools`, `skills`, `prompt`, `piano`, `materiale`, `config`. Hook versionati in `hooks/git/` (dopo un clone: `git config core.hooksPath hooks/git`).
- Eccezione a `just-develop`: `AGENTS.md`, `CLAUDE.md`, `.agents/`, `.claude/`, `docs/`, `hooks/` e `.scratch/pdf_index.json` restano tracciati (parte del metodo; `check_links.py` legge l'indice).
