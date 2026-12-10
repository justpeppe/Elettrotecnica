# Scienze dell'apprendimento per scrivere schede che insegnano

Data: 2026-12-10. Non ripete `2026-12-10-scrivere-schede-senza-stile-ai.md` (stile, Mayer in 1 riga, fading) né `2026-12-10-tempi-e-ordine-di-studio.md` (worked examples g = 0,48, expertise reversal d = 0,505, Cepeda, Dunlosky, ordine teoria/esercizi). Li richiamo solo con un rinvio.

**Come leggere le etichette.**
- `Verified: 2026-12-10` = ho letto il record della fonte (abstract su PubMed, OpenAlex o pagina dell'editore) in questa sessione. Per gli articoli a pagamento ho letto solo l'abstract, non il testo completo: i numeri non presenti nell'abstract restano `unverified`.
- `unverified` = numero o affermazione che conosco ma che non ho potuto aprire (Springer, Elsevier e Cambridge hanno bloccato il fetch, Semantic Scholar ha dato errore 429).

## Domanda

Quali risultati della ricerca (instructional design, neuroscienza, psicologia, tempi di apprendimento) possono diventare regole concrete per una scheda di 4-6 pagine che insegni a risolvere un tipo di esercizio di circuiti. Il lettore è un adulto principiante che studia 45-60 minuti la sera, con l'esame scritto tra circa 5 settimane. Prove solide, prove deboli e miti restano separati.

## Risultati chiave

### 1. Instructional design dei testi

**Prove solide (meta-analisi o repliche ampie)**

| Tecnica | Risultato | Fonte | Stato |
|---|---|---|---|
| Cognitive Load Theory, base teorica: memoria di lavoro limitata, memoria a lungo termine illimitata. Le raccomandazioni di design (togliere il superfluo, esempi svolti, fading) derivano da qui. | Sintesi teorica, nessun effect size unico | Sweller, van Merriënboer, Paas (2019), *Educational Psychology Review*, https://doi.org/10.1007/s10648-019-09465-5 | Verified: 2026-12-10 (abstract) |
| Esempi svolti e supporto elevato per chi parte da zero | g = 0,48 e d = 0,505 | Già nel rapporto sui tempi | non ripetuto |
| Effetto del test e recupero | Meta-analisi: test meglio di rilettura. Il vantaggio è maggiore con test di richiamo libero che con riconoscimento (effort). Il valore di g non è nell'abstract (ricordo circa 0,5: `unverified`). | Rowland (2014), *Psychological Bulletin*, https://doi.org/10.1037/a0037559 | Verified: 2026-12-10 (abstract, senza g) |
| Feedback | d = 0,48 su 435 studi. Eterogeneità forte: conta il contenuto informativo. Effetto maggiore su abilità cognitive e motorie che su motivazione. | Wisniewski, Zierer, Hattie (2020), *Frontiers in Psychology*, https://doi.org/10.3389/fpsyg.2019.03087 | Verified: 2026-12-10 |
| Generation effect (generare vs leggere) | 0,40 su 86 studi e 445 effect size. Materiale di laboratorio (parole, sinonimi). | Bertsch, Pesta, Wiscott, McDaniel (2007), *Memory & Cognition*, https://doi.org/10.3758/bf03193441 | Verified: 2026-12-10 |
| Interleaving | g = 0,42 in generale, g = 0,34 per compiti matematici. Per testi espositivi e parole non significativo, per parole g = -0,39 a favore del blocco. L'effetto è più forte quando le categorie si somigliano tra loro (serve discriminare). | Brunmair & Richter (2019), *Psychological Bulletin*, https://doi.org/10.1037/bul0000209 | Verified: 2026-12-10 |
| Autospiegazione indotta da prompt | g = 0,55 su 69 effect size (64 report). Questo è il dato della tesi di dottorato di Bisra (2020, Simon Fraser). L'articolo di rivista Bisra et al. (2018, *Educational Psychology Review*) ha numeri analoghi ma non l'ho aperto. | https://summit.sfu.ca (record OpenAlex, DOI assente) | Verified: 2026-12-10 per la tesi; articolo `unverified` |

**Prove intermedie o con riserve**

- **Principi di Mayer** (coherence, signaling, spatial contiguity, segmenting, pre-training, personalization). Sono effetti reali in laboratorio, ma le mediane citate cambiano da edizione a edizione. Una ricerca web (snippet, pagina non aperta) riporta: coherence 0,86, signaling 0,41 nel capitolo del 2014 e 0,70 in una sintesi successiva, spatial contiguity 1,10 nel capitolo del 2014. Per segmenting, pre-training e personalization non ho trovato valori. Tutto `unverified`.
  - Avvertenza sull'inflazione: una replica della meta-analisi sul modality effect ha dimezzato l'effetto (da d = 0,72 a d = 0,38, e a d = 0,20 correggendo il publication bias). Reinwein (2012), *Journal of Psycholinguistic Research*, https://doi.org/10.1007/s10936-011-9180-4. Verified: 2026-12-10. Prendi gli effetti di Mayer come direzione, non come grandezza.
  - Le prove vengono da lezioni brevi, studenti universitari e test immediati. Non da schede di 5 pagine per adulti.
- **Pretesting e prequestions.** Su un testo di lettura, rispondere (anche sbagliando) a domande prima di leggere migliora il post-test sugli stessi concetti rispetto allo studio più lungo. L'effetto resta anche contando solo gli item sbagliati al pretest. Richland, Kornell, Kao (2009), *Journal of Experimental Psychology: Applied*, https://doi.org/10.1037/a0016496. Verified: 2026-12-10 (abstract, senza effect size). La rassegna di Pan & Carpenter (2023), *Educational Psychology Review* 35, art. 97, https://doi.org/10.1007/s10648-023-09814-5 esiste e valuta memoria e transfer. Ho visto solo snippet di ricerca, quindi `unverified` su numeri e conclusioni. In aula i risultati sono misti (così riportato dagli stessi autori in un lavoro del 2021, https://doi.org/10.17605/osf.io/vh5pm, abstract letto, Verified: 2026-12-10).
- **Domande inserite nel testo (adjunct questions).** Hamaker (1986), *Review of Educational Research* 56(2), 212-242: forte effetto sulle domande ripetute nel test, più debole su quelle nuove. Le domande di ordine superiore generalizzano meglio delle domande fattuali. Da sintesi web, pagina non aperta: `unverified`. Conseguenza pratica: le domande nel testo devono variare i numeri o la struttura, altrimenti si allena il riconoscimento, non il metodo.
- **Concreteness fading** (dal concreto all'astratto in passaggi). Fyfe, McNeil, Son, Goldstone (2014), *Educational Psychology Review*, https://doi.org/10.1007/s10648-014-9249-3. Il record esiste (OpenAlex), contenuto e effect size `unverified`. In circuiti: caso numerico concreto, poi formula generale.
- **Fading di passi e completion problems** (Renkl, Atkinson): già nel rapporto sullo stile. Nessun numero verificato.
- **Elaborative interrogation** ("perché?"): Dunlosky et al. 2013 è già nel rapporto sui tempi (utilità "moderata"). Non riaperto.

**Prove deboli o assenti per il nostro caso:** personalization su adulti che studiano da soli; segmenting su testi cartacei; adjunct questions su procedure (Hamaker riguarda prosa).

### 2. Neuroscienza: utile e verificato, e limiti

**Utile e supportato**
- **Sonno e consolidamento.** Rassegna: lo slow-wave sleep riattiva e ridistribuisce memorie ippocampali verso la neocorteccia, il REM favorisce il consolidamento sinaptico. Diekelmann & Born (2010), *Nature Reviews Neuroscience*, https://doi.org/10.1038/nrn2762. Verified: 2026-12-10 (abstract).
  - Riserva: effetti meno robusti di quanto il racconto popolare faccia credere. In un esperimento con 56 adulti, il vantaggio del sonno sulla veglia c'era a 12 ore ma sparì a 24 ore (Zhang, Whitehurst, Mednick 2022, *Neurobiology of Learning and Memory*, https://doi.org/10.1016/j.nlm.2022.107621, Verified: 2026-12-10). Con poca conoscenza pregressa il vantaggio del sonno compare solo se si è allenato di più prima di dormire (Cordi, Schreiner, Rasch 2023, *Journal of Sleep Research*, https://doi.org/10.1111/jsr.13834, Verified: 2026-12-10). Conseguenza: una pratica sufficiente prima del sonno è una condizione, non un bonus automatico. I due studi usano coppie di parole, non procedure di circuito.
- **Curiosità e memoria.** In risonanza magnetica, la curiosità alta aumenta la memoria per le informazioni di interesse e per materiale incidentale, e attiva mesencefalo e nucleus accumbens (circuito dopaminergico). Test immediato e dopo un giorno. Gruber, Gelman, Ranganath (2014), *Neuron*, https://doi.org/10.1016/j.neuron.2014.08.060. Verified: 2026-12-10 (abstract; dimensione del campione `unverified`). Domande di curiosità su quiz di cultura generale, non su procedure.
- **Errore di predizione e test.** Collegamento plausibile con pretesting (sbagliare prima di leggere), ma nessuna fonte che ho aperto lo dimostra per testi di istruzione. Lo tratto come ipotesi, non come prova.
- **Ripetizione distanziata a livello neurale.** Ho trovato solo la conferma comportamentale (Cepeda, già nel rapporto sui tempi). Un meccanismo neurale specifico non è stato verificato: `unverified`.

**Cosa non si può dedurre dalla neuroscienza per scrivere un testo.** Howard-Jones (2014), *Nature Reviews Neuroscience*, https://doi.org/10.1038/nrn3817 (Verified: 2026-12-10) descrive un "divario" tra neuroscienza e istruzione che ha protetto le distorsioni dalla verifica. Non esiste un risultato di imaging che ti dica quanti paragrafi, quale ordine o quale lunghezza usare. Ogni scelta di design deve poggiare su esperimenti comportamentali di istruzione (retrieval, worked examples, ecc.). La neuroscienza può solo rendere plausibile un meccanismo (sonno, dopamina).

### 3. Metodi psicologici

| Metodo | Risultato | Fonte | Stato |
|---|---|---|---|
| Implementation intentions ("se X allora Y") | d ≈ 0,65 su ~94 studi; ricordo, ma non ho aperto l'abstract | Gollwitzer & Sheeran (2006), *Advances in Experimental Social Psychology* 38, https://doi.org/10.1016/S0065-2601(06)38002-1 | numero `unverified`; record esistente (OpenAlex) |
| MCII / WOOP | g = 0,336 su 21 studi (15.907 partecipanti). Con interventi guidati g = 0,465, con documenti scritti g = 0,277. Possibile bias di pubblicazione. | Wang, Wang, Gai (2021), *Frontiers in Psychology*, https://doi.org/10.3389/fpsyg.2021.565202 | Verified: 2026-12-10 |
| Scrittura espressiva prima dell'esame | Due esperimenti di laboratorio e due di campo: migliora il punteggio, soprattutto per chi ha ansia da test. Esiste un erratum (Science 2014;344:151). Non ho trovato né una meta-analisi né una replica fallita specifica; le repliche esistono ma non ho letto i risultati. | Ramirez & Beilock (2011), *Science*, https://doi.org/10.1126/science.1199427 | Verified: 2026-12-10 (abstract). Replicazioni `unverified`. |
| Growth mindset | Effetti deboli. Sisk 2018: due meta-analisi (k = 273, N = 365.915 e k = 43, N = 57.155), "effetti deboli", benefici possibili per bassi redditi o studenti a rischio. Burnette 2023: d = 0,14 sul rendimento nei sottogruppi mirati con alta fedeltà (IC 95% 0,06-0,22; intervallo di predizione da -0,08 a 0,35). | Sisk et al. (2018), *Psychological Science*, https://doi.org/10.1177/0956797617739704; Burnette et al. (2023), *Psychological Bulletin*, https://doi.org/10.1037/bul0000368 | Verified: 2026-12-10 |
| Dibattito sul mindset | Tipton et al. 2023 sostengono che un'analisi attenta all'eterogeneità conferma un effetto significativo nei gruppi a rischio; è un commento ai due articoli. | https://doi.org/10.1037/bul0000384 | Verified: 2026-12-10 |
| Utility value | Un esperimento randomizzato in classe: collegare la materia alla propria vita ha aumentato interesse e voti solo per gli studenti con bassa aspettativa di successo. | Hulleman & Harackiewicz (2009), *Science*, https://doi.org/10.1126/science.1177067 | Verified: 2026-12-10 (abstract) |
| Pause brevi | Micro-pause: vigore d = 0,36, fatica d = 0,35, performance non significativa (d = 0,16, p = 0,116, k = 15). Pause più lunghe aiutano di più. Nessuna prova specifica sul metodo Pomodoro. | Albulescu et al. (2022), *PLOS ONE*, https://doi.org/10.1371/journal.pone.0272460 | Verified: 2026-12-10 |
| Metacognizione e rilettura | La rilettura è la strategia dichiarata da molti studenti (survey, Karpicke, Butler, Roediger 2009, *Memory* 17, https://doi.org/10.1080/09658210802647009: `unverified`, ricordo ~55% rilettura vs ~11% autotest). Kuhbandner & Emmerdinger (2019) mostrano che "restudy" copre pratiche diverse e che molti studenti passano al test a fine apprendimento: la conclusione "gli studenti preferiscono rileggere" va ridimensionata. | https://doi.org/10.1080/09658211.2019.1610177 | Verified: 2026-12-10 (abstract) |
| Autoefficacia e piccoli successi | Bandura (1977, *Psychological Review*): le esperienze di padronanza sono la fonte più forte. Non ho aperto nessuna fonte e non ho effect size verificati. | — | `unverified` |
| Desirable difficulties (Bjork) | Concetto teorico (spacing, interleaving, test). Gli effetti concreti stanno nelle meta-analisi sopra; non ho una fonte primaria a sé. | — | `unverified` come claim autonomo |

**Distinzione:** le intenzioni di implementazione e MCII aiutano a iniziare e a persistere, non a capire meglio. Sono utili per la serata, non per il testo.

### 4. Accelerare

- Nessuna fonte aperta mostra una tecnica che riduca di un ordine di grandezza il tempo per imparare a risolvere problemi. Le tecniche con evidenza solida valgono circa 0,3-0,5 deviazioni standard ciascuna (feedback 0,48; generation 0,40; interleaving matematica 0,34; test vs rilettura, esempi svolti già nel rapporto sui tempi) e **non si sommano linearmente**. Il guadagno è in "più apprendimento per ora", spesso non misurato come "ore risparmiate": questo è un'inferenza mia.
- Il tutoring individuale ha d ≈ 0,37 (Nickow et al. 2020) e la "2 sigma" di Bloom (1984) è sovrastimata: da un'indagine rapida non ho aperto né l'una né l'altra fonte: `unverified`.
- **Marketing:**
  - Speed reading. Rayner et al. (2016), *Psychological Science in the Public Interest*, https://doi.org/10.1177/1529100615623267 (Verified: 2026-12-10): c'è un compromesso velocità-accuratezza. È improbabile raddoppiare o triplicare la velocità (da ~250 a 500-750 parole al minuto) con la stessa comprensione. Skimming dà comprensione moderata. Si legge più in fretta solo diventando più competenti in lingua.
  - Brain training. Simons et al. (2016), *Psychological Science in the Public Interest*, https://doi.org/10.1177/1529100616661983 (Verified: 2026-12-10, abstract troncato): rassegna dei lavori citati dalle aziende di brain training; la conclusione completa non l'ho letta. Sala & Gobet (2017), *Current Directions in Psychological Science*, https://doi.org/10.1177/0963721417712760 (Verified: 2026-12-10): l'effetto è inversamente legato alla qualità del disegno; il transfer lontano si verifica di rado.
- Per la velocità di lettura e il tempo di soluzione novizio/esperto: vedi rapporto sui tempi.

## Miti da evitare

1. **Stili di apprendimento (VAK).** Pashler, McDaniel, Rohrer, Bjork (2008), https://doi.org/10.1111/j.1539-6053.2009.01038.x (Verified: 2026-12-10, abstract troncato): per validare serve un disegno con assegnazione casuale e interazione stile-metodo sul test comune. Gli autori concludono che le prove a favore sono insufficienti (la parte finale dell'abstract non l'ho letta: `unverified` sulla formulazione esatta).
2. **Neuromiti in generale.** Dekker et al. (2012), https://doi.org/10.3389/fpsyg.2012.00429 (Verified: 2026-12-10): 242 insegnanti, credevano in media il 49% dei neuromiti, soprattutto quelli legati a programmi commerciali. Più conoscenze generali sul cervello non proteggono. Cervello destro/sinistro e "usiamo il 10% del cervello": rientrano in questa categoria, ma il dettaglio per singolo mito non è nell'abstract (`unverified`).
3. **Speed reading e brain training** (sezione 4).
4. **"Il growth mindset da solo basta."** Effetto d = 0,14 nei sottogruppi mirati (Burnette 2023).
5. **"Rileggere funziona perché si sente più facile."** Rowland 2014 e Dunlosky (rapporto sui tempi): il test batte la rilettura. La sensazione di fluidità non è un indicatore di apprendimento.
6. **"Dormire sistema tutto."** Le prove sul sonno sono condizionate (Zhang 2022; Cordi 2023).
7. **Dedurre il design di un testo da una mappa cerebrale.** Vedi limiti in sezione 2.

## Regole per scrivere una scheda che insegna

Verifica **D** = deterministica (script), **G** = giudizio. Le regole 2-4 (esempio, passi etichettati, supporto per principianti) sono già nel rapporto sullo stile e non le ripeto.

1. **Un solo tipo di esercizio per scheda, un solo obiettivo dichiarato ("alla fine sai fare X"), niente aggiunte fuori tema.**
   - Fonte: coherence (Mayer, mediana 0,86, `unverified`); CLT (Sweller 2019).
   - Verifica: D (un titolo "Obiettivo", paragrafi non collegati all'obiettivo segnalati a mano) + G.
2. **Prequestions in apertura: 2-3 domande sul tipo di esercizio, da provare (anche sbagliando) prima di leggere. Max 3 minuti. Metti la risposta alla fine della scheda.**
   - Fonte: Richland 2009 (Verified, senza effect size); Pan & Carpenter 2023 (`unverified`). In aula i risultati sono misti.
   - Verifica: D (blocco "Prima di leggere" presente, 2-3 domande, risposte nella parte finale).
3. **Dopo ogni segmento di circa 10 minuti un mini-controllo con numeri o topologia diversi da quelli dell'esempio, non una ripetizione.**
   - Fonte: Hamaker 1986 (effetto più forte sulle domande ripetute: `unverified`); Rowland 2014 (Verified).
   - Verifica: D (una domanda ogni segmento; confronto automatico dei numeri tra esempio e controllo) + G (stessa struttura, dati diversi).
4. **Due prompt di autospiegazione per esempio ("perché questo passo e non un altro?"), con risposta modello a fine scheda.**
   - Fonte: g = 0,55 (Bisra 2020, tesi, Verified; articolo `unverified`).
   - Verifica: D (conteggio prompt) + G.
5. **Esercizi a completamento: lo studente scrive il passo finale o il numero finale; poi uno quasi completo; poi uno libero. Sequenza esempio, completion, libero.**
   - Fonte: generation 0,40 (Bertsch 2007, parole); fading di Renkl & Atkinson (`unverified`).
   - Verifica: D (ordine dei blocchi e presenza di slot da completare).
6. **Schema e dati vicini: etichette, valori e formule nel disegno o accanto, non in un paragrafo lontano. Evidenzia con grassetto solo la parola o il valore decisivo.**
   - Fonte: spatial contiguity (mediana 1,10) e signaling (0,41-0,70): `unverified`; effetti di Mayer probabilmente gonfiati (Reinwein 2012).
   - Verifica: G (parziale D: ogni "Figura N" è citata entro poche righe).
7. **Dal numerico al generale (concreteness fading): prima il circuito con valori numerici, poi la forma simbolica.**
   - Fonte: Fyfe et al. 2014 (`unverified` nei risultati).
   - Verifica: G.
8. **Una sezione "Come scegliere il metodo" con 3-4 mini-casi simili ma da risolvere con metodi diversi (nodi, maglie, Thevenin, sovrapposizione), senza svolgimento completo.**
   - Fonte: interleaving g = 0,34 in matematica (Brunmair 2019); l'effetto cresce quando le categorie sono simili. Prima si insegna a blocchi (nelle prime schede).
   - Verifica: D (sezione presente da scheda ≥ 3) + G.
9. **Soluzioni con passi numerati, controllo numerico e "errore tipico" con cosa correggere (non solo "sbagliato").**
   - Fonte: feedback d = 0,48, ma dipende dal contenuto informativo (Wisniewski 2020, Verified).
   - Verifica: D (ogni esercizio ha soluzione con passi, risultato e riga "errore tipico"; `solve_circuit.py` con `checks.passed == true`).
10. **Un esercizio iniziale facile e garantito, risolvibile in ≤ 10 minuti seguendo l'esempio, per produrre un piccolo successo reale.**
    - Fonte: Bandura (`unverified`); solo teoria, nessuna misura qui.
    - Verifica: G (test sul tempo: lo studente cronometra, vedi `misure-esercizi`).
11. **Una riga di utilità: "Questo tipo di esercizio compare nell'esame come ...", e lo studente scrive una frase su dove gli serve.**
    - Fonte: Hulleman & Harackiewicz 2009 (Verified; effetto solo per chi ha bassa aspettativa).
    - Verifica: D (riga presente) + G (collegamento reale a una domanda d'esame).
12. **Apri con un vuoto da colmare (un risultato che sembra assurdo, es. una tensione che "non torna") invece di una frase generica.**
    - Fonte: Gruber 2014 (Verified, ma su domande di cultura generale: prova debole per i testi tecnici).
    - Verifica: G. Non spendere più di 2 righe.
13. **Chiudi con un autotest a fogli coperti: "prima di guardare, scrivi da 0 a 100 quanto sei sicuro, poi confronta".**
    - Fonte: Rowland 2014 (test), Karpicke 2009 (`unverified` come numeri); la sensazione di fluidità non è affidabile.
    - Verifica: D (blocco con campo "fiducia %").
14. **Lunghezza: 4-6 pagine, circa 4-5 segmenti, nessuna sezione teorica senza esercizio attaccato.**
    - Fonte: segmenting (Mayer, `unverified`); CLT (Sweller 2019).
    - Verifica: D (`check_links.py`/`check_stile.py`: pagine e blocchi).
15. **Un "rimando a domani": ultimo blocco con 2 domande di richiamo dalla scheda precedente, perché la scheda successiva le riprenda a freddo.**
    - Fonte: test e spacing (Rowland 2014 Verified; Cepeda nel rapporto sui tempi).
    - Verifica: D (blocco con link alla scheda precedente).

## Regole per la serata di studio

1. **Intenzione "se-allora" scritta:** "Se sono le 21:00 e ho cenato, allora apro la scheda N sul tavolo." Aiuta ad iniziare, non a capire. d ≈ 0,65 (`unverified`).
2. **Prima di leggere, rispondi alle prequestions** senza guardare, poi leggi.
3. **Primi 5 minuti: richiamo a freddo** di ciò che ricordi della scheda di ieri, su foglio, poi controlla (Rowland 2014; spacing).
4. **Pausa di 5-10 minuti** tra i due segmenti, lontano dallo schermo. Aspettati effetto su fatica e vigore (d ≈ 0,35), non sul punteggio (Albulescu 2022). Non c'è evidenza specifica sul Pomodoro.
5. **Chiudi la serata con un esercizio attivo, non con una rilettura,** e poi dormi: non sacrificare il sonno (condizioni di sonno: Zhang 2022; Cordi 2023).
6. **MCII/WOOP una volta a settimana** su un ostacolo reale ("se arrivo stanco, allora faccio solo la sezione 1"). g = 0,28 se si fa da soli su carta (Wang 2021).
7. **Dopo ogni autotest, annota fiducia e risultato:** se la fiducia supera spesso il risultato, aumenta il richiamo e riduci la rilettura (vedi lacune sulla calibrazione).
8. **Il giorno dell'esame:** 10 minuti di scrittura sulle preoccupazioni subito prima (Ramirez & Beilock 2011, risultato originale con erratum 2014; replica `unverified`). È un'azione una tantum, non una routine di studio.

## Lacune aperte

- Non ho aperto: Gollwitzer & Sheeran 2006 (d), Pan & Carpenter 2023, Hamaker 1986, Fyfe 2014, Bisra et al. 2018 (articolo), Mayer & Fiorella 2014 (numeri), Karpicke et al. 2009, Bandura, Nickow 2020, Bloom 1984. Nessuno di questi numeri va usato in uno script o in una tabella senza prima aprire la pagina.
- Nessuna prova diretta su circuiti, adulti che lavorano, sessioni serali. Quasi tutto viene da studenti, in laboratorio, su parole o testi brevi. L'estrapolazione è mia.
- Manca una fonte per "ripetizione distanziata a livello neurale" e per "errore di predizione nell'istruzione". Non li ho trovati nei record letti.
- Rimane da cercare una meta-analisi su completion problems e backward fading con numeri, e una replica del Ramirez & Beilock su adulti.
- Calibrazione e judgments of learning: ho solo il ridimensionamento di Kuhbandner & Emmerdinger; l'effetto di insegnare la calibrazione sul punteggio d'esame non l'ho trovato.
- Gli effetti non si sommano: nessuna fonte aperta stima l'effetto combinato di più regole sulla stessa scheda. Misurare con pilota: tempo per esercizio e punteggio sull'esercizio non visto, a una settimana.
