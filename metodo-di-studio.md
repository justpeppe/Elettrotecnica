# Metodo di Studio — `[1945]` Elettrotecnica

> Questo file definisce **come lavoriamo**. Il calendario dei 30 argomenti vive in [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md); gli errori ricorrenti vivono in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md).
> **Vincolo di programma:** **SOLO MONOFASE / NO TRIFASE** ([`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2)). Tutte le dispense e gli esercizi usano solo fonti in `01) Materiale/`.

---

## 1. Principi di Base (Bilanciamento del Carico Cognitivo)

Il metodo applica i risultati della ricerca cognitiva salvati in `.scratch/docs/research/cognitive-load-and-study-metrics.md` (Sweller, Mayer, Leahy & Sweller, Dunlosky et al., Roediger & Karpicke, Rawson & Dunlosky, Renkl & Atkinson, Rohrer):

1. **Raggruppare per complessità, non per pagine:** ogni unità (`1 dispensa = 1 podcast`) isola **un solo nucleo procedurale o concettuale** gestibile in una sessione serale da `20–30 min`, evitando di schiacciare due meccanismi complessi nello stesso file.
2. **Canale giusto per ogni fascia oraria:** l'audio è transitorio (le parole spariscono subito). Per questo il podcast del mattino fa **solo pre-training** (intuizione, analogie, definizioni, ipotesi, trappole orali) e **mai** lunghe derivazioni algebriche solo a voce; le formule e gli schemi si studiano visivamente sulla dispensa.
3. **Niente riassunti riduttivi nelle dispense:** ogni dispensa in stile classico `12pt` (Blu Reale `#0038a8`, zero grassetti nel testo per evidenziare sul tablet) contiene:
   - **analogie multiple** (`analogia-box`) su ogni concetto nuovo o controintuitivo;
   - **immagini reali ritagliate a 300 DPI** da `01) Materiale/Teoria/`, [`Sofia Gregorio`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=1) e `Docsity`;
   - **copertura verificata** di tutti i `teoria-XX` assegnati (tramite `03) Dispense/coverage.json`);
   - **1–2 esempi svolti passo-passo** (*worked examples*) verificati con Python.

---

## 2. Il Ciclo in 4 Passi per Ogni Unità

1. **Podcast NotebookLM (Pre-training, mattina):** si genera con un prompt basato sul template fisso in **Sezione 6** (personalizzato per unità dentro `03) Dispense/packs/<UXX>.md`) caricando i PDF ufficiali `teoria-XX` + la dispensa dell'unità.
2. **Dispensa sul Tablet (Ancoraggio visivo, sera):** lettura mirata degli schemi, evidenziazione manuale e studio attivo degli esempi svolti chiedendosi *"perché questo passaggio è valido qui?"*.
3. **Richiamo Attivo Rapido (`5–10 min`, metà settimana):** quiz breve (es. TheaStudy) oppure 3 domande/formule riscritte a libro chiuso senza guardare la dispensa, per evitare l'illusione di competenza.
4. **Esercizi Progressivi (Weekend):**
   - prima **1 esercizio semi-guidato** (completi tu gli ultimi passaggi — *backward fading*);
   - poi **esercizi d'esame autonomi** su carta;
   - nella seconda metà del weekend, **blocco misto (*interleaving*)** che mescola esercizi della settimana corrente con esercizi delle settimane precedenti.

---

## 3. Routine Settimanale Anti-Burnout

- **Lunedì–Venerdì (`07:00–21:00` lavoro):**
  - **Lunedì & Martedì mattina (`30 min`):** 1° e 2° ascolto del podcast NotebookLM dell'unità.
  - **Mercoledì / Giovedì (`10–15 min`):** richiamo attivo rapido (quiz TheaStudy o 3 domande orali a libro chiuso).
  - **2–3 sere a scelta (`20–30 min` max, mai obbligatorie tutte):**
    - *Sera A:* lettura ed evidenziazione della dispensa sul tablet.
    - *Sera B:* rifare il primo passaggio di 1 esempio svolto coprendo la soluzione.
    - *Sera C (facoltativa):* ripetizione ad alta voce di 2–3 definizioni/teoremi chiave.
- **Sabato & Domenica (full immersion con pause fisse):**
  - Mattina `09:00–12:30` (`90 min` studio/fading + `30 min` pausa senza schermi + `90 min` esercizi guidati).
  - Pranzo `12:30–14:30` (stacco completo `2 h`).
  - Pomeriggio `14:30–17:45` (`85 min` esercizi d'esame da `01) Materiale/Soluzioni/` in blocco misto + `20 min` pausa + `85 min` verifica con `solve_circuit.py` e aggiornamento di [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md)). **Stop alle `18:00`.**

---

## 4. Metodo Fisso in 4 Step per Ogni Esercizio Scritto

1. **Impostazione a freddo (`3 min`, zero calcolatrice):** ridisegna il circuito pulito su carta, segna tutti i versi di tensioni e correnti e scrivi una riga: *"Scelgo [Millman / Thévenin / Nodi / ...] perché..."*.
2. **Svolgimento autonomo (`15–20 min`):** risolvi a libro chiuso. Se resti bloccato oltre `5 min`, guarda solo il primo passaggio della soluzione e richiudila.
3. **Verifica (`5 min`):** confronta con `01) Materiale/Soluzioni/` controllando sempre [`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1), oppure fai verificare i numeri con `02) Tools/solve_circuit.py`.
4. **Log errore (`2 min`):** se c'è un errore, aggiungi 1 riga in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md) con etichetta `C` o `A`.

---

## 5. Le 4 Metriche Semplici di Padronanza

1. **M1 — Impostazione a freddo (Scritto):** su un blocco misto di esercizi nuovi, scegli il metodo giusto e scrivi l'equazione iniziale a libro chiuso senza guardare la dispensa?
2. **M2 — 4 punti dell'Orale (*Idea Units*):** sai esporre a voce alta *enunciato + ipotesi di validità + convenzione di segni + 1 caso limite*, senza darti "mezzo punto" da solo?
3. **M3 — Ritorno distanziato (*Successive Relearning*):** un'unità si spunta chiusa solo dopo **2–3 richiami/esercizi riusciti in settimane diverse**, non la domenica stessa.
4. **M4 — Tag errore `C` vs `A` in `lacune.md`:**
   - **`C` (Concetto / Convenzione):** errore di verso, ipotesi o formula → torna per `10 min` agli esempi svolti.
   - **`A` (Algebra / Distrazione):** metodo corretto ma segno o calcolo perso → schema acquisito, basta allenare precisione e verifica.

---

## 6. Template Fisso — Prompt Audio NotebookLM (Pre-training)

Impostazioni fisse su NotebookLM: carica i PDF ufficiali `teoria-XX` + la dispensa PDF dell'unità (`solo monofase`), poi seleziona **Studio → Audio Overview → Customize → Deep Dive → Italiano**. Il prompt specifico con le trappole dell'unità + il quiz TheaStudy sta in `03) Dispense/packs/<UXX>.md`, generato su questo schema fisso:

```text
Parlate in italiano come due studenti brillanti di Ingegneria che ripassano insieme Elettrotecnica (Prof. Bruno Azzerboni, programma solo monofase). Usate principalmente la dispensa allegata verificando il rigore sui PDF di teoria ufficiali.

L'ascolto serve come pre-training concettuale prima dello scritto (evitate lunghe derivazioni o calcoli passo-passo a voce):
1. Gancio pratico: qual è il problema fisico o circuitale che stiamo risolvendo e perché serve nella pratica.
2. Analogie concrete: raccontate 1–2 paragoni quotidiani (idraulici, meccanici o comuni) per fissare i concetti chiave senza formule.
3. Intuizione, definizioni e ipotesi: spiegate cosa significano le grandezze in gioco, quando un teorema vale e quando non si può applicare.
4. Trappole d'esame e domande orali: chiudete con gli errori tipici del corso su questa unità (versi, segni, componenti ignorati, valori efficaci) e 2–3 domande secche da orale.

Regole per una voce naturale (mai leggere simboli meccanicamente):
- Mai dire "fratto", "pedice", "vettore" o "alla seconda": descrivete l'operazione a parole (es. "il rapporto tra tensione e corrente", "la derivata del flusso rispetto al tempo", "l'integrale lungo la linea chiusa").
- Leggete ogni costante e simbolo con il suo nome fisico (es. "valore efficace della tensione", "pulsazione", "permeabilità magnetica nel vuoto").
```
