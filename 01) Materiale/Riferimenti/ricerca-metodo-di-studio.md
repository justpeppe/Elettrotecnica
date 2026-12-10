# Ricerca sul Metodo di Studio — `[1945]` Elettrotecnica

> Confronto critico tra 4 approcci basati su evidenze scientifiche per preparare un esame universitario di analisi circuitale (scritto + orale) lavorando a tempo pieno (`~14 ore/settimana` per `6 settimane`, `~84 ore` totali).

---

## 1. Esempi Svolti + Sfumatura Progressiva
- **Come funziona nei circuiti:** nella teoria del carico cognitivo (Sweller; Renkl & Atkinson, 2003), un circuito nuovo ha troppi elementi interdipendenti per essere affrontato subito da zero. Partire da `1` esempio svolto passo-passo e passare a `1–2` esercizi a completamento (*sfumatura progressiva*: prima manca solo l'algebra finale, poi manca l'impostazione) accelera la costruzione dello schema mentale.
- **Attenzione al limite (Reisslein et al., 2006, specifico su circuiti elettrici):** appena lo schema è acquisito, continuare a leggere esempi svolti rallenta l'apprendimento (*effetto inversione dell'esperto*).
- **Pro:** azzera il blocco iniziale nelle sere post-lavoro; fissa rapidamente KVL/KCL, Thévenin e condizioni iniziali.
- **Contro:** forte rischio di illusione di competenza se non si passa subito a esercizi autonomi; non allena all'orale né alla scelta del metodo.
- **Cosa prendiamo:** usarlo **solo sui primi `2–3` esercizi di ogni nuovo blocco**, poi passaggio immediato alla risoluzione autonoma a libro chiuso.

---

## 2. Progettazione a Ritroso dalle Prove d'Esame (Regola 80/20)
- **Come funziona nei circuiti:** invece di studiare i capitoli in ordine lineare, si parte dalle prove reali del docente per classificare gli **archetipi ricorrenti** (Chi, Feltovich & Glaser, 1981: ciò che distingue esperti da principianti è riconoscere la struttura profonda del circuito). Nel nostro corso questo è già mappato in [`Analisi Prove d'Esame.pdf`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/dispense-v1/Analisi%20Prove%20d%27Esame.pdf#page=1).
- **Pro:** concentra le `~84` ore sugli argomenti che coprono oltre l'`85%` dello scritto (DC, Transitori RC/RL, AC, Rifasamento, Nuclei/Mutui) invece di disperderle su casi rari (`2%`).
- **Contro:** se ridotto a "imparare a memoria i vecchi compiti", fa crollare davanti a una topologia nuova o alle domande dell'orale.
- **Cosa prendiamo:** organizzazione in **5 Blocchi d'Esame** su **3 settimane pre-Natale** (copertura scritto) + **3 settimane post-Natale** (orale, misti e simulazioni `90 min`).

---

## 3. Pratica Intervallata e a Spirale (Esercizi Misti)
- **Come funziona nei circuiti:** fare 10 esercizi uguali di fila allena *come eseguire* una procedura, non *come scegliere* il metodo giusto davanti a un circuito nuovo (Rohrer et al., 2015). Mescolare argomenti diversi nella stessa sessione costringe a discriminare subito tra nodi, anelli, Thévenin, fasori o transitori.
- **Pro:** combatte l'oblio lungo le 6 settimane ed è esattamente ciò che richiede lo scritto d'esame.
- **Contro:** è più faticosa mentalmente e non va usata prima di aver capito le basi minime del singolo blocco.
- **Cosa prendiamo:** pratica a blocco singolo **solo nei primi `2–3` esercizi** di un argomento nuovo; dalla settimana successiva in poi, **sessioni miste (`60%` blocco corrente + `40%` blocchi precedenti)**.

---

## 4. Spiegazione Fisica Prima dei Conti + Registro Errori
- **Come funziona nei circuiti:** molti studenti sanno risolvere equazioni ma mantengono errori fisici su versi, tensioni e convenzioni (Engelhardt & Beichner, 2004). L'autospiegazione a voce o per iscritto prima dei conti (Chi et al., 1994) costringe a rendere espliciti metodo, convenzioni (utilizzatore/generatore) e comportamento ai limiti ($t=0^+$, $t\to\infty$, $\omega\to 0$, $\omega\to\infty$).
- **Pro:** prepara l'orale in parallelo allo scritto senza lasciarlo agli ultimi giorni; taglia gli errori di segno grazie al registro errori (`lacune.md`).
- **Contro:** se esagerato su ogni singolo conto, rallenta troppo il numero di esercizi svolti.
- **Cosa prendiamo:** regola dei **`2–3` minuti prima dei conti** su ogni nuovo esercizio + registro errori diviso per causa (*Concetto / Convenzione-Segno / Calcolo*) rivisto a fine settimana.

---

## Sintesi Operativa (Il Nostro Metodo Ibrido)
1. **Bussola:** mappa delle 44 prove per Blocchi d'Esame (pre-Natale `85%` scritto, post-Natale orale e simulazioni).
2. **Ingresso rapido:** `1` esempio svolto + `1–2` a completamento per sbloccarsi, poi stop.
3. **Tenuta:** `60%` blocco nuovo + `40%` esercizi misti delle settimane precedenti.
4. **Qualità e Orale:** `2–3` minuti di impostazione fisica e convenzioni prima dei conti + [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md).

---

## Grounded Truth & Fonti
- Reisslein, J., Atkinson, R. K., Seeling, P., & Reisslein, M. (2006). *Encountering the expertise reversal effect with a computer-based environment on electrical circuit analysis*. Learning and Instruction. DOI: https://doi.org/10.1016/j.learninstruc.2006.02.008
- Moreno, R., Reisslein, M., & Ozogul, G. (2009). *Optimizing Worked-Example Instruction in Electrical Engineering: The Role of Fading and Feedback during Problem-Solving Practice*. Journal of Engineering Education. DOI: https://doi.org/10.1002/j.2168-9830.2009.tb01008.x
- Renkl, A., & Atkinson, R. K. (2003). *Structuring the Transition From Example Study to Problem Solving in Cognitive Skill Acquisition*. Educational Psychologist, 38(1), 15–22. DOI: https://doi.org/10.1207/S15326985EP3801_3
- Chi, M. T. H., Feltovich, P. J., & Glaser, R. (1981). *Categorization and Representation of Physics Problems by Experts and Novices*. Cognitive Science, 5(2), 121–152. DOI: https://doi.org/10.1207/s15516709cog0502_2
- Rohrer, D., Dedrick, R. F., & Stershic, S. (2015). *Interleaved practice improves mathematics learning*. Journal of Educational Psychology, 107(3), 900–908. DOI: https://doi.org/10.1037/edu0000001
- Chi, M. T. H., De Leeuw, N., Chiu, M. H., & LaVancher, C. (1994). *Eliciting self-explanations improves understanding*. Cognitive Science, 18(3), 439–477. DOI: https://doi.org/10.1016/0364-0213(94)90016-7
- Engelhardt, P. V., & Beichner, R. J. (2004). *Students' understanding of direct current resistive electrical circuits*. American Journal of Physics, 72(1), 98–115. DOI: https://doi.org/10.1119/1.1614813 (Preprint: https://arxiv.org/abs/physics/0304040)
- Nota sui dati non misurati (`unverified`): nessuna delle fonti primarie misura la combinazione esatta `14 ore/settimana × 6 settimane` su un corso universitario italiano di Elettrotecnica; l'adattamento temporale è una sintesi applicativa basata sui meccanismi dimostrati negli studi citati.
