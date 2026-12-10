# Scrivere schede di elettrotecnica senza stile "da AI"

Data: 2026-12-10. Convenzione: `Verified: 2026-12-10` = pagina o PDF aperti e letti in questa sessione. `unverified` = solo risultati di ricerca, citazioni di seconde fonti o conoscenza generale dell'autore del rapporto. Le soglie marcate "proposta" sono scelte di lavoro, non dati di letteratura.

## Domanda

Quali regole concrete e verificabili permettono di scrivere schede di studio (4-6 pagine, italiano, studente principiante che studia la sera) senza i segni tipici del testo generato da AI (etichette ripetute, titoli a effetto, simmetrie forzate, elenchi a tre)? In più: come si controlla una bozza con metodi deterministici (script) e probabilistici (LLM giudice, studente), e in quale flusso.

## Risultati chiave

### 1. Segnali tipici del testo generato da AI

Fonte: Wikipedia, "Signs of AI writing" (WikiProject AI Cleanup). https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing — Verified: 2026-12-10 (letti i caratteri 0-200000 di circa 248000; l'ultimo quinto non letto).

La pagina avverte che i segni sono indizi, non prove, e che detector e giudizio umano sono entrambi inaffidabili. Consiglia di correggere il problema di fondo (verificabilità, precisione), non solo di togliere la superficie.

| Categoria | Pattern (esempi dalla pagina) | Come evitarlo (dalla pagina, adattato) |
|---|---|---|
| Lessico | "delve", "crucial", "pivotal", "tapestry", "testament", "underscore", "intricate", "vibrant"; "Additionally" a inizio frase | Una parola sola è spesso casuale, molte insieme sono il segnale. Usare la parola comune e precisa. |
| Lessico/sintassi | Evitare la copula: "serves as", "stands as", "features", "boasts" al posto di "è" | Scrivere "è" / "sono" quando è vero. |
| Struttura | Regola del tre (triadi di aggettivi o elementi) | Elencare solo gli elementi che ci sono, quanti sono. |
| Struttura | Parallelismo negativo: "non solo X, ma Y", "Y anziché X", spesso per correggere un errore che nessuno aveva | Dire direttamente Y. |
| Tono | Importanza gonfiata ("un momento cruciale", "getta le basi"); analisi superficiale con coda in -ing ("evidenziando l'importanza di...") | Sostituire con un fatto specifico. |
| Tono | Attribuzioni vaghe ("gli esperti sostengono"); collegamenti vaghi ("in relazione a") | Nominare la fonte o la relazione esatta. |
| Tono | Output positivo e prolisso per default; sezioni formulaiche "nonostante le sfide...", "prospettive future" | Niente chiusure ottimistiche generiche. |
| Formattazione | Titoli in Title Case; molti titoli di livello 1; elenchi con etichetta in grassetto seguita da due punti ("inline-header list"); grassetto eccessivo; emoji nei titoli | Titoli in minuscolo frasale; prosa dove non serve un elenco; grassetto raro. |
| Formattazione | Markdown residuo, citazioni rotte, parametri `utm_source=` | Controllare ogni riferimento. |
| Comunicazione residua | Frasi da chatbot lasciate nel testo, disclaimer, "è importante notare" | Cancellare. |

Nota: il trattino lungo (em dash) è ora indicato come segno datato. Tutti gli esempi sono inglesi; l'equivalente italiano è una traduzione di lavoro (vedi Lacune).

### 2. Linguaggio chiaro in italiano

Fonte primaria: "Guida alla redazione degli atti amministrativi. Regole e suggerimenti", a cura del gruppo di lavoro ITTIG-CNR e Accademia della Crusca, 2011 (copia ospitata da ASI). https://www.asi.it/wp-content/uploads/2020/03/guidaattiamministrativi.pdf — Verified: 2026-12-10 (testo estratto con pdftotext; letti preambolo e regole 1, 2, 3, 7, 9, 10, 12).

Regole verificate nel testo:
- Periodi brevi e chiari; frasi semplici; la principale prima delle subordinate, poche subordinate; evitare gli incisi (regola 2). La Guida non dà un numero di parole: ogni soglia numerica è una proposta.
- Ordine soggetto-verbo-oggetto diretto-oggetto indiretto; non inserire elementi tra soggetto e verbo o tra ausiliare e verbo (regola 2).
- Non perseguire eleganza o sinteticità a scapito di completezza; evitare però lo stile telegrafico che nasconde i nessi logici (regola 1).
- Esplicitare i nessi logici con congiunzioni o avverbi; preferire frasi esplicite a implicite, specie evitando il gerundio (regola 3).
- Preferire le frasi affermative alle negative, evitare la doppia negazione (regola 7).
- Evitare la nominalizzazione: esempio dato "Il pagamento si effettua allo sportello" diventa "Si paga allo sportello"; evitare perifrasi tipo "apporre la firma" per "firmare" (regola 9).
- Forma attiva quando possibile; passivo e impersonale solo se l'agente non si può o non serve esplicitare (regola 10).
- Parole del vocabolario di base (da 7.000 a 10.000 parole secondo la Guida); parole concrete invece di astratte e lunghe ("problema", non "problematica") (regola 12).
- Principi di testo: chiarezza, precisione, coerenza, semplicità, economia (niente ridondanze); i principi possono entrare in conflitto e va cercato l'equilibrio (preambolo). I tecnicismi inevitabili si spiegano con sinonimi o esempi.

Altre fonti:
- Gulpease: Lucisano P., Piemontese M.E. (1988), "GULPEASE: una formula per la predizione della difficoltà dei testi in lingua italiana", Scuola e città, 39(3), 110-124. Riferimento letto su https://it.wikipedia.org/wiki/Indice_Gulpease — Verified: 2026-12-10 (la fonte primaria cartacea non è stata aperta).
- De Mauro T., Chiari I. (2016), Nuovo vocabolario di base: circa 7.000 lessemi. https://internazionale.it/opinione/tullio-de-mauro/2016/12/23/il-nuovo-vocabolario-di-base-della-lingua-italiana — unverified (solo risultato di ricerca; il link al PDF non è stato aperto).
- Piemontese M.E., "Capire e farsi capire" (Tecnodid, 1997); Cortelazzo-Pellegrino "Guida alla scrittura istituzionale" (Laterza, 2003): non trovati online in forma leggibile — unverified. La Guida del 2011 sopra ne riprende l'impianto, ma non l'ho verificato.

### 3. Esempi svolti e problem solving

- Mayer, principi coherence (togliere materiale estraneo), signaling (evidenziare le parole essenziali), segmenting (presentazione a segmenti), personalization (stile conversazionale invece che formale; studio originale Mayer, Fennell, Farmer, Campbell 2004, J. Educ. Psychol. 96, 389-395). Fonti: riepiloghi universitari, es. https://medicine.nus.edu.sg/medixperience/scholarly-article/mayers-12-principles-of-multimedia-instruction/ — unverified (visti solo in risultati di ricerca; PDF UNH non leggibile dallo strumento). Nota: i principi sono stati testati soprattutto con lezioni multimediali, non con schede di testo; l'estensione è un'inferenza.
- Subgoal labels: Catrambone (1998) mostra che esempi con etichette di sotto-obiettivo migliorano il transfer in statistica — unverified (descritto da lavori successivi, articolo non aperto). Margulieux & Catrambone (2016), Learning and Instruction 42, 58-71, DOI 10.1016/j.learninstruc.2015.12.002: etichette nel testo e nell'esempio migliorano la soluzione di problemi nuovi in programmazione; gli effetti non sono additivi; Margulieux, Catrambone & Schaeffer (2018) hanno risultati misti in chimica e statistica (additivo in chimica, nullo in statistica) — unverified (abstract da ricerca).
- Fading: Renkl & Atkinson; esempio completo, poi passi tolti uno alla volta, backward fading (si toglie prima l'ultimo passo) o forward; il confronto tra le due varianti non è chiuso e dipende dal feedback — unverified (excerpt di ricerca).

Distinzione operativa etichetta utile / rumore (sintesi mia, ancorata ai risultati sopra; vedi Lacune):
- Utile: l'etichetta dice un sotto-obiettivo specifico del problema ("trovare la resistenza equivalente vista dal generatore"), compare una volta per sotto-obiettivo, e lo studente la riusa in un secondo esempio con numeri diversi.
- Rumore: etichetta generica e identica in ogni scheda ("Passo 1", "Regola.", "Intuizione.") che non porta informazione sul contenuto; o etichetta su un passo ovvio di una riga.

### 4. Come scrivono i buoni libri di testo di circuiti

Non ho trovato guide di stile degli editori né aperto estratti dei testi (Hambley, Hayt, Perfetti). Dati parziali:
- Alexander-Sadiku: il sito del libro e un'appendice TU Delft che lo cita (Alexander & Sadiku, sez. 1.8) descrivono un metodo in sei passi, il primo "definire con cura il problema", il secondo "presentare tutto ciò che si sa"; i testi hanno Practice Problem dopo ogni esempio. https://highered.mheducation.com/sites/0073380571/student_view0 — unverified (snippet di ricerca).
- Struttura tipica che ricavo dalla mia conoscenza generale e che NON è verificata: definizione in prosa con il simbolo, formula, esempio numerico con dati e incognita nominati, soluzione in prosa continua con equazioni numerate, problema di verifica con risultato finale. Tono: impersonale-didattico, "noi", frasi di 15-25 parole, un termine per concetto.

### 5. Analogie

- Modello TWA (Glynn): sei operazioni: introdurre il concetto bersaglio; rivedere il concetto analogo; individuare le caratteristiche rilevanti; mappare le somiglianze; indicare dove l'analogia si rompe; trarre conclusioni. Fonte: https://www.csun.edu/science/books/sourcebook/chapters/10-analogies/teaching-analogies.html — Verified: 2026-12-10. La pagina cita Glynn, Duit & Thiele (1995), in Glynn & Duit (a cura di), Learning science in the schools, pp. 247-273, Erlbaum. Esempio nella pagina: pulsar-faro, con mappatura riga per riga e limiti dichiarati (rotazione molto più veloce, onde radio invece di luce visibile).
- Le analogie confondono se "non ben scelte o applicate sistematicamente" (stessa pagina, Verified: 2026-12-10).
- Duit (1991), Science Education 75, 649-672: secondo la rassegna di Orgill e Bodner, oltre metà delle analogie nei libri di testo non è spiegata — unverified (seconda fonte vista in ricerca; Duit non aperto).
- Gentner (structure mapping): non cercato né aperto — unverified. La regola "mappare relazioni, non solo aspetti superficiali" resta quindi una inferenza.

## Metodi di giudizio

### A) Deterministici (script)

Soglie: sempre "proposta", da tarare su 3-4 schede che lo studente ha giudicato buone. Prima del calcolo togliere formule (`$...$`, blocchi display), codice e tabelle.

| Metrica | Formula | Soglia proposta | Fonte |
|---|---|---|---|
| Indice Gulpease | G = 89 + (300 × S − 10 × L) / P, con S frasi, L lettere, P parole; scala 0-100 | Obiettivo G >= 50 sul solo testo (esclusa matematica); sotto 40 = rivedere. Soglie della fonte: sotto 80 difficile per licenza elementare, sotto 60 per licenza media, sotto 40 per diploma superiore | Lucisano & Piemontese 1988, letto su it.wikipedia (Verified: 2026-12-10). Nota: la formula della pagina è resa in modo ambiguo; la forma 89 + (300S − 10L)/P è quella standard e coerente con l'intervallo 0-100, ma verificare sul testo del 1988 |
| Lunghezza media frasi | parole totali / frasi | <= 20 parole | proposta; la Guida 2011 chiede solo "periodi brevi" (Verified) |
| Lunghezza massima | max parole per frase | <= 35 parole; segnalare ogni frase oltre | proposta |
| Frasi con gerundio | conteggio di parole in -ando/-endo | <= 1 ogni 10 frasi | Guida 2011, regola 3 (Verified) per il principio; soglia proposta |
| Frasi con "si" passivante o participio passato + "da" | conteggio | segnalare, non vietare | Guida 2011, regola 10 (Verified); soglia proposta |
| % parole del Vocabolario di base | parole comuni (lemmatizzate) nel NVdB / parole totali, dopo aver escluso una lista bianca di termini tecnici di elettrotecnica | >= 85% sulle parole non in lista bianca; ogni parola fuori NVdB e fuori lista bianca va rivista | NVdB: De Mauro & Chiari 2016, PDF alfabetico scaricabile dall'articolo di Internazionale (unverified: PDF non aperto); testo grezzo già estratto nel repository GitHub `pettarin/nvdb` (unverified). Soglia proposta. Servono lemmatizzatore (es. spaCy italiano) e attenzione alle forme flesse |
| Lista tic vietati (regex) | conteggio occorrenze | zero nelle schede finali, salvo giustificate | categorie da Wikipedia Signs of AI writing (Verified); versione italiana in Appendice, di mia traduzione |
| Etichette in grassetto ripetute | conta righe/paragrafi che iniziano con `**Etichetta**` o `Etichetta.` e raggruppa per testo identico | la stessa etichetta non più di 2 volte per scheda; nessun "Passo N" | Wikipedia (inline-header lists, Verified); soglia proposta |
| Titoli Title Case / con emoji / più H1 | regex sui titoli | zero | Wikipedia (Verified) |
| Rapporto testo/formule | caratteri di prosa / caratteri totali; più "formule display consecutive senza prosa in mezzo" | prosa >= 55% dei caratteri; non più di 3 formule display consecutive | proposta, nessuna fonte; è una metrica di allarme, non di qualità |
| Elenchi a tre | conteggio di elenchi o coordinazioni con esattamente 3 elementi | segnalare per revisione umana se > 40% degli elenchi della scheda ha 3 elementi | Wikipedia "rule of three" (Verified); soglia proposta |
| Negazioni | conteggio di "non solo ... ma", "anziché", doppie negazioni | zero doppie negazioni; parallelismo negativo <= 1 | Wikipedia (Verified) e Guida regola 7 (Verified); soglia proposta |
| Lunghezza scheda | pagine PDF | 4-6 | vincolo del progetto |

Limiti: una metrica a posto non prova che il testo sia buono (la stessa pagina Wikipedia avverte che togliere i pattern non risolve il problema sostanziale). Gulpease misura solo lunghezza di frasi e parole, non il carico concettuale.

### B) Probabilistici

- LLM come giudice con rubrica: Zheng et al. 2023, "Judging LLM-as-a-judge with MT-Bench and Chatbot Arena". https://arxiv.org/abs/2306.05685 — Verified: 2026-12-10 (abstract). Bias noti: di posizione, di verbosità, di auto-preferenza (preferisce risposte della propria famiglia di modelli); GPT-4 supera l'80% di accordo con gli umani, cioè lo stesso livello di accordo tra umani. Mitigazioni pratiche: scambiare l'ordine di due bozze e richiedere verdetto concorde; fissare il numero di parole; usare un modello diverso da quello che ha scritto.
- G-Eval: Liu et al. 2023. https://arxiv.org/abs/2303.16634 — Verified: 2026-12-10 (abstract). Chain-of-thought e compilazione di un modulo con criteri; correlazione di Spearman 0,514 con giudizi umani sulla sintesi con GPT-4; gli autori segnalano che i valutatori LLM possono favorire testi prodotti da LLM. Implicazione: per testi scritti da AI il giudice LLM è sistematicamente indulgente; il suo "va bene" vale poco, il suo "questo è un problema" vale di più.
- Revisione a freddo da un secondo modello: sessione nuova, senza storia, con la sola rubrica e la scheda; chiedere solo difetti con citazione della frase, non un voto. Motivo: attenuare l'auto-preferenza. Nessuna fonte specifica per questo schema; è una applicazione delle mitigazioni di Zheng et al. (Verified per i bias, schema proposto).
- Più bozze e scelta: generare 2-3 bozze con istruzioni diverse e far scegliere a un modello diverso, con ordine scambiato. Costo triplo; utile per l'apertura e per le analogie, non per tutta la scheda.
- Prova con lo studente (la più affidabile): 3-5 domande di comprensione per scheda, un "spiega con parole tue" su un passaggio, e una domanda secca "dove ti sei perso / quale frase ti suona da AI?". Annotare le risposte in `lacune.md` e `metodo-di-studio.md`.
- Rubrica per esempi svolti (0-2 per criterio, proposta basata su sezione 3): (1) i dati e l'incognita sono nominati prima di calcolare; (2) ogni sotto-obiettivo ha un'etichetta specifica del problema, non generica; (3) ogni passaggio algebrico è scritto, con unità; (4) la convenzione dei segni è dichiarata; (5) c'è un controllo del risultato (ordine di grandezza o verifica con altro metodo); (6) segue un secondo esempio con parte lasciata allo studente (fading).

### C) Domande di revisione (per revisore umano o LLM)

1. Togliendo questa frase, lo studente perde qualcosa che gli serve per risolvere l'esercizio?
2. Questa etichetta o questo titolo dice qualcosa di specifico di questa scheda, o starebbe bene in qualunque altra?
3. Questo elenco ha tre elementi perché ce ne sono tre, o perché suona bene?
4. Ogni "non X, ma Y" corregge un errore che lo studente farebbe davvero?
5. C'è una frase che promette un effetto ("basta capire una cosa") invece di dire la cosa?
6. Ogni termine tecnico è definito prima del primo uso e usato sempre con lo stesso nome?
7. Ogni formula ha subito intorno la frase che dice cosa rappresenta e in che unità?
8. Un passaggio algebrico è saltato? Lo studente può ricopiarlo riga per riga?
9. Chi compie l'azione in ogni frase? Se è omesso, serve davvero omettere?
10. Le etichette di sotto-obiettivo ricompaiono nel secondo esempio con gli stessi nomi?
11. L'analogia ha una mappatura esplicita (cosa corrisponde a cosa) e dice dove smette di valere?
12. Dopo l'esempio c'è qualcosa da fare in autonomia, con la soluzione in fondo?
13. Ogni affermazione su convenzioni, segni o formule rimanda a una pagina del materiale del corso?
14. Un lettore stanco, la sera, capisce il paragrafo alla prima lettura senza tornare indietro?
15. Ci sono frasi che compaiono solo per chiudere o riassumere il paragrafo appena letto?

### Flusso proposto in 7 fasi

| Fase | Attività | Natura |
|---|---|---|
| 1. Bozza | L'AI scrive la scheda dal materiale del corso, con le regole della checklist nel prompt | non deterministica |
| 2. Controlli script | Gulpease, frasi media/massima, % NVdB, lista tic, etichette ripetute, titoli, rapporto prosa/formule, pagine, `check_links.py` esistente | deterministica; esito = elenco di righe da correggere |
| 3. Verifica del contenuto | Circuiti con `solve_circuit.py` o SymPy; citazioni a pagina del materiale (già invarianti del repository) | deterministica |
| 4. Revisione a freddo | Secondo modello, sessione pulita, rubrica B + domande C; solo difetti con citazione; ordine delle bozze scambiato se ce n'è più di una | probabilistica; accettare solo i difetti che puntano a una frase precisa |
| 5. Correzioni | L'AI corregge; si rilanciano le fasi 2-3 (non basta togliere i tic, vedi Wikipedia) | mista |
| 6. Prova con lo studente | Lettura vera la sera; domande di comprensione, "spiega con parole tue", segnalazione delle frasi "da AI" | umana, probabilistica; è il giudizio finale |
| 7. Registro | Esito e regole nuove in `metodo-di-studio.md` e `lacune.md`; tarare le soglie della fase 2 sulle schede approvate | umana; rende le soglie meno arbitrarie |

## Checklist pratica (25 regole)

Tema degli esempi: circuiti. "No / sì" sono esempi miei di formulazione.

1. Una sola parola per concetto, sempre quella. No: "la tensione... la differenza di potenziale... il salto di tensione" per la stessa grandezza. Sì: "tensione" dall'inizio alla fine; "differenza di potenziale" una volta, in definizione.
2. Frase media <= 20 parole, massima <= 35 (proposta). No: una frase di 50 parole con tre incisi sulla legge di Kirchhoff. Sì: due frasi, la prima con la legge, la seconda con l'applicazione.
3. Principale prima, incisi fuori (Guida 2011). No: "La corrente, che nel nostro caso, come visto, è continua, attraversa R." Sì: "La corrente è continua e attraversa R."
4. Ordine soggetto-verbo-oggetto. No: "A maglia chiusa va sommata la tensione di ogni lato." Sì: "In una maglia chiusa si sommano le tensioni di ogni lato."
5. Forma attiva se l'agente serve. No: "La corrente viene calcolata dal metodo delle maglie." Sì: "Con il metodo delle maglie calcoliamo la corrente."
6. Verbo al posto del nome astratto (Guida 2011). No: "L'effettuazione della sostituzione della resistenza equivalente." Sì: "Sostituiamo le due resistenze con la loro equivalente."
7. Niente gerundio dove cambia il senso (Guida 2011). No: "Applicando la KVL otteniamo l'equazione." (causa o tempo?) Sì: "Dopo aver scritto la KVL, otteniamo l'equazione."
8. Affermativo, senza doppie negazioni. No: "Non è impossibile che la corrente non sia nulla." Sì: "La corrente è diversa da zero."
9. Parole comuni al posto di quelle ricercate. No: "Si evince che la grandezza risulta preponderante." Sì: "La corrente maggiore passa nel ramo senza resistenza."
10. Ogni termine tecnico definito alla prima comparsa, con simbolo e unità. No: "Calcoliamo la ammettenza." Sì: "L'ammettenza Y, in siemens (S), è l'inverso dell'impedenza: Y = 1/Z."
11. Si usa "è" quando è vero (Wikipedia). No: "La resistenza funge da elemento che costituisce l'ostacolo al passaggio." Sì: "La resistenza è l'ostacolo al passaggio di corrente."
12. Niente frasi sull'importanza. No: "La legge di Ohm è fondamentale per tutta l'elettrotecnica." Sì: "Con la legge di Ohm trovi la corrente quando conosci R e V."
13. Niente chiusure di effetto. No: "Sembra un groviglio, ma bastano tre idee." Sì: "Il circuito ha due maglie: scriviamo una KVL per ciascuna."
14. Elenchi con il numero vero di elementi. No: "semplice, rapido, efficace" per il metodo dei nodi. Sì: "Il metodo dei nodi dà un'equazione per ogni nodo, meno uno."
15. Niente "non solo X, ma Y" se nessuno pensava non-Y. No: "Il resistore non solo limita la corrente, ma anche dissipa potenza." Sì: "Il resistore dissipa la potenza P = R·I²."
16. Titoli che nominano l'argomento, in minuscolo frasale. No: "L'esercizio che vogliamo saper fare." Sì: "Calcolare la corrente in un circuito con due maglie."
17. Etichette solo se portano contenuto del problema, e mai la stessa più di due volte. No: "Passo 1. Passo 2. Passo 3." con corpo generico. Sì: "Resistenza equivalente vista dal generatore." / "Corrente nel ramo di R3."
18. Niente "Regola.", "Intuizione." come etichette fisse; si scrive la frase. No: "**Regola.** In serie la corrente è la stessa." Sì: "Se due resistori sono in serie, li attraversa la stessa corrente."
19. Grassetto solo per il termine in definizione, una volta. No: "**importante**: la **corrente** entra nel **nodo**." Sì: "Una **maglia** è un percorso chiuso che non passa due volte per lo stesso nodo."
20. Esempio svolto: dati e incognita prima del calcolo, poi ogni passaggio algebrico con unità. No: "Si ottiene I = 2 A." Sì: "Dati: V = 10 V, R1 = 2 ohm, R2 = 3 ohm. Incognita: I. I = V/(R1+R2) = 10/5 = 2 A."
21. Dopo l'esempio, uno con parte lasciata allo studente (fading). No: tre esempi interi dello stesso tipo. Sì: secondo esempio con numeri diversi e l'ultimo passaggio lasciato da fare, soluzione a fine scheda.
22. Convenzione di segno dichiarata prima delle equazioni. No: "V = R·I" senza dire nulla. Sì: "Con la convenzione dell'utilizzatore (la corrente entra dal morsetto positivo), V = R·I."
23. Ogni formula con la frase che dice cosa rappresenta, vicina. No: tre equazioni di fila. Sì: "La potenza assorbita è P = V·I; la sostituiamo nel bilancio del circuito."
24. Un'analogia solo con mappatura e limite. No: "La corrente è come l'acqua." Sì: "Come nel tubo l'acqua, la corrente è la stessa in ogni punto di un tratto in serie. L'analogia non vale per la tensione di un condensatore: l'acqua non ha un'energia che si accumula in quel modo." (scegliere analogie con limiti già dichiarati; vedi Lacune)
25. Un controllo del risultato alla fine. No: si chiude con il risultato. Sì: "Controllo: la somma delle potenze assorbite è uguale a quella erogata, 20 W."

## Lacune aperte

- Non aperte le fonti primarie di: Cortelazzo-Pellegrino 2003, Piemontese 1997, Lucisano-Piemontese 1988 (solo citata da it.wikipedia), De Mauro-Chiari 2016 (PDF), Catrambone 1998, Margulieux-Catrambone 2016 (full text), Renkl-Atkinson, Mayer 2021, Gentner 1983, Duit 1991, Glynn 1991, Alexander-Sadiku, Hambley, Hayt, Perfetti. I riepiloghi su Mayer, subgoal, fading, Duit e Alexander-Sadiku vengono da risultati di ricerca: unverified.
- La Wikipedia "Signs of AI writing" è in inglese: gli equivalenti italiani (lista tic della Appendice) sono mia traduzione, non validati su testi italiani generati. Serve un piccolo corpus di bozze rifiutate dallo studente per costruire la lista reale.
- Nessuna fonte per le soglie numeriche proposte (frase <= 20, Gulpease >= 50, NVdB >= 85%, prosa >= 55%). Vanno calibrate sulle schede che lo studente approva; la Guida 2011 non dà un numero di parole.
- Il rapporto sulle "subgoal labels" distingue utile e rumore con un criterio mio; la letteratura trovata mostra effetti non additivi e variabili per dominio (nullo in statistica), non vi è prova per testi di elettrotecnica.
- Struttura e tono dei libri di circuiti: solo conoscenza generale non verificata; manca un estratto di sezione e una guida di stile editoriale.
- L'efficacia di Mayer (personalization) è stata misurata su lezioni multimediali, non su schede scritte per adulti che lavorano.
- Il giudice LLM sovrastima testi scritti da LLM (G-Eval, Zheng et al., Verified); non so quanto un secondo modello di famiglia diversa corregga il bias per l'italiano tecnico.
- Gulpease: la resa della formula su it.wikipedia era ambigua; verificare con il testo del 1988 prima di fissare lo script.
- Wikipedia: ultimo quinto della pagina non letto (caratteri 200000-248617).

### Appendice: lista iniziale di tic italiani (traduzione di lavoro, non validata)

"è fondamentale / cruciale / essenziale", "gioca un ruolo chiave", "in un mondo in cui", "non solo ... ma anche", "va sottolineato / è importante notare che", "in sintesi / in conclusione" a fine paragrafo, "tuttavia" e "inoltre" a inizio di frasi consecutive, "viaggio", "panorama", "svelare", "approfondire", "sfruttare" in senso generico, "a 360 gradi", "bastano tre idee", "sembra ... ma", e il trattino lungo usato come pausa a effetto.
