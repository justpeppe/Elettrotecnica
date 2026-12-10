# Metodo di Studio — `[1945]` Elettrotecnica

> Questo file definisce **come lavoriamo**. Cosa studiare e entro quando è nella scala di [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md) (dal `10 Dic 2026` sostituisce blocchi e sottoblocchi).
> **Vincolo di programma:** **SOLO MONOFASE / NO TRIFASE** ([`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2))

---

## 1. Principi Pratici

1. **Si parte dai compiti d'esame e si va all'indietro:** ogni gradino è una cosa che si sa fare su un esercizio vero, con una prova a libro chiuso.
2. **Scadenze calcolate, non a occhio:** le ore di ogni gradino vengono da [`modello_ore.py`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/modello_ore.py) e le date da [`calendario_scala.py`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/calendario_scala.py); fonti in [`2026-12-10-tempi-e-ordine-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-tempi-e-ordine-di-studio.md).
3. **Schede corte (`4–6` pp):** per ogni idea analogia di `2–3` righe, regola, esempio. Niente lezione dall'inizio, niente formule senza spiegazione.
4. **Ascolto e quiz non sono studio:** il podcast vale solo in viaggio; il quiz serve dopo l'esercizio o la mattina dopo.

---

## 2. Il Ciclo di un Gradino

> Ordine scelto sulle evidenze: tentativo breve da solo, poi esempio guidato, poi esercizio da solo (Sinha e Kapur 2021; Barbieri 2023; Tetzlaff 2025).

1. **Tentativo da solo (`10 min`):** provi l'esercizio della sera senza aiuti, anche solo l'impostazione.
2. **Esempio guidato:** leggi la scheda e l'esercizio guidato, con solo la teoria che serve.
3. **Rifai l'esercizio** a mano, poi lo confronti con la soluzione e l'errata.
4. **Prova del gradino:** esercizio mai visto a libro chiuso, massimo `75 min`, foto al tutor.

---

## 3. Routine

- **Sere feriali (`21:00–22:00`):** `5` richiamo + `10` tentativo + `15` lettura + `6` pausa + `20` esercizio + `4` registro (dettagli in `piano-di-studi.md` §4).
- **Mattina dopo (`5 min`, in viaggio):** quiz o richiamo a memoria sulla sera prima.
- **Giorni liberi (`3,5 h`):** blocchi da `24` minuti con `6` di pausa (Biwer 2023); compiti a tempo solo qui.
- **Domenica (`30 min`):** rifai l'impostazione di una prova già superata.
- **Ricalibrazione:** `13`, `20` e `24 Dic` sui minuti del registro in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md).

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
| `2026-12-10` | dalla `02.1` | Una dispensa per argomento, circa `10 pp` con i suoi esercizi (`02.1` Condensatore, `02.2` Induttore), invece di una dispensa unica per sottoblocco | Accettata | Richiesta dello studente: i documenti lunghi scoraggiano e un argomento unico si pianifica meglio |
| `2026-12-10` | tutte le nuove | Piano a scala che parte dai tipi di esercizio d'esame, con schede da `4–6 pp` e analogie; sostituisce i 5 blocchi e le dispense da `10 pp` per componente | Accettata | Lo studente vuole partire dagli esercizi, con scadenze fisse |
| `2026-12-10` | tutte | Archiviare le dispense `01.1..01.4` in `06) Archivio/dispense-v1/` e ripartire con schede di gradino | Accettata | Baseline pulita; le vecchie restano consultabili per i gradini 1–2 |
| `2026-12-10` | piano | Primo appello con piano stretto calcolato (sere `60 min`, giorni liberi `3,5 h`, 3 compiti a tempo, orale dopo lo scritto) | Accettata | Dopo gennaio il lavoro è meno flessibile; margine `1,6 h`, ricalibrazione il `13`, `20`, `24 Dic` |

---

## 8. Regole Calendario & Ritmo Reale (`6 Dic 2026`, Esame `16 Gen 2027`)
- **Obiettivo:** primo appello. La scala di [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md): gradini 1–9 entro il `9 Gen`, 3 compiti a tempo entro il `13 Gen`. Date `2026/27` non ancora pubblicate: lo scritto potrebbe essere il `14`.
- **Schede corte:** `4–6` pagine per gradino; per ogni idea analogia, regola, esempio.
- **Ritmo realistico (livello `1/5`):** `3–4 pp` in `45 min` serali (`21:00–21:45`); nei giorni liberi fasce **`09:30–12:00`** e **`15:30–18:00`** (con pausa interna da `10 min`).
- **I minuti devono tornare (`10 Dic 2026`):** la somma delle attività di un blocco non supera mai la sua durata, margine compreso. `3–4 pp` in `45 min` vale per la **sola lettura**; se la sera c'è anche un esercizio si leggono circa `2 pp`. Sera tipo: `3` richiamo + `25` lettura + `12` rifare un esempio breve + `5` controllo. Esempi lunghi ed esercizi d'esame solo nei giorni liberi (un Es. 1 ufficiale la prima volta: `2–2,5 h`, stima).
- **Sport zero-attrito fino all'esame:** `30 min` movimento a casa / camminata veloce + doccia (`19:15–20:00`) al rientro da Taormina; re-iscrizione in palestra dopo il `16 Gen`.
- **Igiene Google / Apple Calendar (`5` categorie visibili + logistica neutra):**
  - `LAVORO` (solo turni XDEVEL), `UNIVERSITÀ` (blocchi studio `>= 45 min`), `SCADENZE / ESAMI` (solo scadenze/milestone in rosso), `SPORT / SALUTE / PASTI` (solo movimento/sport in verde), `SVAGO / TEMPO LIBERO`, `Giuseppe Trimarchi` (grigio neutro: viaggi + pasti, così non ci sono mai blocchi consecutivi dello stesso colore).
  - **Titoli eventi `<= 22` caratteri in italiano naturale:** usa sempre `Gradino 3: energia` (mai sigle come `G3`); dettagli e trigger *Se-Allora* nelle note; attività `< 15–20 min` nei **Promemoria**.
  - **Palette consigliata Dark Mode (Tokyo Night):** Lavoro `#7AA2F7`, Università `#BB9AF7`, Scadenze `#F7768E`, Sport/Pasti `#9ECE6A`, Svago `#E0AF68`.
