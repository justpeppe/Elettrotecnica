---
name: dispensa-typst
disable-model-invocation: true
description: Genera, compila e valida dispense Typst da manuale universitario (Times New Roman 12pt, margini 2.5cm, griglia figure completa, #intuizione, #passo) + Scheda Operativa (NotebookLM, esercizi post-lettura, autoverifica 3/5) per i sottoblocchi 01.1..05.2 di [1945] Elettrotecnica.
---

# Dispensa Typst d'Esame — Flusso Deterministico in 5 Fasi

## Schede di gradino (formato attuale, dal `10 Dic 2026`)
Le dispense `01.1..01.4` sono archiviate in `06) Archivio/dispense-v1/`. Si scrivono solo **schede di gradino** della scala in [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md), quando lo studente le chiede. Le regole sotto valgono, con queste deroghe:
- **Nome e lunghezza:** `03) Dispense/Typst/Gradino NN - Titolo.typ` → PDF di **`4–6` pagine** (controllato da `check_links.py --dispensa`), voce obbligatoria in `coverage.json`, niente Scheda Operativa né pack NotebookLM.
- **Partire dall'esercizio:** si leggono prima l'esercizio guidato e la prova del gradino (`01) Materiale/Soluzioni/`, con errata) e nella scheda entra **solo la teoria che serve** a risolverli.
- **Struttura che insegna** (fonti ed effect size in [`2026-12-10-scienze-apprendimento-per-schede.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-scienze-apprendimento-per-schede.md)):
  1. in apertura `2` domande dalla scheda precedente (richiamo) e `2–3` domande sul tema nuovo da provare prima di leggere, risposte in fondo;
  2. una riga di fatto sull'esame (in quanti compiti esce, da `mappa-fonti-per-componente.md`), senza frasi sull'importanza;
  3. segmenti da circa `10` minuti: idea con analogia (corrispondenze e limite), formula con convenzione e unità, esempio numerico con `2` domande "perché questo passaggio?";
  4. dopo ogni segmento un mini-controllo con dati diversi dall'esempio;
  5. sequenza esempio svolto → esercizio da completare → esercizio da solo; il primo esercizio da solo si fa in `10` minuti;
  6. dalla terza scheda una sezione "quale metodo?" con casi misti delle schede precedenti;
  7. soluzioni in fondo con i passaggi e l'errore tipico; autotest finale in cui lo studente segna prima la fiducia in percentuale.
- **Tappe da una sera:** ogni tappa sta in `15 min` di lettura (circa `2` pagine) e chiude con cosa fare a mano.
- **Indice e figure:** niente indice; solo le figure indispensabili all'esercizio (Livello 1).
- **Niente stile da AI:** titoli col nome dell'argomento o il giorno; niente etichette fisse (`Passo N`, `Regola.`, `Intuizione.`, `Tappa`); niente frasi a effetto. Regole, esempi no/sì e fonti in [`2026-12-10-scrivere-schede-senza-stile-ai.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-scrivere-schede-senza-stile-ai.md).

### Flusso di scrittura di una scheda (non si consegna la prima bozza)
Processo completo, con fasi fisse e di giudizio e i marcatori di struttura: [`references/processo-scheda.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/.agents/skills/dispensa-typst/references/processo-scheda.md). In breve:
1. **Bozza** con la checklist del rapporto: dati e incognita prima dei conti, convenzione di segno prima della formula, una frase che dice cosa rappresenta ogni formula e in che unità, analogia con corrispondenze esplicite e limite dichiarato, controllo del risultato, secondo esempio lasciato in parte allo studente.
2. **Controlli script:** `python3 -B "02) Tools/check_stile.py" <file.typ>` deve dare `PASS` (Gulpease, lunghezza frasi, espressioni da evitare, etichette).
3. **Conti:** `solve_circuit.py` o SymPy su ogni numero.
4. **Revisione a freddo:** un subagente nuovo, su un modello diverso da chi ha scritto, legge solo la scheda e il rapporto e restituisce difetti con la frase citata. Si accettano solo difetti che puntano a una frase precisa.
5. **Correzioni**, poi di nuovo i passi 2 e 3.
6. **Prova con lo studente:** legge la sera e segnala le frasi che non capisce o che suonano da AI; si annotano in `metodo-di-studio.md` §7 e si aggiungono a `check_stile.py` se sono ricorrenti.


Segui `AGENTS.md` (`grounded`, `crop-first`, `verify-math`, `human-italian`, solo monofase). Lo stile grafico è bloccato in [`_stile.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/03%29%20Dispense/Typst/_stile.typ).

## Costrutti Tipografici Consentiti (in `03) Dispense/Typst/`)
Usa solo: `#import "_stile.typ": *`, `#show: dispensa-doc.with(...)`, `#intuizione[...]` (richiamo minimale `breakable: true` con filetto blu sinistro), `#attenzione-box("Errore tipico: ...")[...]` (richiamo minimale `breakable: true` con filetto rosso sinistro), `#passo[Passo N — ...]` (per i passi inline negli esempi svolti), `#figure(image("../figures/..."), caption: [...])`, `#coppia-figure("../figures/...", [...], "../figures/...", [...])`, `#testo-figura("../figures/...", [...], img-width: 34%)[...]`, titoli `=`/`==`/`===`, elenchi `1.`/`-`, formule `$...$`, `#table(...)`. Testo normale senza grassetti liberi nel corpo. Stile da manuale universitario sobrio (`Times New Roman` `12pt`, giustificato, interlinea `1.35`, margini `2.5cm`, `pagebreak` sui capitoli `=`).

**Modello di riferimento (Golden Template):** prima di scrivere una nuova dispensa, consulta come esempio di impaginazione, tono `1/5` e struttura [`01.3 - Leggi di Kirchhoff, Regola del Taglio, Potenziali Nodali e Correnti agli Anelli.typ`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/dispense-v1/Typst/01.3%20-%20Leggi%20di%20Kirchhoff%2C%20Regola%20del%20Taglio%2C%20Potenziali%20Nodali%20e%20Correnti%20agli%20Anelli.typ) e la relativa Scheda Operativa [`packs/01.3 - Leggi di Kirchhoff, Regola del Taglio, Potenziali Nodali e Correnti agli Anelli.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/dispense-v1/packs/01.3%20-%20Leggi%20di%20Kirchhoff%2C%20Regola%20del%20Taglio%2C%20Potenziali%20Nodali%20e%20Correnti%20agli%20Anelli.md).

## Griglia di Valutazione Figure & Impaginazione Attiva (Obbligatoria prima di scrivere)
Priorità visiva: preferisci sempre gli schemi puliti di `teoria-XX` quando esistono; usa `Sofia Gregorio` (o `Docsity`) per tutto ciò che compare solo a lezione. Classifica ogni figura delle fonti in 4 livelli:
- **Livello 1 (Sempre dentro):** ogni schema di un concetto, bipolo, collegamento o caratteristica $V$-$I$ + lo schema iniziale di ogni esempio/esercizio svolto.
- **Livello 2 (Step intermedi esercizi d'aula):** ogni schema intermedio in cui cambia la topologia del circuito (es. dopo eliminazione corto, dopo serie/parallelo, dopo $Y \to \Delta$).
- **Livello 3 (Solo se aggiunge intuizione):** confronti visivi chiave (es. casi limite cortocircuito vs circuito aperto).
- **Livello 4 (Esclusa):** copertine, duplicati identici o puri calcoli senza circuito/grafico.

**Regola di Impaginazione Attiva (scegli il layout per le proporzioni misurate della figura):**
Prima di scrivere, misura il rapporto altezza/larghezza `r = h / w` di ogni ritaglio (in un solo comando, ad es. `python3 -B -c` con PIL) e annotalo nel Manifesto. Il layout segue `r`, non il significato logico della coppia:
- `r <= 0.6` (schemi larghi orizzontali) → `#figure(image(..., width: 50%..88%), caption: [...])`.
- `0.6 < r <= 1.0` (schemi quasi quadrati) → sempre `#figure(image(..., width: 42%..55%), caption: [...])` centrata (niente `#testo-figura`, così testo e formule restano a piena larghezza senza vuoti laterali).
- `r > 1.0` (schemi verticali, stretti, rami in colonna) → sempre `#testo-figura("...", [...], img-width: 18%..30%)[testo e formule a sinistra]`. Mai `#figure` a larghezza piena, mai `#coppia-figure`.
- `#coppia-figure(...)` solo se **entrambe** le figure hanno `r <= 1.0` e i due rapporti differiscono al massimo di 1.5 volte (`max(r1, r2) / min(r1, r2) <= 1.5`). Se una coppia logica (`serie / parallelo`, `prima -> dopo`) non rispetta il vincolo, separala in due `#testo-figura` consecutivi, ciascuno con il proprio commento.

**Perché (errore già capitato in `01.2`):** `#coppia-figure` divide la riga in due colonne uguali e allarga ogni immagine al 100% della colonna. Uno schema verticale (`r ≈ 2.3`) affiancato a uno orizzontale (`r ≈ 0.5`) diventa alto mezza pagina, mentre l'altro resta basso: sotto quest'ultimo si apre un grande vuoto bianco. Inoltre il blocco è `breakable: false`, quindi se non entra nello spazio residuo salta tutto alla pagina dopo e lascia vuota la fine della pagina precedente.

**Regola del Commento Attivo & Zero Immaginazione:** ogni figura o `#coppia-figure` inserita va spiegata nel paragrafo adiacente (indicare nodi, versi delle frecce, perché due rami sono in serie/parallelo, cosa cambia dallo schema precedente al successivo). **Ogni esempio o esercizio svolto deve mostrare il proprio schema visivo** (ritagliato da `Sofia Gregorio`/`teoria-XX` se presente nelle fonti, oppure riferito esplicitamente allo schema della stessa sezione): lo studente non deve mai immaginare il circuito a mente.

## Stile da Manuale Naturale, Livello `1/5` & Impaginazione
- **Accessibilità livello `1/5` (obbligatoria in scrittura e review):** lo studente parte da `1/5` e lavora a tempo pieno. Spiega ogni termine, simbolo e convenzione alla prima comparsa in italiano semplice e diretto, esplicitando ogni passaggio algebrico senza salti.
- **Tono pulito (niente `= Bibliografia` nel PDF):** scrivi come un vero libro di testo universitario. Zero rimandi a pagine o PDF nei titoli, nelle didascalie o nel corpo (es. mai `(teoria-01 p. 7)` o `(Sofia p. 25)` nel testo) e **nessuna sezione `= Bibliografia` finale** nel PDF: le fonti restano tracciate nella Scheda Operativa `packs/<file>.md` e in `coverage.json`.
- **Indice in prima pagina (dalla `01.3`):** passa `indice: true` a `#show: dispensa-doc.with(...)`: la prima pagina contiene titolo e indice (capitoli e paragrafi) e il primo capitolo parte dalla pagina 2. L'indice conta nel limite di `20` pagine (dalla `02.1` in poi).
- **Capitoli su pagina nuova & passi inline negli esempi:** `_stile.typ` manda automaticamente a pagina nuova ogni capitolo di livello 1 (`= 2.`, `= 3.`, ...), mentre i sottoparagrafi (`== 1.1`, `== 1.2`) restano continui. Negli elenchi numerati o puntati, indenta sempre (2 spazi) eventuali righe/formule di continuazione che appartengono allo stesso punto; negli esempi svolti usa `#passo("Passo 1 — ...")` inline invece di sotto-titoli `=== Passo 1 — ...` così i passaggi restano compatti e scansionabili senza gonfiare l'indice.
- **Analogie naturali con `#intuizione[...]`:** ogni bipolo o collegamento nuovo (dichiarato in `sezioni_con_analogia`) apre con 2–3 righe di analogia/intuizione naturale dentro `#intuizione[...]` (filetto blu sinistro + **Intuizione.** in grassetto, `breakable: true`, senza sfondi colorati). Le formule restano quelle scritte nelle fonti: una regola che il prof enuncia solo a parole resta a parole (decisione del `2026-12-01` in `metodo-di-studio.md` §7).
- **Sequenza fissa per concetto:** `Analogia quotidiana` → `Definizione e convenzione segni` → `Schema commentato attivamente` → `Formula centrata (con ipotesi di validità)` → `Esempio svolto con schema e ogni passaggio algebrico`.
- **Cosa entra / cosa esce (guardrail `2–20` pagine dalla `02.1` in poi; target `14–18` pp per `02.1..04.2`, `12–15` pp per `05.1..05.2`):** includi 100% dei concetti del sottoblocco, tutte le figure Livello 1–2, **1 solo esempio pulito per formula** (niente esempi ridondanti o stacchi pagina superflui: raggruppa sotto-concetti affini in paragrafi `==` invece di aprire capitoli `=` da mezza pagina). Sposta gli esercizi d'aula extra, le liste di esercizi da fare, l'autoverifica `3/5` e NotebookLM nella **Scheda Operativa** in `03) Dispense/packs/`.

---

## Flusso Operativo in 5 Fasi (Ottimizzato per Token via Subagenti)

### Fase 1 — Scout Fonti & Manifesto Figure (Subagente `research`, tier `Hands`)
Isola la lettura pesante delle immagini nel subagente: l'agente principale **non carica** nel proprio contesto le pagine intere di `Sofia Gregorio` o `teoria-XX`.
1. Esegui in un comando `pdftotext` su `teoria-XX`, `Docsity` (pagine del sottoblocco da `coverage.json`) ed `errata-compiti.pdf`, e renderizza in `.scratch/rendered_pages/` le pagine con schemi di `teoria-XX` e le pagine assegnate di `Sofia Gregorio`.
2. Lancia 1 subagente `research` (tier `Hands`, il modello esecutore predefinito) che ispeziona testo + PNG renderizzati e restituisce un **Manifesto Compatto (solo testo)** da salvare in `.scratch/dispensa-<XX.Y>-manifest.md` con:
   - elenco completo di concetti, definizioni, convenzioni e formule, marcando ogni bipolo o collegamento nuovo con la sezione della dispensa in cui andrà;
   - dati, passaggi e eventuali refusi manoscritti di tutti gli esercizi d'aula;
   - **Tabella Inventario Figure (Livelli 1–4)** con file, pagina, cosa mostra, layout (`singola` o `#coppia-figure`) e box `--crop x0,y0,x1,y1` stimato.
*Done when:* `.scratch/dispensa-<XX.Y>-manifest.md` è salvato e ogni figura delle fonti è classificata nei Livelli 1–4.

### Fase 2 — Verifica Matematica & Ritaglio Batch (`crop-first`)
1. Verifica in **un solo comando** tutti gli esempi numerici ed esercizi d'aula con `python3 -B "02) Tools/solve_circuit.py"` (`checks.passed == true`) o `python3 -B -c` SymPy/NumPy.
2. Ritaglia in **un solo comando** tutte le figure Livello 1–2 (e Livello 3 scelte) in `03) Dispense/figures/<XX.Y>/<nome>.png` a 300 DPI con `render_page.py --crop ... --pad 0.02`.
3. Ispeziona i ritagli generati con `read_file` (batch parallelo) e rifinisci subito eventuali bordi o pedici tagliati, didascalie originali (`Figura N`, `Fig. N`) e frammenti di testo ai bordi.
4. Misura in un solo comando il rapporto `r = h / w` di tutti i ritagli e scegli per ciascuno il layout secondo la Regola di Impaginazione Attiva.
*Done when:* tutti i conti sono verificati (`passed == true`), tutti i ritagli Livello 1–2 sono nitidi e integri e ogni figura ha il layout assegnato in base a `r`.

### Fase 3 — Stesura Dispensa Pulita + Scheda Operativa (1 Turno Parallelo)
Scrivi in parallelo:
1. **Dispensa (`03) Dispense/Typst/<XX.Y> - <Titolo>.typ`):** testo da manuale naturale senza citazioni pagine/PDF e senza `= Bibliografia` finale, tutte le figure Livello 1–2 con commento attivo (senza parafrasi ridondanti della didascalia), analogie naturali con `#intuizione[...]` e passi degli esempi svolti con `#passo[...]`.
2. **Scheda Operativa (`03) Dispense/packs/<XX.Y> - <Titolo>.md`):** strutturata in 3 blocchi ordinati:
   - `## 1. Pack NotebookLM (Fonti + Prompt Audio)` + sottosezione `### Prompt Quiz NotebookLM`: elenco esatto dei PDF da caricare + prompt audio pronto (`<= 5000` caratteri, dal template [`01-prompt-audio-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/01-prompt-audio-notebooklm.md)) + prompt quiz pronto (`30` domande anti-bias spuntando la sola dispensa, dal template [`08-prompt-quiz-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/08-prompt-quiz-notebooklm.md)).
   - `## 2. Percorso Post-Lettura (Esercizi in Ordine)`: scaletta numerata `1 -> 2 -> 3 -> 4` di cosa fare su carta appena finita la dispensa (esercizi guidati d'aula + tracce ufficiali da `01) Materiale/Soluzioni/`).
   - `## 3. Autoverifica (Livello 3/5)`: 3 controlli concreti a libro chiuso prima di passare al sottoblocco successivo.
3. **Copertura (`03) Dispense/Typst/coverage.json`):** registra la dispensa in `dispense.<file>.typ` con `required_teoria`, `sofia_pages`, `docsity_pages`, `min_figures` pari al numero effettivo di figure Livello 1–2 e `sezioni_con_analogia` con il numero di ogni capitolo o paragrafo che introduce un concetto (es. `["1", "2.1", "2.2"]`; dichiara il paragrafo `==`, non il capitolo, quando il capitolo contiene più concetti): `check_links.py --dispensa` verifica la presenza di `#intuizione[...]` (o `#analogia-box` nelle dispense precedenti) e i link `required_teoria` nella Scheda Operativa `packs/`.
*Done when:* `.typ`, Scheda Operativa `.md` e `coverage.json` sono salvati e ogni concetto del Manifesto compare in `sezioni_con_analogia`.

### Fase 4 — Compilazione, Gate Automatici & Rendering PNG (Comando Unico)
```bash
typst compile --root "03) Dispense" "03) Dispense/Typst/<file>.typ" "03) Dispense/<file>.pdf" && \
python3 -B "02) Tools/check_links.py" --dispensa "03) Dispense/Typst/<file>.typ" && \
python3 -B "02) Tools/check_links.py" "03) Dispense/packs/<file>.md" && \
python3 -B "02) Tools/check_layout.py" "03) Dispense/<file>.pdf" --profile handout && \
python3 -B "02) Tools/render_page.py" "03) Dispense/<file>.pdf" --all-pages
```
*Done when:* l'intera catena termina con `exit 0` (`PASS` su link, pulizia testo, layout Butterick/WCAG e PNG renderizzati).

### Fase 5 — Review Finale Indipendente (Subagente `research`, tier `Brain`)
L'agente principale **non carica** tutte le PNG finali nel proprio contesto: delega l'ispezione completa a 1 subagente `research` (tier `Brain`, il modello di ragionamento più forte: le omissioni di contenuto sono un giudizio) con checklist binaria `PASS/FAIL`:
- **(a) Copertura & Solo Monofase:** 100% di `teoria-XX` + esercizi `Sofia Gregorio` + `Docsity`, zero trifase.
- **(b) Griglia Figure, Commento Attivo & Zero Immaginazione:** tutte le figure Livello 1–2 del Manifesto sono presenti, nitide e argomentate nel testo accanto; ogni esempio/esercizio svolto ha il proprio schema visivo (nessun circuito lasciato all'immaginazione).
- **(b2) Un'analogia per concetto:** confronta l'elenco concetti del Manifesto con `sezioni_con_analogia` e con la dispensa, concetto per concetto: ogni bipolo o collegamento nuovo ha la propria analogia, fisicamente corretta e comprensibile a livello `1/5`; segnala i concetti assenti da `sezioni_con_analogia`.
- **(c) Accessibilità `1/5`, Matematica, Pulizia Manuale & Scheda Operativa:** spiegazioni semplici e complete per livello `1/5` (zero salti logici o gergo non spiegato), conti coerenti con `solve_circuit.py`/SymPy, zero citazioni pagine/PDF nel PDF e nessuna sezione `= Bibliografia`, prompt audio NotebookLM `<= 5000` caratteri (struttura in 4 parti e regole di pronuncia di `01-prompt-audio-notebooklm.md`) e prompt quiz NotebookLM presente e coerente con `08-prompt-quiz-notebooklm.md` (`30` domande anti-bias, sola dispensa spuntata).
- **(d) Ispezione Visiva PNG (`p1..pN`):** ogni capitolo `=` (dal `2.` in poi) inizia su pagina nuova, nessun punto elenco con testo di continuazione non rientrato, nessuna pagina tagliata, nessuna formula fuori margine, nessun pedice mozzato nelle figure, nessuna `#coppia-figure` con altezze visibilmente diverse e nessun vuoto bianco più alto di circa un terzo di pagina accanto o sotto una figura.

Se emergono `FAIL`, l'agente principale apre solo le pagine segnalate, applica i fix (massimo 2 round) e riesegue la Fase 4.

**Segnalazione obbligatoria in chat (vale per ogni agente che usa questa skill, Claude Code o Antigravity):** al termine della review, l'agente principale elenca in chat **tutti** i problemi e le migliorie emersi, in una tabella `# | Pagina/sezione | Problema o miglioria | Proposta | Pro | Contro | Stato`.
- **Difetti oggettivi** (gate `FAIL`, errore numerico, figura tagliata o illeggibile, capitolo che non parte su pagina nuova): si correggono subito e si riportano in tabella con stato `corretto`, così lo studente sa cosa è cambiato.
- **Migliorie e scelte discrezionali** (contenuti da aggiungere o togliere, cambi di layout, figure in più, esempi diversi, tono): **non** si applicano in autonomia; si riportano con stato `da decidere` e si attende la scelta dello studente.
- Prima di compilare la tabella leggi la sezione `Decisioni sulle Dispense` di [`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md) e non riproporre migliorie già rifiutate; dopo la risposta dello studente registra lì ogni decisione (accettata o rifiutata) con data e motivo.
*Done when:* tutti i punti `(a)–(d)` (incluso `(b2)`) sono `PASS`, la Fase 4 termina con `exit 0` e la tabella di segnalazione è stata mostrata in chat.
