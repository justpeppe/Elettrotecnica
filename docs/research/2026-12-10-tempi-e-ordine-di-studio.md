# Tempi e ordine di studio: cosa dice la ricerca

Data: 2026-12-10. Ricerca bibliografica per pianificare lo studio di Elettrotecnica (esame a ~5 settimane, studio serale dopo il lavoro).

Legenda: `Verified: 2026-12-10` = ho aperto la pagina o il PDF e controllato il numero riportato. `unverified` = il dato viene da risultati di ricerca, fonti secondarie o memoria e non l'ho controllato sulla fonte. Le frasi marcate **Inferenza** sono deduzioni mie, non dati.

## Domanda

1. Quanto si legge velocemente un testo tecnico-scientifico con formule (parole/min, pagine/ora)? Quanto rallentano le equazioni?
2. Quanto tempo serve a un principiante e a un esperto per risolvere un problema di circuiti o di fisica? Quale rapporto novizio/esperto?
3. Conviene partire dagli esercizi o dalla teoria? (worked example, expertise reversal, productive failure, PS-I vs I-PS)
4. Ripetizione distanziata e retrieval practice: effetti e intervalli ottimali per un esame a ~5 settimane.
5. Studio serale dopo il lavoro: fatica cognitiva, durata efficace delle sessioni, planning fallacy.
6. Ascolto passivo (podcast) vs studio attivo per contenuti matematici.

## Risultati chiave

### 1. Velocità di lettura

| Dato | Fonte | URL | Stato |
|---|---|---|---|
| Lettura silenziosa di adulti in inglese: **238 parole/min (non-fiction)**, 260 (fiction); 190 studi, 18 573 partecipanti. Lettura ad alta voce: 183 parole/min. | Brysbaert M. (2019), *Journal of Memory and Language* 109, 104047 | https://doi.org/10.1016/j.jml.2019.104047 (PDF letto: https://www.gwern.net/doc/psychology/linguistics/2019-brysbaert.pdf) | Verified: 2026-12-10 |
| La meta-analisi esclude esplicitamente lo studio per memorizzare fatti: il valore 238 vale per la lettura di comprensione, **non per lo studio**. | Brysbaert (2019), criteri di inclusione | come sopra | Verified: 2026-12-10 |
| Le "marce" di lettura di Carver, citate da Brysbaert: **memorizzare ≈ 138 parole/min**, **imparare (per un test a scelta multipla) ≈ 200 parole/min**, lettura normale 300, skimming 450, scanning 650. Brysbaert critica il valore di 300 per la lettura normale (troppo alto). | Carver (1992), riportato in Brysbaert (2019) | come sopra | Verified: 2026-12-10 (come citazione in Brysbaert; la fonte originale di Carver è unverified) |
| Eye-tracking su formule: fissazioni più lunghe e meno numerose sulle formule che sul testo; ~240 ms per simbolo su espressioni algebriche. Studi piccoli, misurano fissazioni e non parole/min. | Andrà C. et al. (2013/2015), studio eye-tracking su rappresentazioni matematiche (PME) | https://jwilson.coe.uga.edu/EMAT7050/articles/ANDR%C3%81%20et%20al.2013..pdf | unverified |
| Studi qualitativi su come gli studenti leggono testi di matematica (Shepherd & van de Sande 2014, *J. Mathematical Behavior*; Inglis & Alcock 2012, *JRME*, eye-tracking sulle dimostrazioni). Nessun tasso in parole/min. | — | — | unverified |

**Dato stabile assente.** Non ho trovato nessuno studio che misuri in parole/min o pagine/ora la lettura di testo tecnico con equazioni, né un fattore di rallentamento "con formule vs senza". **Inferenza**: se si legge per imparare (≈138–200 parole/min secondo Carver) e una pagina A4 di dispensa ha ~300–400 parole più le formule, servono ~2–3 min per pagina solo di lettura. Il tempo per rifare i passaggi delle formule va stimato misurando le proprie sessioni, non da letteratura.

### 2. Tempo di risoluzione: novizio vs esperto

| Dato | Fonte | URL | Stato |
|---|---|---|---|
| Problemi di fisica multi-parte con tutor online (MasteringPhysics, MIT): mediana del tempo di completamento per i "real-time solvers" (~65% degli studenti) **16,9 ± 8,6 min per problema**; "quick responders" (~10%, probabilmente copiano) 1,4 ± 0,3 min; "delayed solvers" (~25%) 21,2 ± 5,8 ore (interrompono). Solo ~15% dei real-time solvers risponde a tutte le parti senza errori. | Warnakulasooriya R., Palazzo D.J., Pritchard D.E. (2007), *Journal of the Experimental Analysis of Behavior* 88, 103–113 | https://relate.mit.edu/wp-content/uploads/2012/02/CpWPP07TimeMITRasilJEAB.pdf | Verified: 2026-12-10 |
| Gli esperti di fisica dispongono di molta conoscenza indicizzata per pattern, che richiamano "in una frazione di secondo". L'abstract non dà un rapporto numerico di tempo. | Larkin J., McDermott J., Simon D.P., Simon H.A. (1980), *Science* 208, 1335–1342 | https://doi.org/10.1126/science.208.4450.1335 (abstract via Europe PMC, PMID 17775709) | Verified: 2026-12-10 (solo abstract) |
| "Gli esperti sono circa 4 volte più veloci dei novizi", attribuito a Simon & Simon (1978) e Larkin (1981). Studi con 1–2 esperti e 1 novizio. | Citazione secondaria in un paper della Cognitive Science Society | — | unverified |
| Esperti e novizi classificano i problemi in modo diverso: per principio fisico gli esperti, per caratteristiche superficiali i novizi. Lo studio non misura i tempi di soluzione. | Chi M.T.H., Feltovich P.J., Glaser R. (1981), *Cognitive Science* 5, 121–152 | https://doi.org/10.1207/s15516709cog0502_2 | unverified |
| Circuiti: studi think-aloud ed eye-tracking (Rosengrant et al. 2009; Streveler et al. ASEE 2011) descrivono differenze qualitative, ma nessuno riporta minuti per problema. | — | https://digitalcommons.usf.edu/fac_publications/2749 | unverified |

**Dato stabile assente.** Non esiste un rapporto novizio/esperto affidabile per esercizi di elettrotecnica. Il "4×" viene da studi su pochissimi soggetti ed è citato di seconda mano. L'unico numero con un campione grande è la mediana di ~17 min per un problema di fisica di base multi-parte, con suggerimenti online (studenti MIT del primo anno). **Inferenza**: un esercizio d'esame di elettrotecnica in regime sinusoidale (più passaggi, fasori, conti complessi) richiederà a un principiante una durata dello stesso ordine o maggiore. Meglio cronometrare 3–5 esercizi propri e usare quella mediana.

### 3. Ordine esercizi vs teoria

| Dato | Fonte | URL | Stato |
|---|---|---|---|
| Worked examples in matematica: **g = 0,48** (effetto medio). Gli esempi corretti funzionano meglio di quelli scorretti o misti. Effetto presente sia nell'acquisizione iniziale sia nella pratica. | Barbieri C.A., Miller-Cotto D., Clerjuste S.N., Chawla K. (2023), *Educational Psychology Review* 35, art. 11 | https://doi.org/10.1007/s10648-023-09745-1 | unverified (abstract non accessibile; numeri da riassunti) |
| Versione preliminare (poster) della stessa meta-analisi: 185 effect size, **g = 0,43** [IC 95% 0,31–0,55], I² = 94,5%. | Clerjuste, Chawla, Barbieri, Miller-Cotto (2022), poster University of Delaware | https://www.cehd.udel.edu/wp-content/uploads/2022/02/Worked-Examples-Meta-Poster_022722_SC.pdf | Verified: 2026-12-10 |
| Meta-analisi worked examples precedente (tesi di dottorato). | Crissman J.K. (2006), dissertazione | — | unverified (numeri non trovati) |
| Expertise reversal: 60 studi, 176 effect size, N = 5924. Per chi ha **poche conoscenze, l'istruzione con molto supporto rende di più: d = 0,505**. Per chi ha molte conoscenze conviene meno supporto: d = −0,428. L'effetto è asimmetrico: aiutare i novizi pesa più che togliere supporto agli esperti. L'effetto è più forte nell'istruzione universitaria. | Tetzlaff L., Simonsmeier B.A., Peters T., Brod G. (2025), *Learning and Instruction* 98, 102142 | https://doi.org/10.1016/j.learninstruc.2025.102142 | Verified: 2026-12-10 (abstract via OpenAlex) |
| Expertise reversal effect, review teorica originale. | Kalyuga S., Ayres P., Chandler P., Sweller J. (2003), *Educational Psychologist* 38(1), 23–31 | https://doi.org/10.1207/S15326985EP3801_4 | unverified |
| Productive failure / PS-I vs I-PS: 53 studi, 166 confronti, **g = 0,36** [0,20; 0,51] a favore di "prima il problema, poi la spiegazione". Con alta fedeltà ai principi del Productive Failure g = 0,37–0,58. Corretto per publication bias g = 0,87. Per i bambini (2ª–5ª elementare) e per le abilità generali vince invece I-PS. | Sinha T., Kapur M. (2021), *Review of Educational Research* 91(5), 761–798 | https://doi.org/10.3102/00346543211019105 | Verified: 2026-12-10 (abstract via OpenAlex) |
| PS-I funziona quando la fase di istruzione riprende e confronta le soluzioni tentate dagli studenti (contrasting cases). Meccanismi proposti: attivare le conoscenze pregresse e rendersi conto delle proprie lacune. | Loibl K., Roll I., Rummel N. (2017), *Educational Psychology Review* 29(4), 693–715 | https://doi.org/10.1007/s10648-016-9379-x | unverified |

**Cosa conviene a un principiante con poco tempo (Inferenza dalle fonti sopra).** Le due linee non si contraddicono del tutto. PS-I (Sinha & Kapur) dà vantaggi soprattutto sulla comprensione concettuale e sul transfer, ma solo se poi segue una spiegazione che riprende gli errori, e costa tempo. Per le procedure (metodo dei nodi, fasori, Thévenin) le evidenze su novizi indicano più supporto: worked examples con esempi corretti, poi esercizi da soli, riducendo gradualmente l'aiuto (expertise reversal). Compromesso pratico: per ogni argomento un tentativo breve (5–10 min) su un problema nuovo, poi teoria ed esempio svolto, poi esercizi in autonomia. Nessuno studio ha testato questa sequenza su studenti lavoratori con un vincolo di tempo.

### 4. Ripetizione distanziata e retrieval practice

| Dato | Fonte | URL | Stato |
|---|---|---|---|
| 1354 partecipanti, fatti da memorizzare (trivia). Con test finale a **35 giorni** l'intervallo ottimale tra prima sessione e ripasso era **11 giorni** per il richiamo libero (7 per il riconoscimento). Per 7/70/350 giorni: 1/21/21 giorni (richiamo). Guadagno del gap ottimale rispetto a gap zero: **+59% nel richiamo a 35 giorni** (d = 0,6). In media +64% richiamo (d = 1,1). Il gap ottimale è ~20% dell'intervallo al test per ritenzioni di qualche settimana, ~5% per un anno. Un gap troppo corto costa molto più di uno troppo lungo. | Cepeda N.J., Vul E., Rohrer D., Wixted J.T., Pashler H. (2008), *Psychological Science* 19(11), 1095–1102 | https://doi.org/10.1111/j.1467-9280.2008.02209.x (PDF: https://escholarship.org/uc/item/0kp5q19x) | Verified: 2026-12-10 |
| Practice testing e distributed practice sono le uniche due tecniche, su 10, con utilità "alta". Rilettura, evidenziazione e riassunto hanno utilità "bassa". | Dunlosky J., Rawson K.A., Marsh E.J., Nathan M.J., Willingham D.T. (2013), *Psychological Science in the Public Interest* 14(1), 4–58 | https://doi.org/10.1177/1529100612453266 | Verified: 2026-12-10 (abstract via Europe PMC) |
| I test di pratica battono la rilettura e tutte le altre condizioni di controllo. Valori riportati in letteratura: g ≈ 0,61 complessivo, ≈ 0,51 contro la rilettura (un'altra fonte secondaria riporta 0,70). | Adesope O.O., Trevisan D.A., Sundararajan N. (2017), *Review of Educational Research* 87(3), 659–701 | https://doi.org/10.3102/0034654316689306 | Verified: 2026-12-10 per l'abstract (senza numeri); **unverified** per i valori di g |
| Quiz in classe reali: 222 studi, N = 48 478, **g = 0,499**. L'effetto dipende da feedback correttivo, numero di ripetizioni e coerenza tra quiz ed esame. | Yang C., Luo L., Vadillo M.A., Yu R., Shanks D.R. (2021), *Psychological Bulletin* 147(4), 399–435 | https://doi.org/10.1037/bul0000309 | Verified: 2026-12-10 (abstract via OpenAlex; autori unverified) |
| Testing vs restudy: i test di richiamo danno benefici maggiori dei test di riconoscimento. | Rowland C.A. (2014), *Psychological Bulletin* 140(6), 1432–1463 | https://doi.org/10.1037/a0037559 | Verified: 2026-12-10 (abstract senza numeri; g ≈ 0,50 unverified) |
| Corso di calcolo: distribuire i problemi di uno stesso obiettivo su 3 quiz invece che su 1 abbassa il punteggio nei quiz ma alza quello al test di fine semestre ("difficoltà desiderabile"). | "Spaced Retrieval Practice Imposes Desirable Difficulty in Calculus Learning" (2022), *Educational Psychology Review* | https://doi.org/10.1007/s10648-022-09677-2 | Verified: 2026-12-10 (abstract; autori unverified) |

**Inferenza per un esame a ~5 settimane.** Cepeda indica ~1–1,5 settimane tra il primo studio di un argomento e il suo ripasso con richiamo. È un ordine di grandezza: lo studio riguarda fatti da memorizzare, non problemi di circuiti. Il ripasso dovrebbe essere un esercizio o una domanda svolti a libro chiuso, non una rilettura. Il calo di prestazione nei ripassi distanziati è atteso e non vuol dire che il metodo non funziona.

### 5. Studio serale, fatica e pianificazione

| Dato | Fonte | URL | Stato |
|---|---|---|---|
| Replica multi-lab preregistrata dell'ego depletion (23 laboratori, N = 2141): **d = 0,04** [−0,07; 0,15], cioè effetto quasi nullo. Contro d = 0,62 della meta-analisi precedente. La "forza di volontà che si esaurisce" non è un'evidenza solida. | Hagger M.S., Chatzisarantis N.L.D. et al. (2016), *Perspectives on Psychological Science* 11(4), 546–573 | https://doi.org/10.1177/1745691616652873 | unverified (solo risultati di ricerca) |
| Dopo una giornata di lavoro cognitivo intenso (~6 h) aumenta il glutammato nella corteccia prefrontale laterale e le scelte diventano più impulsive. | Wiehler A., Branzoli F., Adanyeguh I., Mochel F., Pessiglione M. (2022), *Current Biology* 32 | https://doi.org/10.1016/j.cub.2022.07.010 | unverified (titolo e DOI verificati, dettagli no) |
| Studio reale, 87 studenti universitari. Pause fisse **24 min di studio + 6 min di pausa** (Pomodoro) o 12 + 3 contro pause autogestite. Con le pause autogestite: sessioni e pause più lunghe, più fatica e distrazione, meno concentrazione e motivazione. Nessuna differenza nello sforzo mentale né nei compiti completati, quindi con le pause fisse si fa lo stesso lavoro in meno tempo. | Biwer F., Wiradhany W., oude Egbrink M.G.A., de Bruin A.B.H. (2023), *British Journal of Educational Psychology* 93(S2), 353–367 | https://doi.org/10.1111/bjep.12593 | Verified: 2026-12-10 (abstract via Europe PMC) |
| Studio successivo (Smits, Wenzel, de Bruin 2025): self-regulated, Pomodoro e Flowtime risultano senza differenze in produttività e fatica. | — | https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12292963/ | unverified |
| Imparare la sera, dormire, ripassare il mattino dopo (12 h di distanza) **dimezza le prove necessarie al riapprendimento** e migliora la ritenzione a 1 settimana e 6 mesi, rispetto a mattino e sera dello stesso giorno. N = 40, vocabolario straniero. | Mazza S. et al. (2016), *Psychological Science* 27(10) | https://doi.org/10.1177/0956797616659930 | Verified: 2026-12-10 (abstract via OpenAlex) |
| **Planning fallacy.** Tesi di laurea: tempo previsto **33,9 giorni**, tempo reale **55,5 giorni** (+64%). Solo il **29,7%** ha finito entro la propria stima. Nello scenario "tutto va bene" ha finito in tempo il 10,8%, nello scenario "tutto va male" il 48,7% (previsti 48,6 giorni: anche la stima pessimistica era troppo corta). Studio 2: completati in tempo il 37,1% dei progetti accademici e il 42,5% di quelli non accademici. In un sondaggio gli studenti dicevano di aver finito in ritardo il 68% dei progetti passati. Il bias sparisce quando si chiede di collegare la previsione alle esperienze passate (Studio 4). | Buehler R., Griffin D., Ross M. (1994), *Journal of Personality and Social Psychology* 67(3), 366–381 | https://doi.org/10.1037/0022-3514.67.3.366 (PDF letto: https://bear.warrington.ufl.edu/brenner/mar7588/Papers/buehler-et-al-1994.pdf) | Verified: 2026-12-10 |

**Dato stabile assente.** Non ho trovato evidenze solide su una "durata massima efficace" della sessione serale di studio dopo il lavoro, né studi controllati su studenti lavoratori. L'unico dato pratico su sessioni reali è il ciclo 24 + 6 min (o 12 + 3) di Biwer 2023, che non peggiora la produttività e riduce la fatica percepita. **Inferenza**: dato Buehler, conviene stimare i tempi sulla base delle proprie sessioni passate e aggiungere un margine di almeno il 50–60%.

### 6. Ascolto passivo vs studio attivo

| Dato | Fonte | URL | Stato |
|---|---|---|---|
| ICAP: l'apprendimento cresce passando da Passive (leggere o ascoltare) ad Active (sottolineare) a Constructive (spiegarsi, generare) a Interactive (costruire con un pari). Nello studio a 4 modalità (Menekse et al. 2013, scienza dei materiali) il guadagno cresce di **circa l'8–10% a ogni livello**. | Chi M.T.H., Wylie R. (2014), *Educational Psychologist* 49(4), 219–243 | https://doi.org/10.1080/00461520.2014.965823 (PDF: https://csi.asu.edu/wp-content/uploads/2018/01/ChiWylie2014ICAP.pdf) | Verified: 2026-12-10 |
| Lezioni attive vs lezioni frontali, nelle materie STEM: 225 studi. Punteggi d'esame **+0,47 DS** (circa +6%). Con la lezione frontale il rischio di bocciatura è 1,5 volte più alto (OR 1,95). | Freeman S. et al. (2014), *PNAS* 111(23), 8410–8415 | https://doi.org/10.1073/pnas.1319030111 | Verified: 2026-12-10 (abstract via Europe PMC) |
| Ascoltare vs leggere: 46 studi, N = 4687. **Nessuna differenza complessiva (g = 0,07, p = 0,23)**. La lettura vince quando chi legge controlla il ritmo (g = 0,13) e sulle domande inferenziali (g = 0,36). Nessuna differenza sulle domande letterali. | Clinton-Lisell V. et al. (2022), *Review of Educational Research* | https://doi.org/10.3102/00346543211060871 | Verified: 2026-12-10 (abstract via OpenAlex) |
| Leggere e ascoltare insieme vs leggere soltanto: piccolo vantaggio (g = 0,18) solo quando il ritmo è imposto dallo sperimentatore. Con lettura al proprio ritmo nessun effetto (g = 0,06). | Clinton-Lisell V. (2023), *Educational Research: Theory and Practice* 34(3), 133–155 | https://files.eric.ed.gov/fulltext/EJ1403866.pdf | Verified: 2026-12-10 |
| Lezioni in podcast: ritenzione scarsa in un contesto di classe. | Daniel D.B., Woody W.D. (2010), *Teaching of Psychology* | https://doi.org/10.1080/00986283.2010.488542 | unverified |

**Dato stabile assente.** Non ho trovato studi che confrontino podcast e studio attivo specificamente su contenuti matematici o circuitali. **Inferenza**: ICAP classifica l'ascolto di un podcast come "Passive". Per testi in prosa l'ascolto equivale grosso modo alla lettura, ma la lettura vince sulle inferenze e quando si va al proprio ritmo. Formule e schemi non si possono ascoltare. Il podcast può servire per ripassare concetti già studiati (tempi morti), non come sostituto di esercizi e richiamo.

## Lacune aperte

- **Velocità di lettura di testi STEM con formule**: nessun dato in parole/min o pagine/ora, nessun fattore di rallentamento validato. I valori di Carver (138/200 parole/min) sono vecchi e citati di seconda mano.
- **Rapporto di tempo novizio/esperto**: il "4×" (Simon & Simon 1978; Larkin 1981) è su pochissimi soggetti e non l'ho verificato. Nessun dato specifico per esercizi di elettrotecnica o circuit analysis.
- **Numeri di Adesope 2017, Barbieri 2023 (g = 0,48), Rowland 2014, Hagger 2016, Loibl 2017, Kalyuga 2003, Crissman 2006**: pagine dell'editore non accessibili. Valori da verificare sul full text.
- **Cepeda 2008** usa fatti da memorizzare. L'intervallo ottimale per abilità procedurali (risolvere circuiti) può essere diverso. Lo studio sul calcolo (2022) conferma la direzione dell'effetto, non l'intervallo.
- **Studio serale dopo il lavoro**: nessuna evidenza controllata su studenti lavoratori né sulla durata ottimale della sessione. La letteratura sull'ego depletion non regge alle repliche. Wiehler 2022 non è verificato nei dettagli.
- **Podcast e matematica**: nessun confronto diretto. Le conclusioni vengono da ICAP e dalle meta-analisi su prosa.
