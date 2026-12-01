# NotebookLM Quiz vs Thea.study (`theastudy.com`) per `[1945]` Elettrotecnica

> **Data ricerca:** 30 novembre 2026  
> **Contesto studente:** Studio di Elettrotecnica (solo monofase) con flusso attuale basato su **NotebookLM** (caricamento di `dispensa PDF` + `teoria-XX` + `Sofia Gregorio` + `Docsity` per l'Audio Overview mattutino) e **`thea.study`** (caricamento del solo PDF della dispensa per quiz a risposta multipla lunedì/mercoledì/giovedì sera).

---

## 1. Cos'è la funzione Quiz di NotebookLM (e differenza con Gemini)

Nel pannello **Studio** di **NotebookLM**, Google ha introdotto gli strumenti interattivi **Flashcards** e **Quizzes** (affiancati a *Audio Overview* e *Learning Guide*), disponibili sia su web sia sull'app mobile (Android e iOS).

### Come funziona NotebookLM Quiz
- **Generazione e personalizzazione:** Cliccando sull'icona della matita (*Customize*) prima di generare un quiz puoi impostare:
  - **Difficoltà (*Difficulty*):** *Easy*, *Medium*, *Hard*.
  - **Quantità (*Length*):** *Fewer*, *Standard*, *More*.
  - **Box di prompt personalizzato:** Permette di indicare argomenti specifici, una scaletta ad alto livello, lo stile delle domande, il livello/pubblico di riferimento o le aree su cui concentrarsi.
- **Formato e interazione:** Genera quiz **a risposta multipla** in background (puoi continuare a usare il notebook mentre elabora). Dopo ogni risposta ricevi un riscontro immediato e puoi premere il pulsante **"Explain"** per ottenere una spiegazione dettagliata basata esclusivamente sulle tue fonti (*source-grounded*, cioè vincolata ai documenti caricati nel notebook, riducendo il rischio di "allucinazioni" o nozioni fuori programma).
- **Tracciamento ed export:**
  - Le **Flashcards** salvano l'avanzamento (*"Got it!"* / *"Missed it!"*), permettono di ripassare *"Only cards you missed"* e si possono **esportare in CSV** dal web.
  - I **Quizzes** invece vanno svolti dentro NotebookLM: **non esiste un pulsante nativo di esportazione** (CSV/PDF/Anki) nella documentazione ufficiale Google.
- **Limiti e costi:** Google è passata da contatori giornalieri fissi a un **budget computazionale** (*compute-based usage*): tutte le funzioni pesanti (Quiz, Flashcards, Audio Overview, chat) attingono a un pool condiviso che si **rigenera ogni 5 ore** (con un tetto settimanale). Il piano gratuito è utilizzabile senza abbonamento; **Google AI Plus** raddoppia la quota (`2×`) e **Pro** la quadruplica (`4×`).

### Nota terminologica: NotebookLM vs Gemini (*Guided Learning* e *Canvas*)
Quando si parla di "quiz di Gemini", conviene distinguere due prodotti diversi:
1. **NotebookLM (`notebooklm.google.com`):** lavora **solo** sui documenti caricati nel tuo taccuino (ideale per restare fedele alle convenzioni del Prof. Azzerboni e alle dispense del corso).
2. **Gemini App (`gemini.google.com`):** offre **Guided Learning** (un tutor interattivo basato su *LearnLM* che guida passo-passo invece di dare la risposta secca) e **Gemini Canvas** (un'area di lavoro laterale dove puoi caricare PDF/appunti e chiedere quiz a risposta multipla, vero/falso, completamento o risposta breve, con suggerimenti e riepilogo finale delle lacune). Tuttavia, Gemini standard non è rigidamente confinato alle sole fonti come NotebookLM.

---

## 2. Cosa offre Thea (`thea.study` / `theastudy.com`)

**Thea** è una piattaforma dedicata allo studio basata su **richiamo attivo** (*active recall*, cioè sforzarsi di recuperare l'informazione dalla memoria invece di rileggere passivamente) e **ripetizione dilazionata** (*spaced repetition*, un algoritmo che ripropone i concetti poco prima che tu li dimentichi).

### Funzionalità principali
- **Caricamento multi-formato:** Supporta oltre 90 tipi di file (PDF, slide, appunti scritti a mano, immagini, audio/video, link YouTube) in oltre 80 lingue, trasformandoli in un *Study Kit*.
- **Smart Study (apprendimento adattivo):** Quiz dinamici che individuano i punti deboli e aumentano gradualmente la difficoltà man mano che padroneggi l'argomento.
- **Memorize & Flashcards:** Flashcard generate automaticamente con algoritmo di ripetizione dilazionata.
- **Test:** Simulazioni d'esame modellate sui materiali caricati.
- **Study Guides, Games e Podcasts:** Riassunti scaricabili, modalità gioco e audio-riassunti.
- **Prezzi e limiti:** Modello **freemium** (funzioni base gratuite, extra a pagamento). La versione gratuita include kit di studio, flashcard, guide e giochi illimitati, ma applica **limiti giornalieri al numero di domande** in *Smart Study* e *Practice Tests*. L'abbonamento **Thea+** rimuove i limiti giornalieri e i tempi di attesa (il prezzo esatto è visibile solo dopo il login nella sezione *My Profile* — dato `unverified`).

---

## 3. Confronto critico per il tuo flusso di Elettrotecnica

Nel tuo `metodo-di-studio.md` carichi già **dispensa PDF + `teoria-XX` + appunti (`Sofia Gregorio` + `Docsity`)** su NotebookLM al lunedì mattina, mentre la sera carichi la sola dispensa su `thea.study`.

### NotebookLM Quiz vs Thea.study: Pro e Contro

| Aspetto | NotebookLM Quiz | Thea.study (`theastudy.com`) |
| :--- | :--- | :--- |
| **Attrito operativo (lunedì–giovedì)** | **Zero attrito extra:** le fonti sono già caricate nel taccuino dell'Audio Overview. | **Doppio caricamento:** devi ricaricare il PDF della dispensa su un'altra piattaforma. |
| **Fedeltà al programma (`grounded`)** | **Alta:** pesca anche da `teoria-XX` e appunti d'esame, riducendo formule/convenzioni estranee (es. trifase). | **Media:** vede solo la dispensa caricata; non ha il filtro incrociato con `teoria-XX` e `errata-compiti.pdf`. |
| **Adattività e Spaced Repetition** | **Assente nei Quiz:** i quiz non hanno un algoritmo di ripetizione dilazionata nel tempo (solo le Flashcards ricordano *"Missed it!"*). | **Punto di forza:** *Smart Study* e *Memorize* adattano la difficoltà e ripropongono gli errori nel tempo. |
| **Limiti gratuiti** | Budget condiviso a finestre di **5 ore** (se generi audio + tanti quiz insieme puoi dover attendere). | **Limite giornaliero di domande** su *Smart Study* e *Test* nel piano gratuito (soglia numerica esatta `unverified`). |
| **Esportazione** | Nessun export nativo per i Quiz (solo CSV per le Flashcard). | Guide scaricabili; nessun export aperto documentato per i test (`unverified`). |
| **Esercizi numerici / circuiti** | Limitato a scelta multipla testuale; utile per teoria e definizioni, non sostituisce il calcolo su carta. | Come sopra: utile per concetti e definizioni, non sostituisce l'impostazione scritta dei circuiti. |

### Verdetto pratico per Elettrotecnica
- **Conviene passare a NotebookLM Quiz per il lunedì sera?** **Sì, come scelta predefinita**, perché elimini il doppio caricamento, sfrutti l'intero pacchetto di fonti già presenti (`dispensa` + `teoria-XX` + `appunti`) e puoi indirizzare le domande con il box *Customize* verso convenzioni monofase, definizioni d'esame e trabocchetti dell'orale.
- **Quando tenere `thea.study`?** Solo se vuoi fare **ripasso adattivo a lungo termine** (*Smart Study* / *Memorize*) su più blocchi verso fine preparazione, oppure se esaurisci la finestra di 5 ore di NotebookLM dopo aver generato audio e flashcard.
- **Regola invariata:** Nessuno dei due strumenti sostituisce l'impostazione scritta su foglio bianco a libro chiuso (martedì/mercoledì sera in `metodo-di-studio.md`), indispensabile per reti, fasori e transitori.

---

## 4. Esistono Prompting Guides per NotebookLM Quiz?

### Cosa dice la documentazione ufficiale Google
**Non esiste una "Prompting Guide" ufficiale dedicata esclusivamente ai Quiz di NotebookLM** (diversamente da guide generiche su Gemini Workspace). La documentazione ufficiale di Google (*Gemini Notebook / NotebookLM Help Center*) si limita a indicare che nel box **Customize** (icona matita su *Quizzes*) puoi inserire un prompt per specificare:
1. **Focus / Argomenti** (*what to focus on* o una scaletta ad alto livello);
2. **Stile e formato delle domande** (*style*);
3. **Target / Livello** (*target audience*), in combinazione con i selettori **Difficulty** (*Easy/Medium/Hard*) e **Length** (*Fewer/Standard/More*).

> **Nota sui limiti:** Il limite massimo esatto di caratteri del box *Customize* per i Quiz non è pubblicato nella documentazione ufficiale Google (`unverified`; per *Audio Overview* lo studente ha misurato 5000 caratteri in app).

### Struttura consigliata e template pronto per Elettrotecnica (estratto da best practice)
Combinando i parametri ufficiali documentati da Google (focus, stile, livello) con le convenzioni di Elettrotecnica monofase, un prompt efficace nel box **Customize → Quizzes** (con *Difficulty: Hard* o *Medium*) segue questa struttura:

```text
Genera un quiz in italiano per un esame universitario scritto e orale di Elettrotecnica (SOLO regime monofase e transitori; escludi qualsiasi riferimento a sistemi trifase, impianti elettrici o sicurezza antincendio).

Concentrati esclusivamente su: [inserisci il sottoblocco, es. 02.1 - Fasori, impedenza e potenze in AC].
Stile delle domande:
- 50% domande concettuali sui legami fisici, convenzioni (utilizzatore/generatore) e condizioni di validità dei teoremi;
- 30% trabocchetti tipici d'esame (segni, unità di misura, angoli di fase, casi limite come risonanza o cortocircuito);
- 20% scelta dell'impostazione corretta (quale metodo conviene tra nodi, maglie, Thevenin/Norton o sovrapposizione).

Evita definizioni banali da manuale: inserisci distrattori plausibili basati sugli errori più comuni presenti negli appunti caricati.
```

*(Nota di trasparenza: la formulazione del template qui sopra applica le linee guida ufficiali sui campi supportati da NotebookLM — focus, stile, pubblico — adattate con tecniche di prompt engineering diffuse dalla community, non da un manuale ufficiale Google specifico per i Quiz).*

---

## Grounded Truth & Fonti

Tutte le affermazioni fattuali sopra riportate sono state verificate il **30 novembre 2026** tramite ricerca web su fonti primarie (e distinte da quanto non verificato):

1. **Google Support — NotebookLM Help Center (*Create flashcards & quizzes / Studio*):** Documenta generazione in Studio, icona matita (*Customize*), difficoltà (*Easy/Medium/Hard*), lunghezza (*Fewer/Standard/More*), box prompt personalizzato (focus, scaletta, stile, pubblico), pulsante *"Explain"*, tracciamento *"Got it!" / "Missed it!"* ed export CSV per Flashcards, oltre alla disponibilità su app mobile Android/iOS.  
   - Fonte: `support.google.com/notebooklm` (letto il 2026-11-30).
2. **Google Official Blog (*6 ways to use NotebookLM to master any subject* & Workspace Updates):** Conferma l'introduzione di Flashcards, Quizzes interattivi e Learning Guides basati sulle fonti caricate.  
   - Fonte: `blog.google` / `workspaceupdates.googleblog.com` (letto il 2026-11-30).
3. **Google Official Blog (*Gemini Guided Learning & Canvas*):** Distingue *Guided Learning* (LearnLM) e *Gemini Canvas* (quiz multi-formato in chat/canvas con suggerimenti e riepilogo finale) da NotebookLM.  
   - Fonte: `blog.google` (letto il 2026-11-30).
4. **NotebookLM Usage Limits (compute-based 5-hour window & AI Plus/Pro multipliers):** Passaggio a budget computazionale condiviso con refresh ogni 5 ore e moltiplicatori `2×` (AI Plus) / `4×` (Pro), monitorabile in *Settings > Usage*.  
   - Fonte: Google Help Center (`support.google.com`) e report tecnici di settore (letto il 2026-11-30).
5. **Thea (`theastudy.com`):** Documenta upload di 90+ formati, 80+ lingue, *Smart Study* adattivo, *Memorize* (spaced repetition), *Test*, *Study Guides*, *Games*, *Podcasts*, piano gratuito con limiti giornalieri su *Smart Study* e *Practice Tests*, e piano *Thea+* senza limiti.  
   - Fonte: `theastudy.com` FAQ / sito ufficiale (letto il 2026-11-30).

### Elementi `unverified` (non documentati nelle fonti primarie consultate)
- **`unverified`:** Limite esatto di caratteri del box *Customize* per i **Quizzes** di NotebookLM (Google non pubblica il conteggio caratteri nella guida ufficiale).
- **`unverified`:** Esistenza di una guida ufficiale Google dedicata esclusivamente al prompting dei Quiz in NotebookLM (non trovata su `support.google.com` o `blog.google`; le buone pratiche sui prompt oltre ai 3 parametri ufficiali derivano da esperienza/community).
- **`unverified`:** Prezzo esatto di **Thea+** in EUR/USD e soglia numerica esatta del limite giornaliero gratuito di domande su `theastudy.com` (il sito rimanda alla sezione *My Profile* post-login).
- **`unverified`:** Qualità specifica di rendering LaTeX/formule matematiche complesse o lettura di schemi circuitali disegnati nei quiz di Thea rispetto a NotebookLM (non testato direttamente su PDF del corso).
