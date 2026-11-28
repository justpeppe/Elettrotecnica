# Prompt 02 — Generazione Dispensa Completa + Pack NotebookLM

> **Quando usarlo:** prima di studiare un nuovo sottoblocco (`01.1..05.2`). Attiva automaticamente la skill `dispensa-typst`, lo stile in `_stile.typ` e tutti i controlli automatici. Per **TheaStudy (`thea.study`)** basta poi caricare direttamente il PDF compilato della dispensa.

```text
Genera la Dispensa [01.1 — Titolo Sottoblocco] e il relativo pack NotebookLM (fonti da caricare + prompt audio) seguendo la skill dispensa-typst:
- fonti: teoria-XX assegnati + Sofia-Gregorio-Blocco-0X + Docsity-Blocco-0X + errata-compiti.pdf + RELAZIONI.md;
- spiegazioni da zero per chi parte da 1/5 (intuizione + analogia quotidiana -> definizione e segni -> formula -> tutti i passaggi algebrici espliciti);
- includi gli esercizi svolti a lezione da Sofia Gregorio e teoria-XX verificati con solve_circuit.py;
- compila in 03) Dispense/, valida con check_links.py --dispensa, check_layout.py --profile handout e ispeziona le pagine PNG.
```
