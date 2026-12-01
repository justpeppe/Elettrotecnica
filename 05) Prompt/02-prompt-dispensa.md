# Prompt 02 — Generazione Dispensa Completa + Pack NotebookLM

> **Quando usarlo:** prima di studiare un nuovo sottoblocco (`01.1..05.2`). Attiva la skill `dispensa-typst`, lo stile in `_stile.typ` e tutti i controlli automatici, generando anche la Scheda Operativa con fonti, prompt audio e prompt quiz per **NotebookLM**.

```text
Genera la Dispensa [01.1 — Titolo Sottoblocco] e la relativa Scheda Operativa (pack NotebookLM con fonti da caricare, prompt audio e prompt quiz) seguendo la skill dispensa-typst:
- fonti: teoria-XX assegnati + Sofia-Gregorio-Blocco-0X + Docsity-Blocco-0X + errata-compiti.pdf + RELAZIONI.md;
- spiegazioni da zero per chi parte da 1/5 (intuizione + analogia quotidiana -> definizione e segni -> formula -> tutti i passaggi algebrici espliciti);
- includi gli esercizi svolti a lezione da Sofia Gregorio e teoria-XX verificati con solve_circuit.py;
- compila in 03) Dispense/, valida con check_links.py --dispensa, check_layout.py --profile handout e ispeziona le pagine PNG.
```
