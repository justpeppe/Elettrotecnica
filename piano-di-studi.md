# Piano di Studi per Blocchi d'Esame — `[1945]` Elettrotecnica

> **Come lavoriamo:** vedi [`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md) (dispense complete con analogie e tutti i passaggi + podcast NotebookLM + quiz su `thea.study` + esercizi ufficiali) e [`ricerca-metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/ricerca-metodo-di-studio.md).
> **Registro errori:** vedi [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md).
> **Vincolo di programma:** **SOLO MONOFASE / NO TRIFASE** ([`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2)).
> **Strategia in due fasi (`3+3` settimane):** **Fase 1 (28 Nov – 20 Dic)** su Blocchi `01–04` (oltre l'`85%` dello scritto, obiettivo sicurezza `3/5`); **Fase 2 (21 Dic – 10 Gen)** su Blocco `05`, esercizi misti `60%/40%` e simulazioni `90 min` (obiettivo `4–5/5`). *Date ufficiali appelli 2027*: `unverified`.

---

## 1. Cruscotto dei 5 Blocchi d'Esame (`01..05`)

La taratura dei tempi dipende dalla **complessità del contenuto** (non dal solo numero di pagine): studi direttamente dalle **nostre dispense complete** (scritte da zero con analogie e ogni passaggio algebrico esplicito) + **podcast NotebookLM**.

| Blocco | Quando | Peso allo scritto (`44` prove) | Sottoblocchi | Pacchetto Fonti | Stato Blocco |
|---|---|---:|---|---|---|
| **Blocco 01 — Reti DC Complete** | **Sett. 1** *(28 Nov – 6 Dic)* | `50%` Es. 1 | `01.1`, `01.2`, `01.3`, `01.4` | `teoria-01..07` + [`Sofia 01`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-01-Reti-DC.pdf#page=1) + [`Docsity 01`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-01-Reti-DC.pdf#page=1) | `[ ]` Teoria · `[ ]` Guidati · `[ ]` Esame · `[ ]` Misto |
| **Blocco 02 — Transitori 1° Ordine (RC / RL)** | **Sett. 2** *(7 – 13 Dic)* | `45%` Es. 1 | `02.1` | `teoria-26..27 p.1` + [`Sofia 02`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-02-Transitori.pdf#page=1) + [`Docsity 02`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-02-Transitori.pdf#page=1) | `[ ]` Teoria · `[ ]` Guidati · `[ ]` Esame · `[ ]` Misto |
| **Blocco 03 — Regime Sinusoidale, Potenza e Rifasamento** | **Sett. 2–3** *(10 – 17 Dic)* | `57%` Es. 2 *(rifas.)* | `03.1`, `03.2`, `03.3` | `teoria-16..20, 22..24` + [`Sofia 03`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-03-AC-Potenza-Rifasamento.pdf#page=1) + [`Docsity 03`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-03-AC-Potenza-Rifasamento.pdf#page=1) | `[ ]` Teoria · `[ ]` Guidati · `[ ]` Esame · `[ ]` Misto |
| **Blocco 04 — Nuclei Magnetici e Mutui Accoppiamenti** | **Sett. 3** *(18 – 20 Dic)* | `68%` Es. 2 *(43% + 25%)* | `04.1`, `04.2` | `teoria-08, 12, 13, 15` + [`Sofia 04`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-04-Magnetismo-Mutui.pdf#page=1) + [`Docsity 04`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-04-Magnetismo-Mutui.pdf#page=1) | `[ ]` Teoria · `[ ]` Guidati · `[ ]` Esame · `[ ]` Misto |
| **Blocco 05 — Moduli Orale, Rari e Simulazioni** | **Sett. 4–6** *(21 Dic – 10 Gen)* | Orale + `2%` scr. | `05.1`, `05.2` | `teoria-09..11, 14, 21, 25, 27 p.2, 28..30` + [`Docsity 05`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-05-Orale-Rari.pdf#page=1) | `[ ]` Teoria · `[ ]` Guidati · `[ ]` Orale · `[ ]` Sim. 90m |

---

## 2. Schede Operative dei 5 Blocchi

### Blocco 01 — Reti in Corrente Continua (`50%` dell'Esercizio 1)
- **Obiettivo del Blocco:** saper impostare e risolvere qualsiasi rete DC (anche con generatori controllati) scegliendo il metodo più rapido.
- **Sottoblocchi e sicurezza iniziale:**
  - **`01.1` (sicurezza `1/5`):** Bipoli, Serie/Parallelo, Partitori di tensione e corrente, Trasformazione $Y \leftrightarrow \Delta$ — [`teoria-01`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=1) + [`Sofia 01`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-01-Reti-DC.pdf#page=1) (`pp. 1–25`) + [`Docsity 01`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-01-Reti-DC.pdf#page=1) (`pp. 1–16`).
  - **`01.2` (sicurezza `1/5`):** Generatori Indipendenti, Equivalenza Reale $E \leftrightarrow J$, Generatore Prevalente e Spostamento — [`teoria-02`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=1), [`teoria-03`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=1).
  - **`01.3` (sicurezza `2/5`):** Leggi di Kirchhoff, Regola del Taglio, Potenziali Nodali e Correnti agli Anelli — [`teoria-04`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=1).
  - **`01.4` (sicurezza `1/5`):** Sovrapposizione degli Effetti, Thévenin, Norton, Millman e Generatori Controllati — [`teoria-05`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=1), [`teoria-06`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=1), [`teoria-07`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=1).
- **Esercizi annessi per chiudere il Blocco 01:**
  - *Ingresso guidato (`01.1–01.3`):* esercizi svolti a lezione dal prof in `Sofia 01` (`p.10`, `p.16`, `p.24`, `p.25`, `p.36`, `p.39–40`).
  - *Chiusura d'esame (`01.4`):* Es. 1 ufficiali da [`2025-11-25`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-11-25.pdf#page=1), [`2025-01-23`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-23.pdf#page=1), [`2024-11-27`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-11-27.pdf#page=1), [`2024-09-20`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-20.pdf#page=1).
- **Come capisci se lo stai studiando bene (`3/5`):** davanti a una rete DC nuova imposti in `3 minuti` a libro chiuso partitori, $Y\leftrightarrow\Delta$, nodi o Thévenin/Norton (con generatore di prova se c'è un controllato) e sai spiegare a voce perché in Millman una resistenza in serie a un generatore ideale di corrente non conta.

### Blocco 02 — Transitori del 1° Ordine RC / RL (`45%` dell'Esercizio 1)
- **Obiettivo del Blocco:** risolvere qualsiasi transitorio RC o RL sfruttando Thévenin già imparato nel Blocco 01.
- **Sottoblocco `02.1`:** Equazioni differenziali lineari del 1° ordine e Transitori RC/RL — [`teoria-26`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-26-equazioni-differenziali.pdf#page=1), [`teoria-27`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-27-transitori.pdf#page=1) *(parte 1)* + [`Sofia 02`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-02-Transitori.pdf#page=1) + [`Docsity 02`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-02-Transitori.pdf#page=1).
- **Esercizi annessi:** esercizi in `Sofia 02` (`p.6`, `p.7`, `p.11`, `p.13–17` del sotto-PDF) + Es. 1 ufficiali [`2025-09-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-09-09.pdf#page=1), [`2025-01-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-09.pdf#page=1), [`2026-07-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2026-07-09.pdf#page=1).
- **Come capisci se lo stai studiando bene (`3/5`):** prima dei conti scrivi correttamente i tre tempi ($t=0^-$, $t=0^+$, $t\to\infty$) usando $v_C$ e $i_L$ continue e calcoli $\tau$ guardando la rete solo per $t>0$.

### Blocco 03 — Regime Sinusoidale, Potenza e Rifasamento (`57%` dell'Esercizio 2)
- **Obiettivo del Blocco:** passare dal dominio del tempo ai fasori efficaci, calcolare impedenze, potenze $P, Q, S$ e dimensionare il condensatore di rifasamento.
- **Sottoblocchi:**
  - **`03.1`:** Numeri complessi, Grandezze sinusoidali e Fasori a valore efficace — [`teoria-16`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-16-numeri-complessi.pdf#page=1), [`teoria-17`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-17-grandezze-sinusoidali-parte-1.pdf#page=1), [`teoria-18`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-18-grandezze-sinusoidali-parte-2.pdf#page=1).
  - **`03.2`:** Regime sinusoidale, Impedenze, Ammettenze ($\bar{Y} = G - jB$) e Stelle — [`teoria-19`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-19-circuito-regime-sinusoidale.pdf#page=1), [`teoria-20`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-20-parallelo-stelle-impedenze.pdf#page=1).
  - **`03.3`:** Energia, Potenza Monofase, Massimo Trasferimento, Boucherot e Rifasamento — [`teoria-22`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=1), [`teoria-23`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=1), [`teoria-24`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=1).
- **Esercizi annessi:** [`Sofia 03`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-03-AC-Potenza-Rifasamento.pdf#page=1) + Es. 2 ufficiali [`2026-07-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2026-07-09.pdf#page=1), [`2025-07-02`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-07-02.pdf#page=1), [`2025-05-06`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-05-06.pdf#page=1).
- **Come capisci se lo stai studiando bene (`3/5`):** non sbagli mai il passaggio $\cos\to\sin$ ($+\pi/2$), usi valori efficaci ($V_M/\sqrt{2}$) e dimensioni $C$ per rifasamento totale e parziale.

### Blocco 04 — Nuclei Magnetici e Mutui Accoppiamenti (`68%` dell'Esercizio 2)
- **Obiettivo del Blocco:** risolvere il circuito magnetico equivalente (con traferro $\mathcal{R}_\delta$) e scrivere le equazioni ai morsetti di 2 o 3 avvolgimenti mutui con i segni corretti.
- **Sottoblocchi:**
  - **`04.1`:** Circuiti magnetici, Auto/Mutua Induzione e Reciprocità — [`teoria-08`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-08-teorema-di-reciprocita.pdf#page=1), [`teoria-12`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-12-circuito-magnetico-auto-mutua-induzione.pdf#page=1).
  - **`04.2`:** Accoppiamenti Mutui, Trasformatore Ideale e Correnti Vorticose — [`teoria-13`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-13-accoppiamenti-mutui.pdf#page=1), [`teoria-15`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-15-correnti-vorticose.pdf#page=1).
- **Esercizi annessi:** [`Sofia 04`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-04-Magnetismo-Mutui.pdf#page=1) + Es. 2 ufficiali [`2024-09-04`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-04.pdf#page=1), [`2024-06-19`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-06-19.pdf#page=1), [`2024-02-01`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-02-01.pdf#page=1), [`2023-11-30`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2023-11-30.pdf#page=1).
- **Come capisci se lo stai studiando bene (`3/5`):** sai ricavare il segno di $M$ dai simboli ($\bullet, \triangle, \square, *$) senza esitazioni e non dimentichi la riluttanza del traferro.

### Blocco 05 — Moduli Orale, Casi Rari e Simulazioni (Fase 2: 21 Dic – 10 Gen)
- **Sottoblocchi:**
  - **`05.1`:** Campi, Gauss, Condensatori, Ampère, 4 eq. di Maxwell nel vuoto (`teoria-09..11, 14`) + Risonanza e Filtri (`teoria-21`, `2%` allo scritto in [`2025-02-06`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-02-06.pdf#page=1)).
  - **`05.2`:** Transitori 2° ordine RLC e Laplace (`teoria-27` p. 2) + Regime Periodico Non Sinusoidale e Linee/Cavo Coassiale (`teoria-25, 28..30`).
- **Attività parallele di Fase 2:** sessioni miste **`60%` nuovo / `40%` Blocchi `01–04`**, poi almeno `3` simulazioni intere cronometrate da `90 min` ([`2025-02-06`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-02-06.pdf#page=1), [`2024-09-04`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-04.pdf#page=1), [`2025-09-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-09-09.pdf#page=1), [`2026-07-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2026-07-09.pdf#page=1)) e alleggerimento finale negli ultimi 2 giorni (`9–10 Gen`).

---

## 3. Agenda Lineare per Settimane (`Lunedì → Domenica`, `80%` Esercizi nel Weekend)

> **Regola fissa di ogni settimana (niente avanti-e-indietro):**
> - **Lunedì – Venerdì:** digerisci la teoria leggera (podcast al mattino + dispensa e quiz su `thea.study` la sera), così arrivi al sabato già pronto.
> - **Sabato & Domenica (`4 × 2h 30 = 10 ore`):** **solo esercizi a massa su carta** (prima quelli guidati del prof in dispensa, poi tracce ufficiali da `01) Materiale/Soluzioni/`). *Se passi lo scritto (`>= 15/30` su `27`), l'orale viene di conseguenza.*

### Avvio Rapido — Domani (Domenica 29 Novembre, tarato su livello `1/5`)
| Fascia | Sottoblocco | Ripartizione Reale (`150 min`) | Traguardo |
|---|---|---|---|
| `09:30–12:00` | **`01.1`** *(Bipoli, Partitori, $Y\leftrightarrow\Delta$)* | `20 min` podcast `01.1` + `50 min` Dispensa `01.1` + `10 min` pausa + `70 min` **`2` esercizi guidati** fatti bene su carta | Imposti partitori e $Y\leftrightarrow\Delta$ senza salti |
| `15:30–18:00` | **`01.2`** *(Generatori e Spostamento)* | `20 min` podcast `01.2` + `55 min` Dispensa `01.2` + `10 min` pausa + `65 min` **`2` esercizi guidati** su $E \leftrightarrow J$ e spostamento | Converti $E \leftrightarrow J$ e riconosci il prevalente |

### Settimana 1 (`Lun 30 Nov – Dom 6 Dic`) — **Blocco 01: Reti DC Complete (`50%` Es. 1)**
- **Lun 30 Nov – Ven 4 Dic (`Lun–Ven`):**
  - *Lunedì:* podcast `01.3` (mattina) + lettura rapida Dispensa `01.3` e caricamento PDF/quiz su `thea.study` (sera).
  - *Martedì–Giovedì:* `2°` podcast `01.3` + lettura Dispensa `01.4` + **`15–20 min` di sola impostazione guidata + primo passaggio** (con `05) Prompt/04-prompt-esercizi-guidati.md` parte A) per tenere la mano allenata senza sovraccaricarti.
  - *Venerdì:* spazio di recupero libero (o podcast `01.4`).
- **Sab 5 – Dom 6 Dic (`Sab–Dom`, `10 ore` di esercizi a massa):**
  - *Sabato mattina (`09:30–12:00`):* esercizi guidati su `01.4` (Thévenin/Norton con generatore controllato).
  - *Sabato pomeriggio (`15:30–18:00`):* **Es. 1 d'esame** da [`2025-11-25`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-11-25.pdf#page=1) e [`2025-01-23`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-23.pdf#page=1).
  - *Domenica mattina (`09:30–12:00`):* **Es. 1 d'esame** da [`2024-11-27`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-11-27.pdf#page=1) e [`2024-09-20`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-20.pdf#page=1) + verifica numeri con `solve_circuit.py`.
  - *Domenica pomeriggio (`15:30–18:00`):* correzione errori in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md) + preparazione rapida podcast `02.1`. **Blocco 01 chiuso (`3/5`).**

### Settimana 2 (`Lun 7 – Dom 13 Dic`) — **Blocco 02 (`Transitori RC/RL`, `45%` Es. 1) + Avvio Blocco 03 (`Fasori & AC`)**
- **Lun–Ven:** podcast + dispense + quiz `thea.study` su `02.1` (Transitori RC/RL) e `03.1` (Fasori efficaci).
- **Sab–Dom (`10 ore` di esercizi a massa):** `6` ore su **Es. 1 Transitori** ([`2025-09-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-09-09.pdf#page=1), [`2025-01-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-09.pdf#page=1), [`2026-07-09`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2026-07-09.pdf#page=1)) + `2.5` ore su **Fasori/AC (`03.1–03.2`)** + `1.5` ore su **1 Es. 1 DC** di richiamo.

### Settimana 3 (`Lun 14 – Dom 20 Dic`) — **Chiusura Blocco 03 (`Potenza & Rifasamento`) + Blocco 04 (`Nuclei & Mutui`)**
- **Lun–Ven:** podcast + dispense + quiz `thea.study` su `03.3` (Boucherot & Rifasamento) e `04.1–04.2` (Nuclei con traferro & Mutui).
- **Sab–Dom (`10 ore` di esercizi a massa):** **Es. 2 completi d'esame** (Nuclei/Mutui + Rifasamento) da [`2024-09-04`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-04.pdf#page=1), [`2024-06-19`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-06-19.pdf#page=1), [`2025-07-02`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-07-02.pdf#page=1) + `1` richiamo Transitori.
- **Risultato al 20 Dicembre:** hai già coperto e fatto esercizi su **tutto ciò che fa l'`85%+` dello scritto (`Blocchi 01–04`)**.

### Settimane 4–5 (`Lun 21 Dic – Dom 3 Gen`) — **Blocco 05 (`Orale e Rari`) + Esercizi Misti d'Esame**
- **Lun–Ven:** dispense/podcast leggeri su `05.1` (Maxwell, Risonanza) e `05.2` (RLC/Laplace, Fourier, Linee).
- **Sab–Dom:** esercizi misti completi (`Es. 1 + Es. 2`) dalle prove 2021–2026, chiudendo le lacune residue in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md).

### Settimana 6 (`Lun 4 – Dom 10 Gen`) — **Simulazioni Cronometrate (`90 min`) + Rifinitura Orale**
- Almeno **`3` prove scritte complete cronometrate (`90 min`)**, verifica su `solve_circuit.py`, ripasso orale sui 4 punti critici e **alleggerimento finale** il `9–10 Gennaio`.

---

## 4. Convenzioni Fondamentali del Corso (4 Punti Critici)

1. **Fasori a valore efficace (non picco):** si usano sempre **valori efficaci** ($V = V_M / \sqrt{2}$).
2. **Seno vs Coseno e segno di $\varphi$:** riferimento sul **seno** ($\cos(\omega t + \alpha) = \sin(\omega t + \alpha + \pi/2)$) e $\varphi = \varphi_V - \varphi_I$ ($\varphi > 0$ induttivo).
3. **Convenzione utilizzatore e ammettenza $\bar{Y}$:** $v_L = +L\,di/dt$; in [`teoria-19`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-19-circuito-regime-sinusoidale.pdf#page=6) verifica sempre il segno di $\bar{Y} = G - jB$.
4. **Maxwell:** servono le **4 equazioni integrali nel vuoto** ([`teoria-14`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-14-equazioni-di-maxwell.pdf#page=2)) + correnti vorticose ([`teoria-15`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-15-correnti-vorticose.pdf#page=1)).
