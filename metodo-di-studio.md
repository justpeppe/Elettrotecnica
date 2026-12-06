# Metodo di Studio — `[1945]` Elettrotecnica

> Questo file definisce **come lavoriamo**. Il calendario dei 30 PDF ufficiali divisi in 5 Blocchi (`12` sottoblocchi `01.1..05.2`) è in [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md); gli errori da non ripetere sono in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md).
> **Vincolo di programma:** **SOLO MONOFASE / NO TRIFASE** ([`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2)). Tutte le dispense e gli esercizi usano solo fonti in `01) Materiale/`.

---

## 1. Principi Pratici (Per Studiare Bene Senza Sovraccaricarsi)

1. **Un sottoblocco gestibile per volta:** ogni sottoblocco (`01.1..05.2`, `1 dispensa = 1 podcast`) isola un nucleo di concetti affrontabile in `20–30 min` serali, evitando di mettere insieme due meccanismi difficili nello stesso file.
2. **Cosa affidare all'audio e cosa al testo:** l'audio sparisce subito dopo essere stato ascoltato, quindi il podcast del mattino serve solo come **introduzione audio** (intuizione, analogie, definizioni, ipotesi dei teoremi, domande orali). I conti lunghi e gli schemi si studiano visivamente sulla dispensa e soprattutto facendo **tanti esercizi su carta nel weekend** (*se passi lo scritto, l'orale viene di conseguenza*).
3. **Dispense complete, zero tagli riduttivi:** ogni dispensa compilata con [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/_stile.typ) include:
   - **più analogie quotidiane** ogni volta che c'è un concetto nuovo o controintuitivo;
   - **immagini reali a 300 DPI** da `01) Materiale/Teoria/`, [`Sofia Gregorio`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=1) e `Docsity`;
   - **copertura verificata** dei PDF assegnati (tramite `03) Dispense/Typst/coverage.json`);
   - **tutti gli esempi ed esercizi di lezione svolti passo-passo** con ogni passaggio algebrico e i numeri controllati in Python.

---

## 2. Il Ciclo in 4 Passi per Ogni Blocco d'Esame

> Basato sulle evidenze raccolte in [`ricerca-metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/ricerca-metodo-di-studio.md).

1. **Podcast NotebookLM (introduzione audio al mattino):** si genera seguendo [`01-prompt-audio-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/01-prompt-audio-notebooklm.md) (pack salvato in `03) Dispense/packs/<01.1> - <Titolo>.md`) caricando i PDF `teoria-XX` + la dispensa del sottoblocco + gli appunti divisi per blocco (`01) Materiale/Appunti/Divisi/`).
2. **Dispensa e ingresso guidato (sera / prima parte del weekend):** lettura della dispensa sul tablet, poi **1 solo esempio svolto** analizzato passo-passo e **1–2 esercizi a completamento** (*sfumatura progressiva*), passando subito agli esercizi autonomi per evitare l'illusione di competenza.
3. **Richiamo a memoria e quiz (`15–20 min`, Lun–Gio sera / pause da `10 min`):** lunedì sera (o in pausa) quiz a risposta multipla su **NotebookLM** (`Studio → Quizzes`, spuntando la sola dispensa) seguendo [`08-prompt-quiz-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/08-prompt-quiz-notebooklm.md); martedì/mercoledì sera almeno `1` impostazione scritta su carta a libro chiuso (senza opzioni davanti).
4. **Esercizi progressivi e misti (`60% / 40%`, weekend):**
   - prima gli **esercizi ufficiali del prof** sul blocco corrente (da `teoria-XX`, `Sofia Gregorio` e `01) Materiale/Soluzioni/`);
   - dalla **Settimana 2** in poi, ogni sessione di esercizi mescola **`60%` blocco corrente + `40%` blocchi precedenti**, per allenare la scelta del metodo davanti a un circuito nuovo.

---

## 3. Routine Settimanale Anti-Burnout

> **Aggiornamento `3 Dic 2026` (prevale sulle righe sotto):** una dispensa a puntate nelle settimane di lavoro, una dispensa al giorno in `4 h` (`2 + 2`) nei weekend e nei giorni liberi. Calendario in [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md) §3.

- **Lunedì–Venerdì (`07:00–21:00` lavoro):**
  - **Lunedì mattina (`30 min`):** 1° ascolto del podcast NotebookLM dell'argomento della settimana.
  - **Lunedì sera (`20–30 min`):** lettura rapida della dispensa + quiz a risposta multipla su **NotebookLM** (`Studio → Quizzes → Customize`, spuntando la sola dispensa, `More`, `Medium`).
  - **Martedì mattina (`30 min`):** 2° ascolto del podcast NotebookLM.
  - **Mercoledì / Giovedì (`15–20 min`):** richiamo a memoria su foglio bianco (3 definizioni o 1 impostazione a freddo) oppure secondo giro di quiz su **NotebookLM** (`Hard`).
  - **Venerdì sera:** spazio di recupero libero per imprevisti lavorativi.
- **Sabato & Domenica (sessioni mirate da `2 h 30` ciascuna):**
  - **Mattina (`09:30–12:00`):** studio guidato della dispensa + primi esercizi guidati tratti da `teoria-XX` e dalle tracce del prof.
  - **Pausa pranzo (`12:00–15:30`):** stacco completo `3 h 30`.
  - **Pomeriggio (`15:30–18:00`):** esercizi d'esame misti da `01) Materiale/Soluzioni/`, controllo con `solve_circuit.py` e aggiornamento di [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md). **Stop alle `18:00`.**

---

## 4. Metodo Fisso in 4 Passi per Ogni Esercizio Scritto

1. **Impostazione fisica prima dei conti (`2–3 min`, zero calcolatrice):** ridisegna il circuito pulito su carta, segna versi di tensioni e correnti (convenzione utilizzatore/generatore), esplicita il comportamento atteso ai limiti ($t=0^+, t\to\infty$ oppure $\omega\to 0, \omega\to\infty$) e scrivi 1 riga: *"Scelgo [Millman / Thévenin / Nodi / ...] perché..."*.
2. **Svolgimento autonomo (tempi reali):**
   - **Sera feriale (`15–20 min`):** sola impostazione guidata a freddo + primo passaggio (`05) Prompt/04-prompt-esercizi-guidati.md`, parte A).
   - **Esercizio breve di lezione (`25–35 min`):** esercizi da `teoria-XX` e `Sofia Gregorio`.
   - **Esercizio completo d'esame (`45–75 min`):** tracce ufficiali da `01) Materiale/Soluzioni/` (se resti bloccato oltre `5 min`, guarda solo il primo passaggio e richiudi).
3. **Verifica (`5 min`):** confronta con `01) Materiale/Soluzioni/` controllando sempre [`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1), oppure fai verificare i numeri con `02) Tools/solve_circuit.py`.
4. **Segna l'errore (`2 min`):** aggiungi 1 riga in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md) indicando la causa radice (*Concetto*, *Convenzione/Segno*, o *Calcolo*).

---

## 5. I 4 Controlli Semplici di Padronanza

1. **Impostazione:** davanti a un esercizio misto mai visto, scegli il metodo giusto e scrivi l'equazione iniziale senza guardare la dispensa?
2. **Orale (4 punti completi):** sai esporre a voce alta *enunciato + ipotesi di validità + convenzione di segni + 1 caso limite*, senza darti "mezzo punto" da solo?
3. **Ripassi ok (ritorno a distanza):** un argomento si segna chiuso solo dopo **2–3 richiami o esercizi riusciti in settimane diverse**, non lo stesso giorno in cui lo hai studiato.
4. **Tipo errore (`Concetto` vs `Calcolo`) in `lacune.md`:**
   - **Concetto:** errore di verso, ipotesi o formula → torna per `10 min` agli esempi svolti.
   - **Calcolo:** metodo giusto ma segno o aritmetica persa → argomento capito, basta allenare precisione e verifica.

---

## 6. Template Fissi — Prompt NotebookLM (Audio e Quiz)

- **Audio Overview:** carica la dispensa PDF del sottoblocco + i PDF ufficiali `teoria-XX` + `Sofia Gregorio Blocco 0X` + `Docsity Blocco 0X` (`solo monofase`), poi seleziona **Studio → Audio Overview → Customize → Deep Dive → Italiano**. Il modello pronto, in versione strutturata (fino a `5000` caratteri, il massimo del box misurato in app il 28 novembre 2026) con persona, struttura in 4 parti e regole di pronuncia delle formule, e in versione corta sotto i `500` caratteri come riserva, vive in [`01-prompt-audio-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/01-prompt-audio-notebooklm.md); per ogni sottoblocco salviamo il pack NotebookLM in `03) Dispense/packs/<01.1> - <Titolo>.md`.
- **Quizzes (`Studio → Quizzes → Customize`):** sullo stesso notebook spunta **solo la dispensa PDF** del sottoblocco, imposta **Length → More** e **Difficulty → Medium** (primo giro) o **Hard** (ripasso/sera), e incolla il prompt generico da [`08-prompt-quiz-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/08-prompt-quiz-notebooklm.md) (già compilato nelle relative Schede Operative in `03) Dispense/packs/`).

---

## 7. Decisioni sulle Dispense

Ogni problema o miglioria trovati nella review di una dispensa vengono proposti in chat con pro e contro; qui si registra la scelta, così nessun agente li ripropone.

| Data | Dispensa | Proposta | Scelta | Motivo |
| :--- | :--- | :--- | :--- | :--- |
| `2026-11-28` | tutte | Layout delle figure scelto in base alle proporzioni misurate; `#coppia-figure` solo con proporzioni simili | Accettata | Evitare mezze pagine bianche accanto agli schemi verticali |
| `2026-11-28` | tutte | Prompt audio delle Schede Operative fino a `1500` caratteri con le regole di pronuncia delle formule | Accettata | Recuperare le regole di lettura della matematica tolte per stare sotto i `1000` caratteri |
| `2026-11-28` | tutte | Limite del prompt audio portato a `5000` caratteri con struttura completa (persona, 4 parti, formule tipiche a voce) | Accettata | Il box di NotebookLM accetta `5000` caratteri, misurato dallo studente in app |
| `2026-11-28` | tutte | Restare intorno ai `3000–4000` caratteri invece di usare tutto il box | Rifiutata | Scelta dello studente: non riproporre |
| `2026-11-28` | tutte | Far ripetere agli host la regola chiave alla fine di ogni parte | Rifiutata | Scelta dello studente: non riproporre |
| `2026-12-01` | tutte | Regola "formalizza": scrivere come formula le regole che le fonti enunciano solo a parole (es. partitore di tensione con $n$ resistori) | Rifiutata | Se la formula non è negli appunti del prof non va in dispensa: fedeltà letterale alle fonti, non riproporre |
| `2026-12-01` | tutte | Un `#analogia-box` per ogni bipolo o collegamento nuovo, dichiarato in `sezioni_con_analogia` e verificato da `check_links.py` | Accettata | Nella 01.1 mancava l'analogia degli induttori; aggiunte le analogie mancanti alla 01.2 |
| `2026-12-01` | tutte | PDF delle dispense tracciati in git (via Git LFS), committati solo alla versione definitiva | Accettata | Si aprono dal tablet e il `pre-commit` ne controlla il layout; ogni ricompilazione committata pesa circa `3 MB` |
| `2026-12-02` | `01.3` | Migliorie di chiarezza `1/5` (#7 passaggio Ohm generalizzata in KVL, #8 introduzione simbolo a rombo dei controllati, #9A inciso generico senza nodo invisibile, #10 definizione anello esterno / grafo articolato / $G$ vs $\mathbf{G}$, #11 nota maiuscole/minuscole negli schemi CAD, #13 nota p. 16 in Scheda Operativa) | Accettata | Aumentano la leggibilità autonoma a livello `1/5` senza aggiungere immagini a bassa risoluzione |
| `2026-12-03` | dalla `01.3` | Indice (capitoli e paragrafi) in prima pagina, primo capitolo da pagina 2 (`indice: true`) | Accettata | Richiesta dello studente |
| `2026-12-02` | `01.3` | Miglioria cosmetica #12 (ritocco frasi per evitare `:` a fine pagina prima di una formula di 1 riga) | Rifiutata | Micro-rifinitura puramente cosmetica non necessaria: non riproporre in casi analoghi |
| `2026-12-06` | dalla `01.3` | Profilo manuale universitario (`Times New Roman` `12pt`, giustificato, interlinea `1.35`, margini `2.5cm`, `pagebreak` sui capitoli `=`), analogie con `#intuizione[...]` (filetto blu sinistro, supera `#analogia-box` del `2026-12-01`), via `= Bibliografia` dal PDF (fonti in `packs/`), esempi svolti mantenuti tutti ma compattati con `#passo[...]` | Accettata | Rendere le dispense più naturali, leggere e scansionabili per lo studio serale a livello `1/5` |

---

## 8. Regole Calendario & Ritmo Reale (`6 Dic 2026`, Esame `16 Gen 2027`)
- **Obiettivo:** chiudere il programma entro il **`6 Gennaio 2027`** per avere `9–10` giorni pieni (`7–15 Gen`) di simulazioni cronometrate `90 min` e ripasso `lacune.md`.
- **Tetto dispense snelle (`02.1..05.2`):** massimo **`20` pagine** (`14–18 pp` per `02.1..04.2`, `12–15 pp` per `05.1–05.2`), `1` esempio pulito per formula.
- **Ritmo realistico (livello `1/5`):** `3–4 pp` in `45 min` serali (`21:00–21:45`); nei giorni liberi fasce **`09:30–12:00`** e **`15:30–18:00`** (con pausa interna da `10 min`).
- **Sport zero-attrito fino all'esame:** `30 min` movimento a casa / camminata veloce + doccia (`19:15–20:00`) al rientro da Taormina; re-iscrizione in palestra dopo il `16 Gen`.
- **Igiene Google / Apple Calendar (`5` categorie visibili + logistica neutra):**
  - `LAVORO` (solo turni XDEVEL), `UNIVERSITÀ` (blocchi studio `>= 45 min`), `SCADENZE / ESAMI` (solo scadenze/milestone in rosso), `SPORT / SALUTE / PASTI` (solo movimento/sport in verde), `SVAGO / TEMPO LIBERO`, `Giuseppe Trimarchi` (grigio neutro: viaggi + pasti, così non ci sono mai blocchi consecutivi dello stesso colore).
  - **Titoli eventi `<= 22` caratteri in italiano naturale:** usa sempre `Dispensa 01.2 (19-22)` e `Blocco 01` (mai sigle come `B01`); dettagli e trigger *Se-Allora* nelle note; attività `< 15–20 min` nei **Promemoria**.
  - **Palette consigliata Dark Mode (Tokyo Night):** Lavoro `#7AA2F7`, Università `#BB9AF7`, Scadenze `#F7768E`, Sport/Pasti `#9ECE6A`, Svago `#E0AF68`.
