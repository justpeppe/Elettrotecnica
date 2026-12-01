# Agent Guidelines — `[1945]` ELETTROTECNICA

> **Scope**: Repo `[1945] ELETTROTECNICA` (UniME, Prof. B. Azzerboni). Nello studio usa le skill locali, non i ticket di `flow.md`.
> **Programma (SOLO MONOFASE)**: Esame solo **monofase** (escludi sistemi trifase, Impianti e Antincendio).

## Invarianti Universali
- **`grounded`**: Usa **solo** definizioni, convenzioni, procedimenti e formule documentati in `01) Materiale/` (verifica sempre [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1)). Cita file e pagina con `file://` verso `/Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...` e chiudi ogni spiegazione o ricerca con **`Grounded Truth & Fonti`** marcando `unverified` qualsiasi dato assente.
- **`crop-first`**: Prima di leggere schemi, grafici, formule o pagine scansionate (`Sofia Gregorio`), esegui `python3 -B "02) Tools/render_page.py" "<pdf>" <pag> [--grid | --crop ... --pad 0.05]` e ispeziona con `read_file`.
- **`zero-skips`**: Esplicita ogni passaggio algebrico, convenzione (utilizzatore/generatore), fasori/Laplace e unità di misura.
- **`verify-math`**: Verifica numericamente/simbolicamente ogni circuito con `02) Tools/solve_circuit.py` (`checks.passed == true`) o con `python3 -B -c` SymPy/NumPy sugli argomenti fuori solver (`teoria-12, 25, 28..30`) prima di consegnare soluzioni o voti `/30`.
- **`persist`**: Salva sempre nei file del repository (`metodo-di-studio.md`, `piano-di-studi.md`, `lacune.md`) ogni decisione operativa, avanzamento e prompt riutilizzabile.
- **`human-italian`**: Nei file destinati allo studente usa italiano naturale accessibile e la numerazione **`Blocco 01..05` / `01.1..05.2`** (controllo automatico affidato a `02) Tools/check_links.py`).

## Percorsi e Unica Fonte di Verità
- `01) Materiale/` — Fonti (`Teoria/` `teoria-01..30`, `Appunti/Divisi/`, `Riferimenti/` con `RELAZIONI.md` e `errata-compiti.pdf`, `Soluzioni/`).
- `04) Esercizi/` — Sessioni temporanee e widget `.html` (`04) Esercizi/YYYY-MM-DD/<nome>.html`, gitignored); archivio verificato in `04) Esercizi svolti/`.
- `02) Tools/` — Script CLI Python (eseguire con `python3 -B` per evitare `__pycache__/`).
- `03) Dispense/` — PDF per tablet, `packs/` (`<01.1> - <Titolo>.md`), e sorgenti in `Typst/` (unica fonte di verità grafica in [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/_stile.typ); copertura in [`coverage.json`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/coverage.json)).
- `05) Prompt/` — Modelli di prompt pronti (indice in `README.md`).

## Skill Locali
Sorgente in `.agents/skills/` (Antigravity), collegata in `.claude/skills/` (Claude Code).
- Esercizi, voto `/30`, guida tracce e dubbi -> [tutor-elettrotecnica](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/SKILL.md)
- Dispense Typst `2–28` pagine (`user-invoked` / su richiesta) -> [dispensa-typst](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/dispensa-typst/SKILL.md)

## Strumenti CLI (`02) Tools/`)
- Opzioni di ogni script: `python3 -B "02) Tools/<script>.py" --help` (`check_env`, `search_materiale`, `render_page`, `solve_circuit`, `check_links`, `check_layout`).
- Ricerca fonti: `python3 -B "02) Tools/search_materiale.py" [--read "<pdf>" <pag> | "<query>"]`.
- Test: `python3 -B -m unittest discover -s "02) Tools" -p "test_*.py" -v`.

## Commit e versionamento
- Formato `type(scope): descrizione` (max 15 parole); scope: `dispense`, `tools`, `skills`, `prompt`, `piano`, `materiale`, `config`. Lo verifica `.git/hooks/commit-msg`.
- Eccezione a `just-develop`: `AGENTS.md`, `CLAUDE.md`, `.agents/`, `.claude/` e `.scratch/pdf_index.json` restano tracciati, perché skill e indice fanno parte del metodo di studio e `check_links.py` legge l'indice.
