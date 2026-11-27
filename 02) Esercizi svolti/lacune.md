# Registro Simulazioni e Lacune Ricorrenti — `[1945] ELETTROTECNICA`

Tracker operativo per monitorare la preparazione allo scritto e all'orale di **Elettrotecnica** (UniME, A.A. 2026/2027 — Prof. Bruno Azzerboni & Anna Giordano — programma **solo monofase**, no Trifase).

> **Regola Esame 2026/2027 & Obiettivo Exam-Readiness**: scritto **`0–27/30`** (ammissione orale **`>= 15/30`**) + orale **`-4/+4`** sommato allo scritto (lode `>= 30/30`). Obiettivo: media scritta **`>= 22/27`** (target finale `>= 24–26/30`) su almeno **`5` prove scritte cronometrate (2024–2026)** verificate con `03) Tools/solve_circuit.py`, copertura **`100%`** dei 10 moduli orali in [Mappa argomenti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/Mappa%20argomenti.pdf#page=1), calendario in [piano-di-studi.md](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/piano-di-studi.md) e azzeramento degli errori ricorrenti.

---

## 1. Simulazioni Cronometrate (Target `>= 5` appelli 2024–2026, media `>= 22/27`)

| # | Data | Traccia / Soluzione (`01) Materiale/Soluzioni/`) | Tempo | Voto Scritto `/27` | Verifica `solve_circuit.py` | Esito | Note / Riferimento svolgimento |
|---:|---|---|---:|---:|---|---|---|
| 1 | `YYYY-MM-DD` | *[es. soluzione-2025-01-23.pdf]* | `— min` | `—/27` | `pending` | `[ ]` | Inserire link allo svolgimento in `02) Esercizi svolti/<modulo>/` |
| 2 | `YYYY-MM-DD` | *[es. soluzione-2024-09-04.pdf]* | `— min` | `—/27` | `pending` | `[ ]` | — |
| 3 | `YYYY-MM-DD` | *[es. soluzione-2025-05-06.pdf]* | `— min` | `—/27` | `pending` | `[ ]` | — |
| 4 | `YYYY-MM-DD` | *[es. soluzione-2025-09-09.pdf]* | `— min` | `—/27` | `pending` | `[ ]` | — |
| 5 | `YYYY-MM-DD` | *[es. soluzione-2026-07-09.pdf]* | `— min` | `—/27` | `pending` | `[ ]` | — |

**Riepilogo corrente**: `0 / 5` simulazioni completate · Media attuale: `N/D` (target `>= 22/27`, ammissione `>= 15/30`).

---

## 2. Registro Errori Ricorrenti (Scritto & Orale)

Aggiornare dopo ogni correzione `/30` o sessione con [tutor-elettrotecnica](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/SKILL.md) (regola `teach`): registrare la trappola incontrata, la regola correttiva e la scheda di riferimento così la sessione successiva riparte dai punti deboli.

| Data | Traccia / Domanda | Modulo | Tipologia di errore / Trappola | Regola correttiva | Scheda / Fonte | Stato |
|---|---|---|---|---|---|---|
| *esempio* | *Template* | *08 Potenza AC* | *Segno di $Q_C$ nel rifasamento o ramo in serie a gen. corrente in Millman* | *In Millman trascurare l'impedenza in serie a un generatore ideale di corrente; per $C$ usare $Q_C < 0$* | [fonti-mappatura.md](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/tutor-elettrotecnica/references/fonti-mappatura.md) | `template` |

---

## 3. Checklist Trappole Frequenti d'Esame (Pre-Consegna)

- [ ] **Controllo errata ufficiali**: verificato [errata-compiti.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1) prima di confrontare soluzioni storiche del portale.
- [ ] **Convenzioni e versi**: esplicitate convenzione utilizzatore/generatore, pallini di mutuo accoppiamento e versi di pilotaggio dei generatori controllati.
- [ ] **Millman**: ignorate impedenze/resistenze in serie a generatori ideali di corrente (non entrano né al numeratore né al denominatore).
- [ ] **Transitori**: verificate continuità di $v_C(0^+) = v_C(0^-)$ e $i_L(0^+) = i_L(0^-)$ e formula corretta di $\tau$ ($\tau = R_{\text{eq}} C$ oppure $\tau = L / R_{\text{eq}}$).
- [ ] **Potenza AC & Rifasamento**: verificate coerenza di $P$, $Q$, $S = \sqrt{P^2 + Q^2}$, segno della potenza reattiva capacitiva e bilancio di Boucherot.
- [ ] **Programma d'esame**: ricordarsi che il piano di studi copre **solo circuiti monofase (no Trifase)**.
