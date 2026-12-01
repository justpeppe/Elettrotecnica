# Prompt 08 — Quiz NotebookLM (`Studio → Quizzes`)

> **Come usarlo:** nel notebook del sottoblocco su **NotebookLM**, spunta **solo la Dispensa PDF** del sottoblocco (deseleziona temporaneamente `teoria-XX` e gli appunti usati per l'audio), poi vai su **Studio → Quizzes → Customize** (icona matita), imposta **Length → More** e **Difficulty → Medium** (al primo giro) oppure **Hard** (la sera / ripasso), e incolla il prompt qui sotto sostituendo le parti tra `[...]`.
> **Perché questo formato:** i 3 segnaposto corrispondono a titolo, cuore tecnico e trappole già presenti nella Scheda Operativa (`03) Dispense/packs/`) di ciascun sottoblocco; il testo forza `30` domande a risposta multipla con lunghezza uniforme e distrattori ingegneristici realistici per ridurre i bias del generatore automatico.

```text
COMPITO
Genera un quiz di esattamente 30 domande a risposta multipla (4 opzioni: A, B, C, D) in italiano su [01.1 — TITOLO SOTTOBLOCCO], basato esclusivamente sulla dispensa selezionata.

COPERTURA E TAGLIO
Copri in modo uniforme tutta la dispensa, concentrandoti su: [ARGOMENTI DEL SOTTOBLOCCO].
Evita domande mnemoniche banali da copia-incolla: privilegia legami fisici, convenzioni di segno, condizioni di validità, casi limite, scelta del metodo risolutivo e piccoli conti rapidi risolvibili a mente o con pochi passaggi.
Inserisci domande mirate sulle trappole tipiche di questo argomento: [TRAPPOLE SOTTOBLOCCO].

QUALITÀ DELLE OPZIONI (ANTI-BIAS)
Tutte e 4 le opzioni devono avere lunghezza, dettaglio e struttura simili: la risposta corretta non deve mai spiccare perché più lunga o più articolata.
Distribuisci le risposte corrette in modo equilibrato tra A, B, C e D.
Costruisci i distrattori sugli errori reali più frequenti (segni invertiti, fattori mancanti, scambio tra grandezze affini, unità di misura errate, ipotesi di validità violate), mai su opzioni palesemente assurde.
```
