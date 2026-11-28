# Agent Guidelines — [1945] ELETTROTECNICA

> **Scope**: Repo `[1945] ELETTROTECNICA` (UniME, Prof. B. Azzerboni). Nello studio ignora ticket/Mintlify di `flow.md` e usa le skill locali.
> **Programma (SOLO MONOFASE / NO TRIFASE)**: Esame solo **monofase** (niente Trifase; il prof. lo chiede all'esame). Escludi `Trifase_Cap-*`, Sistemi Elettrici e Antincendio.

## Invarianti Universali
- **`grounded`**: Usa **solo** definizioni, convenzioni, procedimenti e formule documentati in `01) Materiale/` (vietato attingere a fonti o metodi esterni alla materia). Cita file e pagina con `file://` verso `/Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...` (`%28`/`%29` codificati, `1 <= N <= N_max` da `.scratch/pdf_index.json`), verifica gli errata in [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1) e chiudi ogni spiegazione o risposta di ricerca con una sezione **`Grounded Truth & Fonti`** che elenca tutte le fonti primarie usate marcando esplicitamente `unverified` qualsiasi dato non misurato/assente.
- **`crop-first`**: Prima di leggere schemi, grafici o formule nei PDF, esegui `python3 -B "02) Tools/render_page.py" "<pdf>" <pag> --crop ... --pad 0.05` e ispeziona con `read_file`.
- **`zero-skips`**: Esplicita ogni passaggio algebrico, convenzione (utilizzatore/generatore), fasori/Laplace e unità di misura; confronta altri appelli solo su richiesta.
- **`verify-math`**: Verifica numericamente/simbolicamente ogni circuito con `02) Tools/solve_circuit.py` (`checks.passed == true`) o con `python3 -B -c` SymPy/NumPy sugli argomenti fuori solver (magnetismo, Fourier, Laplace generico, linee `teoria-28..30`) prima di consegnare soluzioni o voti `/30`.
- **`persist`**: Salva sempre nei file del repository ([`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md), [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md), [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md)) ogni decisione operativa, avanzamento e prompt riutilizzabile, così nessuna decisione resti confinata alla singola chat.
- **`human-italian`**: Nei file destinati allo studente (`README.md`, `metodo-di-studio.md`, `piano-di-studi.md`, `lacune.md`, `03) Dispense/Typst/*.typ`, `03) Dispense/packs/*.md`) usa solo italiano naturale accessibile e una sola numerazione `01..15` (niente sigle interne `U01`, `M1..M4`, `W00` o gergo accademico inglese; le parole-chiave dell'agente restano esclusivamente in `AGENTS.md` e `.agents/`).

## Percorsi
- `01) Materiale/` — Fonti (`Teoria/` `teoria-01..30`, `Appunti/`, `Riferimenti/` con `RELAZIONI.md` e `errata-compiti.pdf`, `Soluzioni/`).
- `04) Esercizi/` — Sessioni temporanee e widget `.html` (`04) Esercizi/YYYY-MM-DD/<nome>.html`, gitignored); archivio verificato in `04) Esercizi svolti/<modulo>/`.
- `02) Tools/` — Script CLI Python (eseguire con `python3 -B` per evitare `__pycache__/`).
- `03) Dispense/` — PDF per tablet, `packs/` (`<unita>.md` per NotebookLM/quiz) e sorgenti/mappa in `Typst/` (`_stile.typ` 12pt Blu Reale `#0038a8`, [`coverage.json`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/coverage.json), formulario via `@preview/cram-snap`).

## Skill Locali
- Esercizi, voto `/30`, guida tracce e dubbi -> [tutor-elettrotecnica](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/SKILL.md)
- Dispense Typst `2–14` pagine (`user-invoked` / su richiesta) -> [dispensa-typst](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/dispensa-typst/SKILL.md)

## Strumenti CLI (`02) Tools/`)
- `python3 -B "02) Tools/check_env.py"`
- `python3 -B "02) Tools/sync_portale.py" [--check | --dry-run | --since 2021 | --all-years]`
- `python3 -B "02) Tools/search_materiale.py" [--rebuild | --inventory | --read "<pdf>" <pag> | "<query>"]`
- `python3 -B "02) Tools/render_page.py" "<pdf>" <pag> [--grid | --crop x0,y0,x1,y1 --pad 0.05]`
- `python3 -B "02) Tools/solve_circuit.py" [--help | --schema]`
- `python3 -B "02) Tools/check_links.py" [--dispensa "<file.typ>" | --master "<file.typ>"]`
- `python3 -B "02) Tools/check_layout.py" "<file.pdf>" [--profile handout | formulario]`
- `python3 -B -m unittest discover -s "02) Tools" -p "test_*.py" -v`
