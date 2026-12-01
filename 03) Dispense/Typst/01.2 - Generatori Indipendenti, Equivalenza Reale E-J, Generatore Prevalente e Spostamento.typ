#import "_stile.typ": *

#show: dispensa-doc.with(
  short-title: "Blocco 01 · Sottoblocco 01.2 · Solo Monofase",
  title: "Generatori Indipendenti, Equivalenza Reale E–J, Generatore Prevalente e Spostamento",
  subtitle: "Dispensa completa da zero — [1945] Elettrotecnica (UniME, Prof. B. Azzerboni)",
)

= 1. Generatori Ideali di Tensione e di Corrente

Nella dispensa precedente abbiamo studiato i bipoli passivi (resistori, induttori, condensatori), cioè quelli che assorbono energia. Ora studiamo i bipoli attivi: i generatori, che forniscono energia al resto del circuito e mettono in moto le cariche. Si chiamano indipendenti perché il valore che impongono (una tensione oppure una corrente) è fissato dal generatore stesso e non dipende da nessun'altra grandezza del circuito.

#analogia-box("Analogia: la pompa a pressione fissa e la pompa a portata fissa")[
  Pensa a due pompe idrauliche. La prima garantisce sempre la stessa differenza di pressione tra ingresso e uscita, qualunque sia il tubo collegato: se il tubo è largo passa molta acqua, se è stretto ne passa poca, ma la pressione resta quella. È il generatore ideale di tensione. La seconda pompa garantisce sempre la stessa portata d'acqua al secondo: se il tubo è stretto la pompa aumenta la pressione quanto serve pur di far passare quella portata. È il generatore ideale di corrente.
]

== 1.1 Il generatore ideale di tensione

Definizione: il generatore ideale di tensione è un bipolo che mantiene ai propri morsetti una tensione fissata, indicata con $E$ (in continua) oppure con $v_s (t)$ (nel caso generale variabile nel tempo), qualunque sia la corrente che lo attraversa. La corrente non la decide il generatore: la decide il circuito esterno collegato ai morsetti. La lettera minuscola indica una grandezza che può variare nel tempo, la maiuscola una grandezza costante (continua).

#figure(
  image("../figures/01.2/ideale-tensione-simboli.png", width: 50%),
  caption: [Tre simboli del generatore ideale di tensione: generico (a), batteria in continua (b) e sinusoidale (c).],
)

Nei tre simboli della figura il morsetto superiore è contrassegnato con $+$ e quello inferiore con $-$: il morsetto $+$ è quello a potenziale più alto. Nel simbolo della batteria (b) il polo positivo è la barretta lunga, il negativo la barretta corta; questa convenzione grafica vale in tutti gli schemi disegnati a mano di questa dispensa. Il simbolo (c), con la piccola onda, rappresenta un generatore sinusoidale che useremo nel blocco sul regime sinusoidale.

Convenzione di segno: per un generatore si sceglie di solito il verso positivo della corrente uscente dal morsetto positivo. Con questa scelta (convenzione del generatore) il prodotto $P = E dot I$ è la potenza erogata: se viene positivo il generatore sta davvero fornendo energia al circuito.

#figure(
  image("../figures/01.2/ideale-tensione-caratteristica.png", width: 60%),
  caption: [Generatore ideale di tensione con i versi di I e di V#sub[AB] (a sinistra) e sua caratteristica esterna (a destra).],
)

Nello schema a sinistra la freccia accanto al simbolo indica il verso di $E$ (punta verso il morsetto positivo A), la freccia $I$ in alto indica la corrente uscente da A e la freccia lunga a destra indica la tensione $V_(A B)$. Il grafico a destra è la caratteristica esterna, cioè il disegno di tutte le coppie $(I, V_(A B))$ possibili: è una retta orizzontale all'altezza $E$, perché la tensione resta la stessa per qualunque valore della corrente:
$ V_(A B) = E quad text("per ogni ") I $

Un caso particolare importante: un generatore ideale di tensione con $E = 0$ impone tensione nulla ai suoi capi per qualunque corrente, cioè si comporta esattamente come un cortocircuito.

== 1.2 Il generatore ideale di corrente

Definizione: il generatore ideale di corrente è un bipolo che fa scorrere nel ramo in cui si trova una corrente fissata, indicata con $J$ (in continua, in alcuni testi $I_0$) oppure con $i_s (t)$, qualunque sia la tensione ai suoi morsetti. Questa volta è la tensione ai morsetti a essere decisa dal circuito esterno: il generatore deve essere in grado di produrre qualunque tensione serva per far passare la sua corrente.

#testo-figura(
  "../figures/01.2/ideale-corrente-simbolo.png",
  [Simbolo del generatore ideale di corrente.],
  img-width: 18%,
)[
  Nel simbolo a destra il cerchio è attraversato da una linea nella direzione del ramo, e la freccia accanto indica il verso della corrente impressa $i_s (t)$: in questo caso la corrente esce dal morsetto superiore A. Negli schemi disegnati a mano troverai lo stesso generatore come un cerchio con una freccia dentro: la freccia indica sempre il verso della corrente $J$.

  Un generatore ideale di corrente con $J = 0$ impone corrente nulla per qualunque tensione, quindi si comporta esattamente come un circuito aperto.
]

#figure(
  image("../figures/01.2/ideale-corrente-caratteristica.png", width: 58%),
  caption: [Generatore ideale di corrente con i versi di I e di V#sub[AB] (a sinistra) e caratteristica esterna nel piano V#sub[AB]–I (a destra).],
)

Questa volta il grafico ha la tensione $V_(A B)$ sull'asse orizzontale e la corrente $I$ sull'asse verticale. La caratteristica è di nuovo una retta orizzontale, ma ora all'altezza $J$: qualunque sia la tensione, la corrente resta quella:
$ I = J quad text("per ogni ") V_(A B) $

#attenzione-box("Errore tipico: pensare che la tensione su J sia zero")[
  La tensione ai capi di un generatore di corrente non è mai data dal generatore stesso: si calcola sempre con la legge di Kirchhoff alle tensioni sulla maglia che lo contiene. Può risultare positiva, negativa o nulla. Allo stesso modo la corrente in un generatore di tensione si ricava dal resto del circuito, ad esempio con la legge di Kirchhoff alle correnti.
]

== 1.3 Spegnere (passivare) un generatore

In molti procedimenti (resistenza equivalente vista da due morsetti, formula di Millman, metodi dei capitoli successivi) serve spegnere un generatore, cioè porre a zero la grandezza che impone. Dai due casi particolari visti sopra segue la regola:
- un generatore ideale di tensione spento ($E = 0$) si sostituisce con un cortocircuito;
- un generatore ideale di corrente spento ($J = 0$) si sostituisce con un circuito aperto;
- di un generatore reale spento resta solo la sua resistenza interna.

= 2. Generatori Reali ed Equivalenza E–J

I generatori ideali sono modelli: una batteria vera, se la cortocircuiti, non eroga una corrente infinita, e la sua tensione cala man mano che le chiedi più corrente. Per descrivere un generatore vero si affianca al generatore ideale una resistenza interna, indicata con $r_s$ (oppure $R_E$, $R_i$), che rappresenta le perdite interne.

== 2.1 Generatore reale di tensione

#analogia-box("Analogia: la pompa con un tubo stretto interno")[
  Riprendi la pompa a pressione fissa del capitolo 1, ma immagina che dentro la sua carcassa, prima dell'uscita, ci sia un tratto di tubo stretto. Se all'esterno chiedi poca acqua, il tubo stretto quasi non la frena e all'uscita trovi quasi tutta la pressione della pompa. Più acqua chiedi, più pressione si perde dentro quel tubo stretto e meno ne arriva all'uscita. La pompa è il generatore ideale $E$, il tubo stretto interno è la resistenza interna $r_s$ in serie, la pressione all'uscita è la tensione ai morsetti.
]


Il generatore reale di tensione è un generatore ideale $E$ (indicato in figura con $V_s$) in serie a una resistenza interna $r_s$. Si collega ai morsetti un carico, cioè un resistore utilizzatore $R_L$.

#figure(
  image("../figures/01.2/reale-tensione.png", width: 88%),
  caption: [Generatore reale di tensione: con carico R#sub[L] (a), a vuoto (b), in cortocircuito (c) e caratteristica esterna con retta di carico (d).],
)

Leggiamo i quattro riquadri della figura da sinistra verso destra (il rettangolo tratteggiato racchiude il generatore reale, cioè $V_s$ e $r_s$):
1. Schema (a), con carico $R_L$: la corrente $I_s$ attraversa in serie $r_s$ e $R_L$, quindi è la stessa maglia singola della dispensa precedente:
  $ I_s = E / (r_s + R_L) , quad V_L = R_L I_s = E dot R_L / (r_s + R_L) $
  La tensione sul carico è un partitore di tensione: una parte di $E$ si perde sulla resistenza interna.
2. Schema (b), a vuoto ($R_L -> infinity$): non circola corrente ($I_s = 0$), su $r_s$ non cade tensione e ai morsetti si legge tutta la $E$. Questa è la tensione a vuoto $V_0 = E$.
3. Schema (c), in cortocircuito ($R_L = 0$): la corrente è limitata solo da $r_s$ e vale la corrente di cortocircuito (in figura indicata come Ismax, la massima corrente erogabile)
  $ I_("cc") = E / r_s $
4. Grafico (d): scrivendo la legge di Kirchhoff alle tensioni sulla maglia si ottiene la caratteristica esterna del generatore reale, una retta che parte da $E$ (a vuoto) e scende fino a zero in $I_("cc")$ (cortocircuito):
  $ V = E - r_s I $
  Il punto di lavoro è l'incrocio tra questa retta e la retta del carico $V = R_L I$. La linea tratteggiata orizzontale è la caratteristica del generatore ideale: più $r_s$ è piccola, più il generatore reale si avvicina a quello ideale. Un buon generatore di tensione ha quindi resistenza interna piccola.

=== Esempio svolto 1 — Generatore reale di tensione con carico

Con riferimento allo schema (a) della figura qui sopra, prendiamo un generatore da 12 V con resistenza interna di 0.5 ohm, chiuso su un carico di 5.5 ohm.
1. Corrente nella maglia e tensione sul carico:
  $ I_s = 12 / (0.5 + 5.5) = 12 / 6 = 2 "A" , quad V_L = R_L I_s = 5.5 dot 2 = 11 "V" $
2. Controllo con la caratteristica esterna (sulla resistenza interna si perde 1 V):
  $ V = E - r_s I = 12 - 0.5 dot 2 = 11 "V" $
3. Tensione a vuoto (schema b) e corrente di cortocircuito (schema c):
  $ V_0 = E = 12 "V" , quad I_("cc") = 12 / 0.5 = 24 "A" $

== 2.2 Generatore reale di corrente

#analogia-box("Analogia: la pompa con un ricircolo interno")[
  Riprendi la pompa a portata fissa del capitolo 1, ma immagina un tubo di ricircolo interno che riporta parte dell'acqua dall'uscita all'ingresso della pompa stessa. L'acqua spinta si divide: una parte esce verso il tubo esterno, l'altra torna indietro dal ricircolo senza mai uscire. Se il tubo esterno è largo, quasi tutta l'acqua esce; se è molto stretto, gran parte dell'acqua preferisce il ricircolo. La pompa è il generatore ideale $J$, il ricircolo è la resistenza interna in parallelo, il tubo esterno è il carico.
]


Il generatore reale di corrente è un generatore ideale $J$ (in figura indicato con Is) con in parallelo una resistenza interna: una parte della corrente impressa si richiude dentro il generatore stesso attraverso la resistenza interna e non arriva al carico.

#figure(
  image("../figures/01.2/reale-corrente.png", width: 88%),
  caption: [Generatore reale di corrente: con carico (a), a vuoto (b), in cortocircuito (c) e caratteristica esterna (d).],
)

Leggiamo i quattro riquadri:
1. Schema (b), a vuoto: tutta la corrente $J$ passa in $r_s$, quindi ai morsetti compare la tensione a vuoto (la massima possibile)
  $ V_0 = r_s J $
2. Schema (c), in cortocircuito: il corto ha resistenza nulla e si prende tutta la corrente (parallelo con un cortocircuito, come nella dispensa precedente), quindi la resistenza interna non è percorsa da corrente e
  $ I_("cc") = J $
3. Schema (a), con carico: al nodo superiore la corrente $J$ si divide tra la resistenza interna e il carico. La corrente che va al carico è $J$ meno quella che si perde nella resistenza interna:
  $ I = J - V / r_s = J - G_s V , quad G_s = 1 / r_s $
  dove $G_s$ è la conduttanza interna. Questa è la caratteristica esterna (grafico d): una retta che va dalla tensione a vuoto (corrente nulla) fino alla corrente di cortocircuito $J$ (tensione nulla).
4. Al contrario del caso precedente, un buon generatore di corrente ha resistenza interna grande: se la resistenza interna tende all'infinito non vi si perde nulla e tutta la $J$ arriva al carico.

== 2.3 Equivalenza tra generatore reale di tensione e di corrente

#analogia-box("Analogia: due scatole nere con la stessa targhetta")[
  Due scatole chiuse con due morsetti ciascuna sono indistinguibili dall'esterno se, collegando qualunque carico, misuri sempre la stessa tensione e la stessa corrente. Non importa come sono fatte dentro: per il circuito esterno sono la stessa cosa.
]

Confrontiamo le due caratteristiche esterne appena trovate. Il generatore reale di tensione $(E, R)$ ha $V = E - R I$. Il generatore reale di corrente $(J, R)$, ricavando $V$ dalla sua caratteristica $I = J - V \/ R$, ha $V = R J - R I$. Le due rette coincidono per ogni valore di $I$ se e solo se hanno la stessa pendenza (stessa resistenza interna $R$) e lo stesso punto di partenza a vuoto ($E = R J$). Otteniamo così la regola di equivalenza:
$ E = R J quad arrow.l.r.double quad J = E / R , quad text("con la stessa resistenza ") R $
In pratica: un generatore reale di tensione $E$ con $R$ in serie si sostituisce con un generatore di corrente $J = E \/ R$ con la stessa $R$ in parallelo, e viceversa. Il verso di $J$ deve spingere la corrente verso il morsetto che era il $+$ di $E$. Un modo veloce per ricordarlo: $J$ è la corrente di cortocircuito del generatore di tensione ($I_("cc") = E \/ R$), mentre $E$ è la tensione a vuoto del generatore di corrente ($V_0 = R J$).

Quando vale e quando non vale: l'equivalenza vale solo per generatori reali. Un generatore ideale di tensione ($R = 0$) darebbe $J = E \/ 0$, infinita; un generatore ideale di corrente ($R -> infinity$) darebbe $E$ infinita. Quindi i generatori ideali non si trasformano.

=== Esempio svolto 2 — Trasformazione E → J con verifica sul carico

Prendiamo il generatore reale di tensione dello schema (a) della prima figura del capitolo con $E = 12 "V"$, $r_s = R = 4 Omega$ e un carico $R_L = 2 Omega$.
1. Con il generatore di tensione: $I = 12 \/ (4 + 2) = 2 "A"$, $V = R_L I = 2 dot 2 = 4 "V"$.
2. Trasformazione: $J = E \/ R = 12 \/ 4 = 3 "A"$ con $R = 4 Omega$ in parallelo, come nello schema (a) della seconda figura del capitolo.
3. Con il generatore di corrente: la corrente $J = 3 "A"$ si divide tra $R = 4 Omega$ e $R_L = 2 Omega$. Con il partitore di corrente: $I = 3 dot 4 \/ (4 + 2) = 2 "A"$, e $V = 2 dot 2 = 4 "V"$. Il carico vede esattamente le stesse grandezze.

#attenzione-box("Errore tipico: usare l'equivalente per calcolare le potenze interne")[
  L'equivalenza vale solo all'esterno, cioè per il carico. Dentro i due generatori le cose sono diverse: a vuoto il generatore di tensione non dissipa nulla ($I = 0$), mentre il generatore di corrente equivalente dissipa $R J^2 = 4 dot 3^2 = 36 "W"$ nella sua resistenza interna. Se il compito chiede la potenza di un generatore reale, calcolala sempre sul generatore originale, non su quello trasformato.
]

= 3. Serie e Parallelo di Generatori Ideali

Quando due generatori ideali sono collegati in serie o in parallelo, alcuni collegamenti si semplificano in un solo generatore, altri sono fisicamente impossibili. La regola nasce sempre dalle leggi di Kirchhoff.

#analogia-box("Analogia: pompe ideali in fila e affiancate")[
  Due pompe a pressione fissa montate una dopo l'altra sullo stesso tubo sommano le loro spinte: è la serie di generatori di tensione. Due pompe a pressione fissa affiancate tra gli stessi due punti, ma che pretendono salti di pressione diversi, chiedono una cosa impossibile, perché tra due punti c'è un solo salto di pressione. Al contrario, due pompe a portata fissa che versano nello stesso tubo sommano le loro portate: è il parallelo di generatori di corrente. Due pompe a portata fissa messe in fila con portate diverse sono impossibili, perché nel punto tra le due l'acqua dovrebbe accumularsi o sparire. L'impossibilità riguarda il modello ideale: le pompe vere hanno perdite interne, ed è il caso del capitolo 4.
]

== 3.1 Generatori ideali di tensione in serie e in parallelo

#testo-figura(
  "../figures/01.2/serie-tensione-ideali.png",
  [Serie di E1 ed E2 tra A, B, C.],
  img-width: 24%,
)[
  Serie (schema a destra): E1 sta tra A e B, E2 tra B e C, e il nodo B non ha altri rami. Percorrendo il ramo da C ad A le due tensioni si sommano (legge di Kirchhoff alle tensioni):
  $ V_(A C) = V_(A B) + V_(B C) $
  Il risultato è un solo generatore ideale equivalente
  $ E_("eq") = sum_(k) plus.minus E_k $
  con il segno $+$ per i generatori il cui polo positivo è rivolto nel verso scelto per il generatore equivalente, e $-$ per quelli rivolti al contrario. Nello schema entrambe le frecce puntano verso l'alto, quindi le due tensioni si sommano; se E2 fosse capovolto si sottrarrebbero:
  $ E_("eq") = E_1 plus.minus E_2 $
]

#testo-figura(
  "../figures/01.2/parallelo-tensione-ideali.png",
  [Parallelo di E1 ed E2 tra A e B.],
  img-width: 36%,
)[
  Parallelo (schema a destra): E1 ed E2 sono collegati tra gli stessi due nodi A e B, quindi devono imporre la stessa tensione tra A e B. Ma ciascuno impone la propria: se i due valori sono diversi, la legge di Kirchhoff alle tensioni sulla maglia formata dai due generatori darebbe
  $ E_1 - E_2 = 0 $
  che è falso.
]

Il collegamento in parallelo di due generatori ideali di tensione diversi è quindi impossibile (un assurdo fisico, perché il campo elettrico stazionario è conservativo). È ammesso solo se i due generatori hanno lo stesso valore, e in quel caso equivale a un solo generatore.

== 3.2 Generatori ideali di corrente in parallelo e in serie

#testo-figura(
  "../figures/01.2/parallelo-corrente-ideali.png",
  [Parallelo di I01 e I02 verso il morsetto A.],
  img-width: 36%,
)[
  Parallelo (schema a destra): i due generatori portano entrambi corrente al nodo superiore, da cui esce la corrente $I_0$ verso il morsetto A. Per la legge di Kirchhoff alle correnti al nodo:
  $ J_("eq") = sum_(k) plus.minus J_k $
  con il segno $+$ per le correnti concordi con il verso scelto e $-$ per quelle discordi. Nello schema entrambe le frecce sono rivolte verso l'alto, quindi:
  $ I_0 = I_(01) + I_(02) $
]

#testo-figura(
  "../figures/01.2/serie-corrente-ideali.png",
  [Serie di I01 e I02 lungo A–B–C.],
  img-width: 22%,
)[
  Serie (schema a destra): il nodo B è attraversato da un solo percorso, quindi la corrente che esce dal generatore inferiore è per forza la stessa che entra in quello superiore. Se i due generatori impongono correnti diverse, la legge di Kirchhoff alle correnti al nodo B sarebbe violata: la serie di due generatori ideali di corrente diversi è impossibile. È ammessa solo se le due correnti impresse sono uguali.
]

#attenzione-box("Errore tipico: invertire le due regole")[
  Ricorda la dualità: i generatori di tensione si sommano in serie e non stanno in parallelo; i generatori di corrente si sommano in parallelo e non stanno in serie (salvo valori identici).
]

=== Esempio svolto 3 — Serie di generatori di tensione e parallelo di generatori di corrente

Con riferimento ai due schemi della figura di serie (sezione 3.1) e di parallelo (sezione 3.2):
1. Serie di tensione con $E_1 = 10 "V"$ ed $E_2 = 4 "V"$, entrambe con il polo positivo verso l'alto: $V_(A C) = E_1 + E_2 = 10 + 4 = 14 "V"$. Se $E_2$ fosse capovolto: $V_(A C) = 10 - 4 = 6 "V"$.
2. Parallelo di corrente con $I_(01) = 5 "A"$ e $I_(02) = 2 "A"$, entrambe verso l'alto: $I_0 = 5 + 2 = 7 "A"$. Se $I_(02)$ fosse rivolta verso il basso: $I_0 = 5 - 2 = 3 "A"$.

= 4. Serie e Parallelo di Generatori Reali

Con i generatori reali tutti i collegamenti sono possibili, perché la resistenza interna assorbe le differenze. Il metodo è sempre lo stesso: si trasforma ogni generatore nella forma che si combina più facilmente con il collegamento in esame. La regola pratica:
- in serie conviene avere generatori di tensione (le tensioni si sommano e le resistenze si sommano);
- in parallelo conviene avere generatori di corrente (le correnti si sommano e le resistenze vanno in parallelo).

#analogia-box("Analogia: le perdite interne fanno da cuscinetto")[
  Affianca due pompe vere che spingono con pressioni diverse: grazie ai tubi stretti interni non succede nulla di assurdo, un po' d'acqua circola semplicemente dalla pompa più forte verso quella più debole e all'esterno si trova una pressione intermedia. In fila, invece, le spinte si sommano e si sommano anche i tubi stretti. Per combinare due generatori reali conviene prima riscriverli nella forma adatta al collegamento, come le due scatole nere con la stessa targhetta del paragrafo 2.3: dall'esterno non si distinguono, quindi si sceglie quella più comoda.
]

#figure(
  image("../figures/01.2/reali-sei-schemi.png", width: 88%),
  caption: [Sei collegamenti di generatori reali: serie di tensione (1), parallelo di tensione (2) e collegamenti misti da ricondurre a uno dei primi due.],
)

Nei sei schemi della figura i primi due sono i casi base: serie di due generatori reali di tensione (1) e parallelo di due generatori reali di tensione (2). Gli altri quattro contengono generatori reali di corrente (il cerchio con la freccia e la resistenza in parallelo) collegati in serie o in parallelo: si risolvono trasformando ogni generatore di corrente in generatore di tensione con $E = R J$, e ci si riconduce al caso (1) o al caso (2), come indicato sotto ogni schema.

== 4.1 Serie di generatori reali di tensione

#coppia-figure(
  "../figures/01.2/serie-tensione-reali.png",
  [Due generatori reali di tensione in serie su un carico.],
  "../figures/01.2/serie-tensione-reali-equivalente.png",
  [Generatore reale di tensione equivalente Es, Rs.],
)

Nello schema a sinistra $E_1$ con la sua resistenza interna ($R_1$, indicata come $overline(Z)_1$) e $E_2$ con $R_2$ ($overline(Z)_2$) sono percorsi dalla stessa corrente e alimentano il carico $overline(Z)$; il pallino accanto a ogni generatore indica il morsetto positivo. I simboli con il soprassegno $overline(Z)$ e il puntino su $E$ servono per il regime sinusoidale; in continua leggili semplicemente come resistenze e tensioni costanti. Scrivendo la legge di Kirchhoff alle tensioni sulla maglia, tutti i generatori e tutte le resistenze interne si sommano, e si ottiene il generatore equivalente a destra:
$ E_s = sum_k plus.minus E_k , quad R_s = sum_k R_k $
con il $+$ per i generatori concordi con il verso scelto per $E_s$ e il $-$ per quelli discordi.

=== Esempio svolto 4 — Due generatori reali di tensione in serie

Nello schema a sinistra prendiamo $E_1 = 12 "V"$, $R_1 = 2 Omega$, $E_2 = 4 "V"$, $R_2 = 1 Omega$ e carico $R = 5 Omega$. I due pallini sono entrambi a destra del generatore, quindi i generatori sono concordi.
1. Equivalente: $E_s = 12 + 4 = 16 "V"$, $R_s = 2 + 1 = 3 Omega$.
2. Corrente nel carico: $I = E_s \/ (R_s + R) = 16 \/ (3 + 5) = 2 "A"$, tensione sul carico $V = 5 dot 2 = 10 "V"$.
3. Se $E_2$ fosse collegato al contrario (discorde): $E_s = 12 - 4 = 8 "V"$ e $I = 8 \/ 8 = 1 "A"$.

== 4.2 Parallelo di generatori reali di corrente

#testo-figura(
  "../figures/01.2/parallelo-corrente-reali.png",
  [Due generatori reali di corrente in parallelo tra A e B.],
  img-width: 42%,
)[
  Nello schema a destra i due generatori reali (ciascuno con la sua resistenza interna in parallelo) sono collegati tra gli stessi nodi A e B. Le due correnti impresse arrivano entrambe al nodo superiore e si sommano, mentre le due resistenze interne, che si vedono spegnendo i generatori ideali di corrente (cioè sostituendoli con circuiti aperti), risultano in parallelo.
]

#testo-figura(
  "../figures/01.2/parallelo-corrente-reali-equivalente.png",
  [Generatore equivalente I0, Ri.],
  img-width: 24%,
)[
  Il generatore equivalente nello schema a destra ha:
  $ I_0 = sum_k plus.minus I_(0 k) $
  $ R_i = 1 / (sum_k 1 \/ R_(i k)) $
  e, nel caso di due soli generatori:
  $ R_i = (R_(i 1) R_(i 2)) / (R_(i 1) + R_(i 2)) $
]

=== Esempio svolto 5 — Due generatori reali di corrente in parallelo

Nello schema della sezione 4.2 prendiamo $I_(01) = 2 "A"$, $R_(i 1) = 6 Omega$, $I_(02) = 3 "A"$, $R_(i 2) = 3 Omega$, entrambe le correnti verso l'alto.
1. Equivalente: $I_0 = 2 + 3 = 5 "A"$, $R_i = (6 dot 3) \/ (6 + 3) = 2 Omega$.
2. Tensione a vuoto tra A e B: $V_(A B) = R_i I_0 = 2 dot 5 = 10 "V"$.
3. Con un carico $R_L = 8 Omega$ tra A e B: il parallelo $R_i parallel R_L = (2 dot 8) \/ (2 + 8) = 1.6 Omega$, quindi $V_(A B) = 5 dot 1.6 = 8 "V"$ e la corrente nel carico è $8 \/ 8 = 1 "A"$.

== 4.3 Serie di generatori reali di corrente

#testo-figura(
  "../figures/01.2/serie-corrente-reali.png",
  [Due generatori reali di corrente in serie tra A e C.],
  img-width: 26%,
)[
  Nello schema a destra i due generatori reali di corrente sono in serie lungo il ramo A–B–C. Due generatori di corrente in serie non si combinano direttamente, quindi si trasforma ciascuno nel generatore di tensione equivalente, moltiplicando la sua corrente per la sua resistenza interna:
  $ E_k = R_(i k) I_(0 k) $
  e poi si sommano le tensioni e le resistenze come nella sezione 4.1.
]

#testo-figura(
  "../figures/01.2/serie-corrente-reali-equivalente.png",
  [Equivalente di tensione E, Ri tra A e C.],
  img-width: 24%,
)[
  Si ottiene il generatore di tensione equivalente dello schema a destra:
  $ E = R_(i 1) I_(01) + R_(i 2) I_(02) $
  $ R_i = R_(i 1) + R_(i 2) $
  Se serve la forma di generatore di corrente, si trasforma ancora una volta:
  $ I_0 = E / R_i $
]

=== Esempio svolto 6 — Due generatori reali di corrente in serie

Nello schema della sezione 4.3 prendiamo $I_(01) = 2 "A"$, $R_(i 1) = 3 Omega$, $I_(02) = 1 "A"$, $R_(i 2) = 6 Omega$, entrambe le frecce verso l'alto.
1. Trasformazioni (6 V e 6 V, concordi) ed equivalente di tensione e di corrente: $E = 3 dot 2 + 6 dot 1 = 12 "V"$, $R_i = 3 + 6 = 9 Omega$, $I_0 = 12 \/ 9 approx 1.33 "A"$.
2. Con un carico di 3 ohm tra A e C: $I = 12 \/ (9 + 3) = 1 "A"$ e $V_(A C) = 3 dot 1 = 3 "V"$.

= 5. Parallelo di Generatori Reali di Tensione: Formula di Millman

Il caso (2) della figura dei sei collegamenti, cioè più generatori reali di tensione in parallelo, si incontra molto spesso. Si risolve trasformando ogni ramo in generatore di corrente, sommando le correnti e le conduttanze, e ritrasformando: il risultato si scrive direttamente con una formula detta di Millman.

#analogia-box("Analogia: la media dei voti pesata con i crediti")[
  La tensione equivalente di Millman è una media pesata delle tensioni dei rami, dove il peso di ogni ramo è la sua conduttanza $G = 1 \/ R$. Come in una media dei voti pesata con i crediti, il ramo con resistenza più piccola (conduttanza più grande) conta di più e trascina la tensione finale verso il proprio valore.
]

== 5.1 Derivazione della formula

#coppia-figure(
  "../figures/01.2/millman-tre-rami.png",
  [Tre generatori reali di tensione in parallelo tra A e B, chiusi su un carico Z.],
  "../figures/01.2/millman-equivalente.png",
  [Generatore equivalente di Millman EM, ZM sullo stesso carico.],
)

Nello schema a sinistra tre rami, ciascuno con un generatore $E_k$ e una resistenza $R_k$ (indicata come $overline(Z)_k$), sono collegati tra i nodi A e B; il pallino indica il morsetto positivo di ogni generatore. Con i rami aperti verso il carico (cioè senza il carico $overline(Z)$), chiamiamo $I_k$ la corrente che ogni ramo porta verso il nodo A:
$ I_k = (E_k - V_(A B)) / R_k = E_k G_k - V_(A B) G_k $
La legge di Kirchhoff alle correnti al nodo A dice che la somma delle correnti dei tre rami è zero ($sum I_k = 0$). Raccogliendo $V_(A B)$:
$ sum_k E_k G_k - V_(A B) sum_k G_k = 0 quad arrow.r.double quad V_(A B) = (sum_k E_k G_k) / (sum_k G_k) $
Il generatore equivalente nello schema a destra ha quindi
$ E_M = (sum_k plus.minus E_k G_k) / (sum_k G_k) , quad R_M = 1 / (sum_k G_k) $
La resistenza equivalente $R_M$ è semplicemente il parallelo delle resistenze dei rami, che si vede spegnendo tutti i generatori di tensione (sostituendoli con cortocircuiti). Ipotesi di validità: la rete deve essere binodale, cioè tutti i rami devono essere collegati tra gli stessi due nodi A e B.

== 5.2 Regola dei segni

#coppia-figure(
  "../figures/01.2/millman-verso-opposto.png",
  [Parallelo di tre generatori reali con E2 di verso opposto agli altri due.],
  "../figures/01.2/millman-generale.png",
  [Rete binodale con due generatori di tensione e un generatore di corrente (ramo 3).],
)

Nello schema a sinistra il pallino di $E_2$ si trova a sinistra del generatore, mentre quelli di $E_1$ ed $E_3$ sono a destra: $E_2$ è discorde rispetto agli altri. Si sceglie prima il verso di $E_M$; poi nella formula ogni generatore concorde con quel verso entra con il segno $+$, ogni generatore discorde con il segno $-$. Se si sceglie il verso opposto per $E_M$, cambia solo il segno del risultato: il circuito equivalente resta lo stesso.

== 5.3 Rami senza generatore, generatori di corrente e componenti ininfluenti

Nello schema a destra della figura precedente i rami 1 e 2 contengono generatori di tensione, mentre il ramo 3 contiene un generatore di corrente $I_3$. La formula completa di Millman è:
$ E_M = (sum_k plus.minus E_k G_k + sum_i plus.minus J_i) / (sum_k G_k) , quad R_M = 1 / (sum_k G_k) $
Tre regole pratiche:
- un ramo con solo una resistenza (senza generatore) si tratta come un ramo con $E = 0$: non compare al numeratore ma compare al denominatore con la sua conduttanza. Lo stesso artificio serve quando il carico tra A e B è aperto: inserendo nel suo ramo un generatore fittizio $E_n = 0$, la rete diventa un unico bipolo equivalente formato da $E_M$ in serie a $R_M$, e la tensione a vuoto tra A e B vale $E_M$ (con il segno dato dal verso scelto);
- un generatore di corrente porta direttamente la sua corrente $J$ al numeratore (con $+$ se entra nel nodo verso cui è orientata $E_M$);
- una resistenza in serie a un generatore ideale di corrente non entra nel denominatore, perché qualunque sia il suo valore la corrente del ramo resta $J$.

#figure(
  image("../figures/01.2/millman-ininfluenti.png", width: 38%),
  caption: [Componenti che non influenzano la formula di Millman (barrati in rosso).],
)

Nella figura i resistori barrati non entrano nella formula: quello in alto al centro è in serie a un generatore di corrente; quello in basso a destra è in parallelo a un generatore ideale di tensione (non cambia la tensione del ramo); quello orizzontale a sinistra collega tra loro due rami che contengono entrambi un generatore di tensione. Per l'ultimo caso, una resistenza in parallelo a un generatore di corrente, si trasforma il generatore reale di corrente in generatore di tensione e si applica la formula.

=== Esempio svolto 7 — Millman con tre rami

#figure(
  image("../figures/01.2/millman-esempio-tre-rami.png", width: 62%),
  caption: [Tre rami con E1, E2, E3 tra il nodo superiore A e il nodo inferiore B e generatore equivalente EM, RM.],
)

Nello schema i tre rami sono tutti tra il filo superiore (nodo A) e il filo inferiore (nodo B). Ricorda che il polo positivo è la barretta lunga: $E_1$ ha il polo positivo verso l'alto (verso A), mentre $E_2$ ed $E_3$ hanno il polo positivo verso il basso. Nel generatore equivalente a destra $E_M$ ha la barretta lunga in basso, quindi il suo polo positivo è rivolto verso B: $E_2$ ed $E_3$ sono concordi con $E_M$ (segno $+$), $E_1$ è discorde (segno $-$). Dati: $E_1 = 12 "V"$, $R_1 = 4 Omega$, $E_2 = 6 "V"$, $R_2 = 2 Omega$, $E_3 = 9 "V"$, $R_3 = 3 Omega$.
1. Conduttanze: $G_1 = 1\/4 = 0.25 "S"$, $G_2 = 1\/2 = 0.5 "S"$, $G_3 = 1\/3 approx 0.333 "S"$; somma $sum G = 3\/12 + 6\/12 + 4\/12 = 13\/12 "S"$.
2. Numeratore: $-E_1 G_1 + E_2 G_2 + E_3 G_3 = -12 dot 1\/4 + 6 dot 1\/2 + 9 dot 1\/3 = -3 + 3 + 3 = 3 "A"$.
3. Risultato:
  $ E_M = 3 / (13 \/ 12) = 36 / 13 approx 2.77 "V" , quad R_M = 12 / 13 approx 0.923 Omega $
4. Poiché $E_M$ ha il polo positivo verso B, a vuoto il nodo B è più alto di A: $V_(A B) = -E_M approx -2.77 "V"$.

= 6. Il Generatore Prevalente

Quando un generatore ideale di tensione e un generatore ideale di corrente sono collegati direttamente tra loro, uno dei due impone la propria grandezza a tutto ciò che gli sta accanto: diciamo che prevale.

#analogia-box("Analogia: il semaforo e la salita")[
  Un'auto che deve passare da un semaforo a senso unico alternato (che decide quante auto passano al minuto, come un generatore di corrente) e poi da una salita (che aggiunge un dislivello, come un generatore di tensione) passa al ritmo deciso dal semaforo: la salita cambia solo la fatica, non il numero di auto. Viceversa, due strade affiancate che collegano le stesse due quote (parallelo) hanno lo stesso dislivello, deciso dalla quota fissa (il generatore di tensione), qualunque sia il traffico.
]

Le due regole da ricordare:
1. Il generatore ideale di corrente prevale su tutto ciò che ha in serie: la corrente del ramo è $J$, qualunque cosa ci sia in serie (resistori o generatori di tensione).
2. Il generatore ideale di tensione prevale su tutto ciò che ha in parallelo: la tensione tra i due nodi è $E$, qualunque cosa ci sia in parallelo (resistori o generatori di corrente).

Conseguenza pratica per il calcolo delle correnti e delle tensioni del resto della rete: un generatore di tensione in serie a un generatore ideale di corrente si può eliminare (sostituendolo con un cortocircuito); un generatore di corrente in parallelo a un generatore ideale di tensione si può eliminare (sostituendolo con un circuito aperto). Attenzione però: il generatore eliminato esiste ancora fisicamente, scambia potenza e va considerato nel bilancio delle potenze.

== 6.1 E e J in serie

#testo-figura(
  "../figures/01.2/prevalente-serie-ej.png",
  [E in serie a J che alimentano R.],
  img-width: 30%,
)[
  Nello schema a destra c'è una sola maglia: $J$ (freccia verso l'alto) spinge la corrente verso $E$, che a sua volta la porta al morsetto A; da A la corrente $I$ scende in $R$ e torna da B a $J$. Poiché c'è un solo percorso, la corrente è quella imposta dal generatore di corrente:
  $ I = J , quad V_(A B) = R J $
  La tensione ai capi di $J$ (morsetto superiore rispetto a B) si ricava con la legge di Kirchhoff alle tensioni lungo il ramo di sinistra:
  $ V_(A B) = E + V_J quad arrow.r.double quad V_J = R J - E $
  $E$ non cambia la corrente, cambia solo la tensione ai capi di $J$.
]

=== Esempio svolto 8 — E e J in serie

Nello schema della sezione 6.1 prendiamo $E = 10 "V"$ (barretta lunga in alto, polo positivo verso A), $J = 2 "A"$ e $R = 3 Omega$.
1. Corrente: $I = J = 2 "A"$. Tensione sul carico: $V_(A B) = R J = 3 dot 2 = 6 "V"$.
2. Tensione su $J$: $V_J = V_(A B) - E = 6 - 10 = -4 "V"$.
3. Potenze in convenzione dell'utilizzatore: $P_R = R J^2 = 3 dot 4 = 12 "W"$ (assorbita). In $E$ la corrente entra dal polo negativo, quindi la corrente entrante nel polo positivo è $-2 "A"$ e $P_E = 10 dot (-2) = -20 "W"$ (erogata). In $J$ la corrente entrante nel morsetto superiore è $-2 "A"$, quindi $P_J = V_J dot (-2) = (-4) dot (-2) = +8 "W"$: il generatore di corrente qui assorbe potenza.
4. Bilancio: $-20 + 8 + 12 = 0 "W"$. Verificato.

== 6.2 E e J in parallelo

#testo-figura(
  "../figures/01.2/prevalente-parallelo-ej.png",
  [E in parallelo a J che alimentano R.],
  img-width: 44%,
)[
  Nello schema a destra $E$ e $J$ sono collegati tra gli stessi nodi A e B, insieme al carico $R$. La tensione è quella imposta dal generatore di tensione:
  $ V_(A B) = E , quad I = E / R $
  La corrente del generatore di tensione si ottiene con la legge di Kirchhoff alle correnti al nodo A:
  $ I_E + J = I quad arrow.r.double quad I_E = E / R - J $
]

$J$ non cambia la tensione, cambia solo la corrente che deve fornire il generatore di tensione.

=== Esempio svolto 9 — E e J in parallelo

Nello schema della sezione 6.2 prendiamo $E = 12 "V"$, $J = 2 "A"$ e $R = 4 Omega$.
1. Tensione: $V_(A B) = E = 12 "V"$. Corrente nel carico: $I = 12 \/ 4 = 3 "A"$.
2. Corrente del generatore di tensione: $I_E = I - J = 3 - 2 = 1 "A"$.
3. Potenze in convenzione dell'utilizzatore: $P_R = 12 dot 3 = 36 "W"$; $P_E = 12 dot (-1) = -12 "W"$; $P_J = 12 dot (-2) = -24 "W"$. Bilancio: $36 - 12 - 24 = 0 "W"$.

== 6.3 Prevalenza e spostamento insieme

#figure(
  image("../figures/01.2/prevalente-fig11-12.png", width: 54%),
  caption: [Due rami equivalenti: J#sub[sk] in parallelo al solo R#sub[k] (a sinistra) e J#sub[sk] in parallelo alla serie V#sub[sk]–R#sub[k] (a destra).],
)

Le due regole del generatore prevalente servono spesso insieme allo spostamento dei generatori (che vedremo nel prossimo capitolo). Nella figura i due rami, percorsi dalla corrente $J_k$ con tensione $V_k$ ai capi, contengono un generatore di tensione $V_(s k)$, una resistenza $R_k$ e un generatore di corrente $J_(s k)$: a sinistra $J_(s k)$ è in parallelo solo a $R_k$, a destra è in parallelo alla serie di $V_(s k)$ e $R_k$. I due rami sono equivalenti, e la figura seguente mostra come si passa dall'uno all'altro.

#figure(
  image("../figures/01.2/prevalente-fig13-14.png", width: 54%),
  caption: [Passaggi intermedi: generatore di tensione in serie a J#sub[sk] (a sinistra) e generatore di corrente in parallelo a V#sub[sk] (a destra), entrambi evidenziati in rosso.],
)

1. Da sinistra a destra: si applica lo spostamento al generatore $V_(s k)$, così una sua copia (in rosso nello schema a sinistra) finisce in serie a $J_(s k)$, che ora è collegato al morsetto superiore. Questa copia è in serie a un generatore ideale di corrente, quindi si elimina: si ottiene il ramo a destra della figura precedente.
2. Da destra a sinistra: si sposta $J_(s k)$ ponendone una copia in parallelo a ogni elemento della maglia (schema a destra). La copia in rosso è in parallelo al generatore ideale di tensione $V_(s k)$, quindi si sostituisce con un circuito aperto: si ottiene il ramo a sinistra della figura precedente.

= 7. Spostamento dei Generatori

A volte un generatore ideale si trova in una posizione scomoda: un generatore di tensione senza resistenza in serie, oppure un generatore di corrente senza resistenza in parallelo, non si può trasformare con l'equivalenza $E = R J$. Lo spostamento permette di portare il generatore in un punto più comodo senza cambiare le tensioni e le correnti del resto della rete.

== 7.1 Spostamento di un generatore ideale di tensione

#analogia-box("Analogia: una pompa sul collettore o una pompa per ogni ramo")[
  Una pompa montata sul collettore, cioè sul tubo comune da cui partono due rami, dà la stessa spinta a entrambi i rami. Se togli quella pompa, ricolleghi il collettore direttamente e monti una pompa identica all'inizio di ciascun ramo, ogni ramo riceve ancora la stessa spinta: per l'acqua che scorre nei rami non è cambiato nulla. L'equivalenza vale per i rami, non per le pompe: ora le pompe sono due e ciascuna spinge solo l'acqua del proprio ramo.
]


#figure(
  image("../figures/01.2/spostamento-e-principio.png", width: 48%),
  caption: [Schema 1: generatore ideale E tra i nodi A e B, a cui sono collegate la rete M e la rete N.],
)

Nello schema 1 il generatore $E$ è collegato tra i nodi A e B, e a quei nodi sono collegate anche due reti qualunque M ed N. Il generatore impone $V_(A B) = E$ a entrambe le reti.

#coppia-figure(
  "../figures/01.2/spostamento-e-passo2.png",
  [Schema 2: E spostato nei due rami che arrivano al nodo A.],
  "../figures/01.2/spostamento-e-passo3.png",
  [Schema 3: le due reti diventano indipendenti, unite solo in B.],
)

La regola: si elimina il generatore dal suo ramo, sostituendolo con un cortocircuito, e si inserisce un generatore uguale in ciascuno degli altri rami che confluiscono nel nodo A, con polarità tale che ogni rete continui a vedere la stessa tensione $V_(A B) = E$ (in pratica facciamo scorrere il generatore dentro tutti i rami del nodo). Nello schema 2 i due generatori stanno nei rami che vanno verso la rete M e verso la rete N, con il $+$ rivolto verso la rete. Il cortocircuito centrale, nello schema 3, collega due punti che si trovano già allo stesso potenziale e non porta corrente, quindi si può togliere: la rete si separa in due reti più semplici collegate in un solo punto (B).

Perché funziona: le equazioni ai nodi non cambiano, e in ogni maglia che attraversa due rami del nodo compaiono due generatori uguali e opposti che si annullano.

#figure(
  image("../figures/01.2/spostamento-e-taglio.png", width: 62%),
  caption: [Spostamento attraverso un insieme di taglio: un generatore su un ramo diventa tre generatori uguali sui tre rami tagliati.],
)

La regola vale per qualunque insieme di taglio, cioè per qualunque superficie chiusa (la linea rossa tratteggiata) che taglia il ramo del generatore: il generatore si elimina dal suo ramo e se ne mette una copia uguale, con la stessa polarità rispetto alla superficie, in ciascuno degli altri rami tagliati. Nella figura il generatore sul primo filo diventa tre generatori uguali sui tre fili rimanenti.

#figure(
  image("../figures/01.2/spostamento-e-esempio.png", width: 52%),
  caption: [Esempio: il generatore e1 tra due nodi (a sinistra) viene fatto scorrere nei tre rami del nodo di destra (a destra).],
)

Nell'esempio della figura il generatore $e_1$ collega due nodi, ciascuno con tre altri rami. Nello schema di destra $e_1$ è stato eliminato (i due nodi si fondono in uno) e una sua copia è stata inserita in ognuno dei tre rami che uscivano dal nodo di destra, con il $-$ verso il nodo e il $+$ verso l'esterno, esattamente come $e_1$ aveva il $-$ verso il nodo di sinistra e il $+$ verso quello di destra.

=== Esempio svolto 10 — Spostamento di un generatore di tensione

Nello schema 1 prendiamo $E = 12 "V"$, e come reti M ed N due resistori $R_M = 4 Omega$ e $R_N = 6 Omega$ collegati tra A e B.
1. Prima dello spostamento: entrambi i resistori hanno $V_(A B) = 12 "V"$, quindi $I_M = 12 \/ 4 = 3 "A"$, $I_N = 12 \/ 6 = 2 "A"$, e il generatore eroga $3 + 2 = 5 "A"$.
2. Dopo lo spostamento (schema 3): due maglie separate, ciascuna con un generatore da $12 "V"$. Nella maglia di sinistra $I_M = 12 \/ 4 = 3 "A"$, in quella di destra $I_N = 12 \/ 6 = 2 "A"$. Tensioni e correnti dei resistori sono identiche: lo spostamento non ha cambiato nulla per le due reti.

== 7.2 Spostamento di un generatore ideale di corrente

#analogia-box("Analogia: un corriere sostituito da due corrieri")[
  Un corriere porta ogni giorno 10 pacchi dal magazzino B al magazzino A. Lo sostituisci con due corrieri: il primo porta 10 pacchi da B a un terzo magazzino C, il secondo porta 10 pacchi da C ad A. Il magazzino A riceve ancora 10 pacchi, B ne spedisce ancora 10, e C ne riceve e ne spedisce lo stesso numero, quindi il suo saldo non cambia. I magazzini sono i nodi, i corrieri sono i generatori di corrente $I$, il saldo di ogni magazzino è la legge di Kirchhoff alle correnti. Come per la pompa, l'equivalenza vale per il resto della rete, non per i due generatori.
]


#coppia-figure(
  "../figures/01.2/spostamento-j-principio.png",
  [Schema 1: generatore I tra i nodi A e B.],
  "../figures/01.2/spostamento-j-dopo.png",
  [Schema 2: due generatori I con un morsetto comune nel nodo C.],
)

Nello schema 1 il generatore di corrente $I$ collega i nodi A e B e spinge la corrente verso A. La regola: si elimina il generatore lasciando scollegati A e B, poi si crea un nuovo percorso da B ad A passando per un altro nodo C, con due generatori uguali $I$ in serie che hanno il morsetto comune in C. Il verso deve rispettare quello del generatore eliminato: in A deve entrare la corrente $I$, da B deve uscire la corrente $I$. Nello schema 2 il generatore di sinistra porta $I$ da C ad A, quello di destra porta $I$ da B a C.

Perché funziona: nel nodo A entra ancora $I$, dal nodo B esce ancora $I$, e nel nodo intermedio C un generatore entra e l'altro esce, quindi la legge di Kirchhoff alle correnti non cambia in nessun nodo. Per questo lo spostamento si chiama anche duplicazione dei generatori.

#figure(
  image("../figures/01.2/spostamento-j-esempio.png", width: 60%),
  caption: [Una maglia con un generatore di corrente (a sinistra) e la stessa maglia con il generatore spostato in parallelo a ogni altro elemento (a destra).],
)

In generale il percorso può passare per tanti nodi: nella figura il generatore che si trova sul lato inferiore della maglia viene eliminato e se ne mette una copia in parallelo a ciascuno degli altri lati della maglia. Il vantaggio è che ora ogni generatore di corrente è in parallelo a un elemento: se quell'elemento è un resistore, la coppia diventa un generatore reale di corrente che si trasforma in generatore di tensione con $E = R J$.

=== Esempio svolto 11 — Spostamento di un generatore di corrente

Nello schema 1 prendiamo $I = 2 "A"$, come rete M un resistore $R_M = 6 Omega$ tra A e C e come rete N un resistore $R_N = 3 Omega$ tra B e C.
1. Prima dello spostamento: c'è una sola maglia (B → A → C → B) percorsa dalla corrente imposta di 2 A. Tensioni sui due resistori:
  $ V_(A C) = R_M I = 6 dot 2 = 12 "V" , quad V_(C B) = R_N I = 3 dot 2 = 6 "V" $
2. Dopo lo spostamento (schema 2): il generatore di sinistra porta 2 A da C ad A, e questa corrente torna a C attraversando il resistore da 6 ohm (nel resistore va quindi da A verso C); il generatore di destra porta 2 A da B a C, e questa corrente torna a B attraversando il resistore da 3 ohm (nel resistore va da C verso B). Le tensioni sono le stesse di prima:
  $ V_(A C) = 6 dot 2 = 12 "V" , quad V_(C B) = 3 dot 2 = 6 "V" $
3. Ora ciascuna coppia generatore di corrente più resistore in parallelo è un generatore reale, che si può trasformare in generatore di tensione:
  $ E_M = 6 dot 2 = 12 "V" , quad E_N = 3 dot 2 = 6 "V" $

= 8. Esercizio Completo d'Aula Passo-Passo

Mettiamo insieme generatore prevalente, legge di Ohm, leggi di Kirchhoff e convenzione dell'utilizzatore su un circuito con quattro generatori ideali.

Dati: due generatori di tensione da 10 V (E1) e 2 V (E2), due generatori di corrente da 2.5 A (J1) e 2 A (J2), e tre resistori il cui valore in ohm è uguale al loro indice: R1 = 1 ohm, R2 = 2 ohm e R3 = 3 ohm. Richiesta: calcolare la potenza di tutti i bipoli e verificare il bilancio.

#figure(
  image("../figures/01.2/esercizio-aula-schema.png", width: 72%),
  caption: [Circuito dell'esercizio con E1, J1, R3 tra i nodi A e B e il ramo destro R1, J2, E2, R2 tra A e B.],
)

Descrizione dello schema: il filo superiore evidenziato in rosso è un unico nodo A, il filo inferiore è il nodo B. Tra A e B ci sono tre rami verticali in parallelo: E1 (barretta lunga in alto, polo positivo verso A, con la corrente IE1 disegnata uscente verso A), J1 (freccia verso l'alto, spinge 2.5 A dentro A) e R3. A destra c'è un quarto ramo che parte da A e attraversa in serie R1, J2 (freccia verso sinistra, cioè verso R1 e A), il nodo D, il generatore E2 (polo positivo verso D), il nodo F e R2, tornando in B. La corrente su R2 è indicata con I12, da B verso F.

=== Passo 1 — Applicare le regole del generatore prevalente

- E1 è in parallelo a J1 e a R3: prevale, quindi la tensione tra A e B vale 10 V indipendentemente da J1.
- J2 è in serie a R1, E2 e R2 nel ramo destro: prevale, quindi la corrente del ramo vale 2 A indipendentemente da E2. Questa corrente va da B verso F, sale attraverso E2 fino a D, attraversa J2 verso sinistra e poi R1 fino ad A.
- E2 non influisce sulla corrente del ramo, ma esiste: è attraversato da corrente e scambia potenza.
In formule:
$ V_(A B) = E_1 = 10 "V" , quad I_(12) = J_2 = 2 "A" $

=== Passo 2 — Potenze dei resistori

$ P_(R 3) = V_(A B)^2 / R_3 = 10^2 / 3 = 100 / 3 approx 33.33 "W" $
$ P_(R 1) = R_1 J_2^2 = 1 dot 4 = 4 "W" , quad P_(R 2) = R_2 J_2^2 = 2 dot 4 = 8 "W" $

=== Passo 3 — Potenza di E2

In E2 la corrente sale da F (polo negativo) a D (polo positivo), cioè esce dal polo positivo. In convenzione dell'utilizzatore serve la corrente entrante nel polo positivo, che è l'opposto di quella del ramo:
$ P_(E 2) = E_2 dot (-J_2) = 2 dot (-2) = -4 "W" quad text("(erogata)") $

=== Passo 4 — Tensione e potenza di J2

Prendiamo B come riferimento (potenziale nullo) e chiamiamo X il nodo tra R1 e J2. Ricaviamo i potenziali passo per passo.
1. Su R2 la corrente va da B verso F, quindi il potenziale scende:
  $ V_F = V_B - R_2 J_2 = 0 - 4 = -4 "V" $
2. Attraversando E2 da F (polo negativo) a D (polo positivo) il potenziale sale di 2 V:
  $ V_D = V_F + E_2 = -4 + 2 = -2 "V" $
3. Su R1 la corrente va da X verso A, quindi X è più alto di A:
  $ V_X = V_A + R_1 J_2 = 10 + 2 = 12 "V" $
4. La tensione ai capi di J2 è la differenza tra X e D. La corrente esce da J2 dal lato di X, quindi la corrente entrante nel morsetto X è l'opposto di quella del ramo:
  $ V_(X D) = 12 - (-2) = 14 "V" , quad P_(J 2) = V_(X D) dot (-J_2) = 14 dot (-2) = -28 "W" quad text("(erogata)") $

=== Passo 5 — Corrente e potenza di E1 e di J1

Legge di Kirchhoff alle correnti al nodo A: entrano la corrente IE1 (da E1), quella di J1 e quella di J2 (dal ramo destro); esce la corrente di R3, che vale 10/3 A:
$ I_(E 1) + J_1 + J_2 = 10 / 3 quad arrow.r.double quad I_(E 1) = 10 / 3 - 2.5 - 2 = -7 / 6 approx -1.17 "A" $
Il segno negativo dice che la corrente in E1 in realtà entra dal polo positivo. In convenzione dell'utilizzatore la corrente entrante nel polo positivo è quindi +7/6 A:
$ P_(E 1) = E_1 dot (-I_(E 1)) = 10 dot 7 / 6 approx +11.67 "W" quad text("(assorbita)") $
Per J1 la tensione è quella tra A e B (10 V) e la corrente entrante nel morsetto A è l'opposto della corrente impressa:
$ P_(J 1) = V_(A B) dot (-J_1) = 10 dot (-2.5) = -25 "W" quad text("(erogata)") $

=== Passo 6 — Bilancio delle potenze

$ sum P = P_(E 1) + P_(J 1) + P_(R 3) + P_(R 1) + P_(J 2) + P_(E 2) + P_(R 2) $
$ sum P = 11.67 - 25 + 33.33 + 4 - 28 - 4 + 8 = 0 "W" $
Il bilancio torna. Osserva il risultato più istruttivo: E1 è un generatore, ma in questo circuito assorbe potenza, perché J1 e J2 spingono nel nodo A più corrente di quella che R3 riesce a smaltire.

= Bibliografia

Materiale didattico ufficiale del corso `[1945]` Elettrotecnica (UniME, Prof. B. Azzerboni — programma solo monofase) utilizzato per la stesura e gli schemi di questa dispensa:
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=1")[B. Azzerboni, _Generatori indipendenti_ (`teoria-02-generatori-indipendenti.pdf`), pp. 1–24.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=1")[B. Azzerboni, _Spostamento dei generatori_ (`teoria-03-spostamento-generatori.pdf`), pp. 1–8.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-01-Reti-DC.pdf#page=28")[Appunti di lezione — Blocco 01 Reti DC (`Sofia-Gregorio-Blocco-01-Reti-DC.pdf`), pp. 28–35.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-01-Reti-DC.pdf#page=3")[Appunti integrativi — Blocco 01 Reti DC (`Docsity-Blocco-01-Reti-DC.pdf`), pp. 3–14.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[Archivio correzioni d'esame (`errata-compiti.pdf`), p. 1.]
