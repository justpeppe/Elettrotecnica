# Agent Guidelines — `[1945]` ELETTROTECNICA

> **Scope**: Repo `[1945] ELETTROTECNICA` (UniME, Prof. B. Azzerboni). Nello studio ignora ticket/Mintlify di `flow.md` e usa le skill locali.
> **Programma (SOLO MONOFASE)**: Esame solo **monofase** (escludi sistemi trifase, Impianti e Antincendio).

## Invarianti Universali
- **`grounded`**: Usa **solo** definizioni, convenzioni, procedimenti e formule documentati in `01) Materiale/` (verifica sempre [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1)). Cita file e pagina con `file://` verso `/Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...` e chiudi ogni spiegazione o ricerca con **`Grounded Truth & Fonti`** marcando `unverified` qualsiasi dato assente.
- **`crop-first`**: Prima di leggere schemi, grafici, formule o pagine scansionate (`Sofia Gregorio`), esegui `python3 -B "02) Tools/render_page.py" "<pdf>" <pag> [--grid | --crop ... --pad 0.05]` e ispeziona con `read_file`.
- **`zero-skips`**: Esplicita ogni passaggio algebrico, convenzione (utilizzatore/generatore), fasori/Laplace e unità di misura.
- **`verify-math`**: Verifica numericamente/simbolicamente ogni circuito con `02) Tools/solve_circuit.py` (`checks.passed == true`) o con `python3 -B -c` SymPy/NumPy sugli argomenti fuori solver (`teoria-12, 25, 28..30`) prima di consegnare soluzioni o voti `/30`.
- **`persist`**: Salva sempre nei file del repository ([`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md), [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md), [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md)) ogni decisione operativa, avanzamento e prompt riutilizzabile.
- **`human-italian`**: Nei file destinati allo studente usa italiano naturale accessibile e la numerazione **`Blocco 01..05` / `01.1..05.2`** (controllo automatico affidato a `02) Tools/check_links.py`).

## Percorsi e Unica Fonte di Verità
- `01) Materiale/` — Fonti (`Teoria/` `teoria-01..30`, `Appunti/Divisi/`, `Riferimenti/` con `RELAZIONI.md` e `errata-compiti.pdf`, `Soluzioni/`).
- `04) Esercizi/` — Sessioni temporanee e widget `.html` (`04) Esercizi/YYYY-MM-DD/<nome>.html`, gitignored); archivio verificato in `04) Esercizi svolti/`.
- `02) Tools/` — Script CLI Python (eseguire con `python3 -B` per evitare `__pycache__/`).
- `03) Dispense/` — PDF per tablet, `packs/` (`<01.1> - <Titolo>.md`), e sorgenti in `Typst/` (unica fonte di verità grafica in [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/_stile.typ); copertura in [`coverage.json`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/coverage.json)).
- `05) Prompt/` — Modelli di prompt pronti (audio NotebookLM, dispense, dubbi/orale, esercizi guidati, PDF esercizi, analisi errori, ricalibrazione).

## Skill Locali
- Esercizi, voto `/30`, guida tracce e dubbi -> [tutor-elettrotecnica](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/SKILL.md)
- Dispense Typst `2–14` pagine (`user-invoked` / su richiesta) -> [dispensa-typst](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/dispensa-typst/SKILL.md)

## Strumenti CLI (`02) Tools/`)
- `python3 -B "02) Tools/check_env.py"`
- `python3 -B "02) Tools/search_materiale.py" [--rebuild | --inventory | --read "<pdf>" <pag> | "<query>"]`
- `python3 -B "02) Tools/render_page.py" "<pdf>" [<pag> | --all-pages] [--grid | --crop x0,y0,x1,y1 --pad 0.05]`
- `python3 -B "02) Tools/solve_circuit.py" [--help | --schema]`
- `python3 -B "02) Tools/check_links.py" [--dispensa "<file.typ>" | <file1> ...]`
- `python3 -B "02) Tools/check_layout.py" "<file.pdf>" [--profile handout | formulario]`
- `python3 -B -m unittest discover -s "02) Tools" -p "test_*.py" -v`
