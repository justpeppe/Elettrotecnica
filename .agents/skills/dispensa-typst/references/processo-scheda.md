# Processo di scrittura di una scheda

Una scheda non si consegna alla prima bozza. Ogni fase è **fissa** (uno script decide con un codice di uscita, lo stesso input dà sempre lo stesso esito) oppure **di giudizio** (un modello o lo studente valuta; due esecuzioni possono dare esiti diversi). Le fasi di giudizio non possono annullare una fase fissa fallita.

Fonti: [stile](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-scrivere-schede-senza-stile-ai.md), [apprendimento](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-scienze-apprendimento-per-schede.md), [tempi](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-tempi-e-ordine-di-studio.md).

## Le fasi

| # | Fase | Tipo | Chi | Esce con | Passa se |
|---|---|---|---|---|---|
| 1 | Analisi dell'esercizio d'esame: dati, incognite, metodi usati dal prof, errata | fissa + giudizio | agente | elenco dei metodi e dei passaggi | ogni metodo ha una pagina in `01) Materiale/` |
| 2 | Bozza con i marcatori di struttura (sotto) | giudizio | agente che scrive | `.typ` + file di verifica `.py` | — |
| 3 | Conti | fissa | `python3 -B "<verifica>.py"` | asserzioni su ogni numero della scheda | exit `0` |
| 4 | Struttura, stile, lunghezza | fissa | `check_stile.py --scheda`, `check_links.py --dispensa`, `check_layout.py` | elenco di righe da correggere | tutti `PASS` |
| 5 | Revisione a freddo | giudizio | subagente nuovo, modello diverso da chi scrive, legge solo la scheda e la rubrica | difetti con la frase citata | si accettano solo difetti che citano una frase; fisica e segni si ricontrollano con la fase 3 |
| 6 | Lettura da principiante | giudizio | secondo subagente nuovo, istruito a leggere come uno studente al livello 1/5 | punti in cui si perde, termini non capiti | come fase 5 |
| 7 | Correzioni | giudizio | agente che scrive | nuova versione | si rifanno le fasi 3 e 4 |
| 8 | Prova con lo studente | giudizio (l'unico che decide) | studente | frasi che non capisce o suonano finte; tempo reale; fiducia e risultato dell'autotest | lo studente la accetta |
| 9 | Misura a una settimana | fissa | studente + tutor | tempo e punteggio su un esercizio mai visto | si registra in `lacune.md`; serve a tarare le soglie |

Le frasi segnalate nella fase 8 entrano nell'elenco di `check_stile.py` se ricorrono, così diventano un controllo fisso.

## Marcatori di struttura

Sono commenti Typst: non compaiono nel PDF, quindi lo studente non vede etichette, ma lo script controlla struttura e ordine.

| Marcatore | Cosa segue | Regola dalla ricerca |
|---|---|---|
| `// scheda: richiamo` | 2 domande sulla scheda precedente (non nella prima scheda) | ripasso distanziato |
| `// scheda: prima-di-leggere` | 2–3 domande sul tema nuovo, da provare senza sapere | domande prima della lettura |
| `// scheda: segmento` | idea, analogia, formula, esempio; circa 10 minuti | segmentazione, carico cognitivo |
| `// scheda: perche` | una domanda "perché questo passaggio?" dentro l'esempio | autospiegazione |
| `// scheda: controllo` | mini-esercizio con dati diversi dall'esempio | richiamo |
| `// scheda: completa` | esercizio con una parte già svolta | completamento e riduzione dell'aiuto |
| `// scheda: da-solo` | esercizio senza aiuti, il primo fattibile in 10 minuti | riduzione dell'aiuto, piccoli successi |
| `// scheda: quale-metodo` | casi misti delle schede precedenti (dalla terza scheda) | alternanza dei tipi di problema |
| `// scheda: autotest` | domande finali con spazio per la fiducia in percentuale | calibrazione |
| `// scheda: soluzioni` | soluzioni di tutto, con passaggi ed errore tipico | feedback |

## Controlli fissi di `check_stile.py --scheda`

Soglie proposte, da tarare sulle schede che lo studente accetta.

- Ordine: `prima-di-leggere` → almeno un `segmento` → `completa` o `da-solo` → `autotest` → `soluzioni`.
- Almeno 2 domande (`?`) dopo `prima-di-leggere`.
- Almeno 2 `perche` e almeno 1 `controllo` per scheda.
- Ogni segmento sotto le `450` parole di testo.
- Numeri decimali col punto dentro le formule vietati (in italiano si usa la virgola).
- Tutti i controlli di stile: Gulpease, frasi, espressioni da evitare, etichette.

## Rubrica per le fasi 5 e 6

Le domande di revisione e la rubrica degli esempi svolti sono nel [rapporto sullo stile](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-scrivere-schede-senza-stile-ai.md). Bias noti dei giudici automatici: preferiscono i testi lunghi, quelli scritti da un modello e quelli letti per primi. Per questo il revisore non dà voti, cita frasi, e non è lo stesso modello che ha scritto.
