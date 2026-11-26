# Registro Simulazioni e Lacune Ricorrenti — `[1945] ELETTROTECNICA`

Tracker operativo per monitorare la preparazione allo scritto e all'orale di **Elettrotecnica** (UniME, Prof. Bruno Azzerboni — programma **solo monofase**, no Trifase).

> **Obiettivo Exam-Readiness**: media **`>= 24/30`** su almeno **`5` prove scritte cronometrate (2024–2026)** verificate deterministicamente con `03) Tools/solve_circuit.py`, copertura **`100%`** dei 10 moduli orali in [00_Mappa_Master_Argomenti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/00_Mappa_Master_Argomenti.pdf#page=1) e azzeramento degli errori ricorrenti.

---

## 1. Simulazioni Cronometrate (Target `>= 5` appelli 2024–2026, media `>= 24/30`)

| # | Data | Traccia (`01) Materiale/Tracce/`) | Tempo | Voto `/30` | Verifica `solve_circuit.py` | Esito | Note / Riferimento svolgimento |
|---:|---|---|---:|---:|---|---|---|
| 1 | `YYYY-MM-DD` | *[es. 2-Compito-23012025.pdf]* | `— min` | `—/30` | `pending` | `[ ]` | Inserire link allo svolgimento in `02) Esercizi svolti/<modulo>/` |
| 2 | `YYYY-MM-DD` | *[es. 2024_09_02_CompitoeSoluzione.pdf]* | `— min` | `—/30` | `pending` | `[ ]` | — |
| 3 | `YYYY-MM-DD` | *[es. Compito-06052025.pdf]* | `— min` | `—/30` | `pending` | `[ ]` | — |
| 4 | `YYYY-MM-DD` | *[es. Compito-09-Settembre-2025_soluzione.pdf]* | `— min` | `—/30` | `pending` | `[ ]` | — |
| 5 | `YYYY-MM-DD` | *[es. 7-Compito-09072026.pdf]* | `— min` | `—/30` | `pending` | `[ ]` | — |

**Riepilogo corrente**: `0 / 5` simulazioni completate · Media attuale: `N/D` (target `>= 24/30`).

---

## 2. Registro Errori Ricorrenti (Scritto & Orale)

Aggiornare dopo ogni correzione `/30` o sessione con [tutor-elettrotecnica](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/SKILL.md) (regola `teach`): registrare la trappola incontrata, la regola correttiva e la scheda di riferimento così la sessione successiva riparte dai punti deboli.

| Data | Traccia / Domanda | Modulo | Tipologia di errore / Trappola | Regola correttiva | Scheda / Fonte | Stato |
|---|---|---|---|---|---|---|
| *esempio* | *Template* | *08 Potenza AC* | *Segno di $Q_C$ nel rifasamento o ramo in serie a gen. corrente in Millman* | *In Millman trascurare l'impedenza in serie a un generatore ideale di corrente; per $C$ usare $Q_C < 0$* | [fonti-mappatura.md](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/references/fonti-mappatura.md) | `template` |

---

## 3. Checklist Trappole Frequenti d'Esame (Pre-Consegna)

- [ ] **Controllo errata ufficiali**: verificato [Elenco-Errori-Compiti_20231121.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Elenco-Errori-Compiti_20231121.pdf#page=1) prima di confrontare soluzioni storiche del portale.
- [ ] **Convenzioni e versi**: esplicitate convenzione utilizzatore/generatore, pallini di mutuo accoppiamento e versi di pilotaggio dei generatori controllati.
- [ ] **Millman**: ignorate impedenze/resistenze in serie a generatori ideali di corrente (non entrano né al numeratore né al denominatore).
- [ ] **Transitori**: verificate continuità di $v_C(0^+) = v_C(0^-)$ e $i_L(0^+) = i_L(0^-)$ e formula corretta di $\tau$ ($\tau = R_{\text{eq}} C$ oppure $\tau = L / R_{\text{eq}}$).
- [ ] **Potenza AC & Rifasamento**: verificate coerenza di $P$, $Q$, $S = \sqrt{P^2 + Q^2}$, segno della potenza reattiva capacitiva e bilancio di Boucherot.
- [ ] **Programma d'esame**: ricordarsi che il piano di studi copre **solo circuiti monofase (no Trifase)**.
