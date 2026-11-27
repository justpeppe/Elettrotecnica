# Agent Guidelines — [1945] ELETTROTECNICA

> **Scope**: Repo `[1945] ELETTROTECNICA` (UniME, Prof. B. Azzerboni). Nello studio ignora ticket/Mintlify di `flow.md` e usa le skill locali.
> **Programma (SOLO MONOFASE / NO TRIFASE)**: Esame solo **monofase** (niente Trifase; il prof. lo chiede all'esame). Escludi `Trifase_Cap-*`, Sistemi Elettrici e Antincendio.

## Invarianti Universali
- **`grounded`**: Usa **solo** definizioni, convenzioni, procedimenti e formule documentati in `01) Materiale/` (vietato attingere a fonti o metodi esterni alla materia). Cita file e pagina con `file://` verso `/Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...` (`%28`/`%29` codificati, `1 <= N <= N_max` da `.scratch/pdf_index.json`), verifica gli errata in [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1) e chiudi ogni spiegazione o risposta di ricerca con una sezione **`Grounded Truth & Fonti`** che elenca tutte le fonti primarie usate marcando esplicitamente `unverified` qualsiasi dato non misurato/assente.
- **`crop-first`**: Prima di leggere schemi, grafici o formule nei PDF, esegui `render_page.py --crop ... --pad 0.05` e ispeziona con `read_file`. Nei widget `.html` (`generative_ui`) usa solo W3C MathML `<math style="font-family: math;">` e `<tspan>` SVG (zero LaTeX grezzo, zero `<svg>` in Markdown, zero `.className =` su SVG).
- **`zero-skips`**: Esplicita ogni passaggio algebrico, convenzione (utilizzatore/generatore), fasori/Laplace e unità di misura; confronta altri appelli solo su richiesta.
- **`verify-math`**: Verifica numericamente/simbolicamente ogni circuito (DC, fasori AC, Thévenin/Norton, Millman, controllati, induttori accoppiati, Boucherot/rifasamento monofase, transitori RC/RL/RLC) con `03) Tools/solve_circuit.py` prima di consegnare soluzioni o voti `/30`.
- **`persist`**: Salva sempre nei file del repository ([`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/piano-di-studi.md), [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md)) ogni decisione operativa, piano di studi, avanzamento e prompt riutilizzabile, così nessuna decisione resti confinata alla singola chat.

## Percorsi
- `01) Materiale/` — Fonti (`Teoria/` `teoria-01..30`, `Appunti/`, `Riferimenti/` con `RELAZIONI.md` e `errata-compiti.pdf`, `Soluzioni/`).
- `02) Esercizi/` — Sessioni temporanee e widget `.html` (`02) Esercizi/YYYY-MM-DD/<nome>.html`, gitignored); archivio verificato in `02) Esercizi svolti/<modulo>/`.
- `03) Tools/` — Script CLI Python (sync, ricerca, render, solver, check link).
- `04) Dispense/` — `Mappa argomenti.typ`, `Formulario monofase.typ`, dispense con `@preview/non-boring-notes` e formulario con `@preview/cram-snap` via `_stile.typ` e `figures/`.

## Skill Locali
- Esercizi, voto `/30`, guida tracce e dubbi -> [tutor-elettrotecnica](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/SKILL.md)
- Dispense Typst `4–8` pagine -> [dispensa-typst](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/dispensa-typst/SKILL.md)

## Strumenti CLI (`03) Tools/`)
- `python3 "03) Tools/check_env.py"`
- `python3 "03) Tools/sync_portale.py" [--check | --dry-run | --since 2021 | --all-years]`
- `python3 "03) Tools/search_materiale.py" [--rebuild | --inventory | --read "<pdf>" <pag> | "<query>"]`
- `python3 "03) Tools/render_page.py" "<pdf>" <pag> [--grid | --crop x0,y0,x1,y1 --pad 0.05]`
- `python3 "03) Tools/solve_circuit.py" --help`
- `python3 "03) Tools/check_links.py" [--dispensa "<file.typ>" | --master "<file.typ>"]`
