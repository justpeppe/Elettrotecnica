# Prompt 05 — Genera PDF o Guida Interattiva di Esercizi Svolti

> **Quando usarlo:** quando vuoi una raccolta PDF pulita (nello stile di `_stile.typ`) oppure una pagina interattiva HTML (`04) Esercizi/`) con esercizi svolti del prof spiegati passo-passo per un sottoblocco o un blocco intero.

## A. Scheda PDF di Esercizi Svolti (Typst)
```text
Crea un PDF di esercizi svolti per il [Blocco 01 / Sottoblocco 01.1] usando lo stile _stile.typ:
- seleziona [3–5] esercizi reali da Sofia Gregorio e dalle prove in 01) Materiale/Soluzioni/ (controllando errata-compiti.pdf);
- per ogni esercizio: ritaglia lo schema a 300 DPI con render_page.py, mostra la traccia pulita, poi svolgi tutti i passaggi algebrici senza salti e verifica tutti i risultati con solve_circuit.py;
- compila in 03) Dispense/Esercizi - [Blocco].pdf e valida con check_links.py e check_layout.py.
```

## B. Pagina Interattiva Passo-Passo (HTML)
```text
Crea una scheda interattiva HTML in 04) Esercizi/YYYY-MM-DD/ sull'esercizio [Es. 1 / Es. 2] di [soluzione-YYYY-MM-DD.pdf]:
- dividi la risoluzione in 4-5 passi sbloccabili uno alla volta (così provo prima su carta e poi sblocco il controllo);
- verifica tutti i valori numerici con solve_circuit.py e valida l'HTML con check_links.py.
```
