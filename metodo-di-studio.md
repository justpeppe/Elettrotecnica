# Metodo di Studio — `[1945]` Elettrotecnica

> Questo file definisce **come lavoriamo**. Il calendario dei 30 PDF ufficiali divisi in 15 argomenti è in [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md); gli errori da non ripetere sono in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md).
> **Vincolo di programma:** **SOLO MONOFASE / NO TRIFASE** ([`report ELETTROTECNICA.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2)). Tutte le dispense e gli esercizi usano solo fonti in `01) Materiale/`.

---

## 1. Principi Pratici (Per Studiare Bene Senza Sovraccaricarsi)

1. **Un argomento gestibile per volta:** ogni argomento (`01..15`, `1 dispensa = 1 podcast`) isola un solo nucleo di concetti affrontabile in `20–30 min` serali, evitando di mettere insieme due meccanismi difficili nello stesso file.
2. **Cosa affidare all'audio e cosa al testo:** l'audio sparisce subito dopo essere stato ascoltato, quindi il podcast del mattino serve solo come **introduzione audio** (intuizione, analogie, definizioni, ipotesi dei teoremi, domande orali). I conti lunghi e gli schemi si studiano visivamente sulla dispensa e su carta.
3. **Dispense complete, zero tagli riduttivi:** ogni dispensa in stile classico `12pt` (Blu Reale `#0038a8`, zero grassetti nel testo per evidenziare sul tablet) include:
   - **più analogie quotidiane** ogni volta che c'è un concetto nuovo o controintuitivo;
   - **immagini reali a 300 DPI** da `01) Materiale/Teoria/`, [`Sofia Gregorio`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=1) e `Docsity`;
   - **copertura verificata** dei PDF assegnati (tramite `03) Dispense/Typst/coverage.json`);
   - **1–2 esempi svolti passo-passo** con ogni passaggio algebrico e i numeri controllati in Python.

---

## 2. Il Ciclo in 4 Passi per Ogni Argomento

1. **Podcast NotebookLM (introduzione audio al mattino):** si genera seguendo [`audio-prompt-template.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/packs/audio-prompt-template.md) (salvato per ogni argomento in `03) Dispense/packs/<NN> - <Argomento>.md`) caricando i PDF `teoria-XX` + la dispensa dell'argomento.
2. **Dispensa sul Tablet (sera):** lettura tranquilla degli schemi, evidenziazione sul tablet e studio attivo degli esempi svolti chiedendosi *"perché questo passaggio è valido qui?"*.
3. **Richiamo breve senza guardare (`5–10 min`, metà settimana):** quiz rapido (es. TheaStudy) oppure 3 definizioni/formule riscritte a memoria su foglio bianco.
4. **Esercizi progressivi (weekend):**
   - prima **1 esercizio guidato a metà** (parti dalla traccia e completi tu gli ultimi passaggi);
   - poi **esercizi d'esame completi** da solo;
   - nella seconda parte del weekend, **esercizi misti** che mescolano l'argomento corrente con quelli delle settimane precedenti per allenare la scelta del metodo.

---

## 3. Routine Settimanale Anti-Burnout

- **Lunedì–Venerdì (`07:00–21:00` lavoro):**
  - **Lunedì & Martedì mattina (`30 min`):** 1° e 2° ascolto del podcast NotebookLM dell'argomento.
  - **Mercoledì / Giovedì (`10–15 min`):** quiz rapido TheaStudy o 3 domande orali a memoria.
  - **2–3 sere a scelta (`20–30 min` max, mai obbligatorie tutte):**
    - lettura ed evidenziazione della dispensa sul tablet;
    - impostazione del primo passaggio di 1 esempio svolto coprendo la soluzione;
    - ripetizione ad alta voce di 2–3 definizioni o teoremi chiave.
- **Sabato & Domenica (studio con pause fisse):**
  - Mattina `09:00–12:30` (`90 min` studio + `30 min` pausa senza schermi + `90 min` esercizi guidati).
  - Pranzo `12:30–14:30` (stacco completo `2 h`).
  - Pomeriggio `14:30–17:45` (`85 min` esercizi d'esame misti da `01) Materiale/Soluzioni/` + `20 min` pausa + `85 min` controllo con `solve_circuit.py` e aggiornamento di [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md)). **Stop alle `18:00`.**

---

## 4. Metodo Fisso in 4 Passi per Ogni Esercizio Scritto

1. **Impostazione a freddo (`3 min`, zero calcolatrice):** ridisegna il circuito pulito su carta, segna tutti i versi di tensioni e correnti e scrivi 1 riga: *"Scelgo [Millman / Thévenin / Nodi / ...] perché..."*.
2. **Svolgimento autonomo (`15–20 min`):** risolvi a libro chiuso. Se resti bloccato oltre `5 min`, guarda solo il primo passaggio della soluzione e richiudila.
3. **Verifica (`5 min`):** confronta con `01) Materiale/Soluzioni/` controllando sempre [`errata-compiti.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1), oppure fai verificare i numeri con `02) Tools/solve_circuit.py`.
4. **Segna l'errore (`2 min`):** aggiungi 1 riga in [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md) indicando se è errore di **Concetto** o di **Calcolo**.

---

## 5. I 4 Controlli Semplici di Padronanza

1. **Impostazione:** davanti a un esercizio misto mai visto, scegli il metodo giusto e scrivi l'equazione iniziale senza guardare la dispensa?
2. **Orale (4 punti completi):** sai esporre a voce alta *enunciato + ipotesi di validità + convenzione di segni + 1 caso limite*, senza darti "mezzo punto" da solo?
3. **Ripassi ok (ritorno a distanza):** un argomento si segna chiuso solo dopo **2–3 richiami o esercizi riusciti in settimane diverse**, non lo stesso giorno in cui lo hai studiato.
4. **Tipo errore (`Concetto` vs `Calcolo`) in `lacune.md`:**
   - **Concetto:** errore di verso, ipotesi o formula → torna per `10 min` agli esempi svolti.
   - **Calcolo:** metodo giusto ma segno o aritmetica persa → argomento capito, basta allenare precisione e verifica.

---

## 6. Template Fisso — Prompt Audio NotebookLM

Impostazioni fisse su NotebookLM: carica i PDF ufficiali `teoria-XX` + la dispensa PDF dell'argomento (`solo monofase`), poi seleziona **Studio → Audio Overview → Customize → Deep Dive → Italiano**. Il template pronto (`~950–1000` caratteri, 2 speaker + consigli pratici per l'orale) vive in [`audio-prompt-template.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/packs/audio-prompt-template.md); per ogni argomento salviamo il prompt personalizzato + quiz TheaStudy in `03) Dispense/packs/<NN> - <Argomento>.md`.
