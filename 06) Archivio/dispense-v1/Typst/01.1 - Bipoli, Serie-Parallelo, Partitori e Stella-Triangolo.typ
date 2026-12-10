#import "_stile.typ": *

#show: dispensa-doc.with(
  short-title: "Blocco 01 · Sottoblocco 01.1 · Solo Monofase",
  title: "Bipoli, Serie/Parallelo, Partitori e Stella-Triangolo",
  subtitle: "Dispensa completa da zero — [1945] Elettrotecnica (UniME, Prof. B. Azzerboni)",
)

= 1. Grandezze Fondamentali, Bipoli e Convenzioni dei Segni

Un circuito elettrico è una connessione di dispositivi che permette di trasferire energia elettrica da uno o più generatori (che mettono in moto le cariche) a uno o più utilizzatori (che trasformano l'energia elettrica in calore, luce o lavoro meccanico). Perché ci sia trasferimento continuo di energia serve sempre un percorso chiuso.

#analogia-box("Analogia: il circuito idraulico chiuso")[
  Immagina un impianto di tubi pieno d'acqua: una pompa spinge l'acqua (il generatore), i tubi la trasportano (i conduttori) e una strettoia o una turbina oppone resistenza al passaggio (il resistore o utilizzatore). La differenza di pressione tra due punti del tubo corrisponde alla tensione V, la portata d'acqua che passa ogni secondo attraverso una sezione del tubo corrisponde alla corrente I.
]

== 1.1 Corrente, tensione, potenza e parametri concentrati

1. Corrente elettrica $I$: è la quantità di carica elettrica $q$ che attraversa la sezione di un conduttore nell'unità di tempo. Si misura in ampere (A), dove $1 "A" = 1 "C" \/ "s"$:
   $ I = (dif Q) / (dif t) $
   Il verso della corrente in un circuito si sceglie arbitrariamente con una freccia. Se alla fine dei calcoli ottieni un numero negativo (per esempio $I = -2 "A"$), non hai sbagliato: significa semplicemente che le cariche positive si muovono nel verso opposto alla freccia che avevi disegnato.

2. Tensione o differenza di potenziale $V_(A B)$: è il lavoro compiuto dal campo elettrico per spostare la carica elettrica unitaria dal punto A al punto B. Si misura in volt (V), dove $1 "V" = 1 "J" \/ "C"$:
   $ V_(A B) = (dif W) / (dif q) $
   Poiché il campo elettrico stazionario è conservativo, il lavoro non dipende dal percorso seguito e vale sempre $V_(A B) = -V_(B A)$. Quando $V_(A B) = 0$, i punti A e B coincidono dal punto di vista elettrico.

3. Potenza elettrica $P$: è la velocità con cui l'energia $W$ viene scambiata (assorbita o erogata) da un dispositivo. Si misura in watt (W), dove $1 "W" = 1 "J" \/ "s"$:
   $ P = (dif W) / (dif t) = (dif W) / (dif q) dot (dif q) / (dif t) = V dot I $

4. Ipotesi di parametri concentrati: un circuito può essere rappresentato tramite bipoli (elementi con due morsetti) quando le sue dimensioni fisiche sono trascurabili rispetto alla minima lunghezza d'onda $lambda$ che investe il circuito. In questo regime non conta la forma geometrica del filo, ma solo la relazione tra tensione $V$ e corrente $I$ ai suoi due morsetti, detta caratteristica esterna $I = f(V)$.

== 1.2 Classificazione dei bipoli e legge di Ohm

Un dispositivo elettrico si classifica in base a tre criteri:
- numero di morsetti: bipoli (2 morsetti, come resistori e batterie), tripoli (3 morsetti), quadripoli (4 morsetti, come il trasformatore);
- comportamento energetico: bipoli attivi (generatori, in grado di fornire energia al resto del circuito) e bipoli passivi (utilizzatori, che assorbono energia);
- modello: ideali (senza perdite interne) oppure reali (con dissipazione interna); inoltre un bipolo è lineare se la sua caratteristica esterna è una retta passante per l'origine, e tempo-invariante se la caratteristica non cambia nel tempo.

Il bipolo passivo fondamentale è il resistore, caratterizzato dalla resistenza $R$ (in ohm, $Omega$) e dal suo inverso, la conduttanza $G = 1 \/ R$ (in siemens, S, oppure $Omega^(-1)$). Per un conduttore cilindrico di lunghezza $ell$, sezione $S$ e resistività $rho$ (che dipende dal materiale e dalla temperatura), vale la prima legge di Ohm:
$ R = rho ell / S $

Ai morsetti A e B di un resistore, tensione e corrente sono direttamente proporzionali (legge di Ohm):
$ V_(A B) = plus.minus R I $
Il segno è $+$ se la corrente $I$ va da A verso B (concorde con il verso di percorrenza da A a B), ed è $-$ se la corrente va da B verso A (discorde). Due casi limite di resistore compaiono in quasi tutti i compiti d'esame:
- cortocircuito ($R = 0$): la tensione ai capi è sempre nulla ($V_(A B) = 0$) per qualunque corrente $I$; elettricamente i due morsetti sono lo stesso punto;
- circuito aperto ($R -> infinity$): la corrente è sempre nulla ($I = 0$) per qualunque tensione $V_(A B)$, perché il percorso è interrotto.

== 1.3 Convenzioni di potenza e legge di Ohm generalizzata

Il prodotto $V dot I$ da solo dice quanta potenza è in gioco, ma non dice se il bipolo la sta erogando o assorbendo. Servono due convenzioni precise:
1. Convenzione dell'utilizzatore (c.u.): si moltiplica $V_(A B)$ per la corrente che entra nel morsetto positivo A. Se $P > 0$ il bipolo assorbe potenza (utilizzatore); se $P < 0$ il bipolo eroga potenza.
2. Convenzione del generatore (c.g.): si moltiplica $V_(A B)$ per la corrente che esce dal morsetto positivo A. Se $P > 0$ il bipolo eroga potenza; se $P < 0$ il bipolo assorbe potenza.

A parità di convenzione scelta su tutto il circuito, vale sempre il bilancio delle potenze: la somma algebrica di tutte le potenze dei bipoli è uguale a zero ($sum P_k = 0$). Per un resistore, in convenzione dell'utilizzatore $P_(R ("c.u.")) = R I^2 >= 0$: un resistore assorbe sempre potenza (effetto Joule).

#attenzione-box("Errore tipico: mescolare le due convenzioni nel bilancio")[
  Non calcolare mai la potenza del generatore in convenzione del generatore e quella dei resistori in convenzione dell'utilizzatore nello stesso bilancio, altrimenti otterresti una somma diversa da zero. Scegli una sola convenzione (all'esame si usa quasi sempre la convenzione dell'utilizzatore) e applicala a tutti i bipoli.
]

Quando tra due punti A e B non c'è una sola resistenza ma un ramo con un generatore di tensione $E$ e una resistenza $R$ in serie (ad esempio un generatore reale), si applica la legge di Ohm generalizzata:
$ V_(A B) = plus.minus E plus.minus R I $

#figure(
  image("../figures/01.1/ohm-generalizzata.png", width: 84%),
  caption: [I quattro casi della legge di Ohm generalizzata per il ramo A–B con generatore E e resistore R.],
)

Osserva attentamente i quattro schemi della figura qui sopra percorrendo sempre il ramo dal morsetto A verso il morsetto B:
- nei casi 1 e 2 il polo positivo (barretta lunga) di $E$ è rivolto verso A, quindi andando da A a B si scende di potenziale e il termine del generatore entra con $+E$; nel caso 1 la corrente $I$ scende da A verso B (concorde col percorso, quindi $+R I$), mentre nel caso 2 sale da B verso A (discorde, quindi $-R I$);
- nei casi 3 e 4 il generatore è capovolto (polo negativo in alto verso A), quindi andando da A a B il generatore entra con $-E$; ancora una volta $+R I$ nel caso 3 (corrente concorde verso il basso) e $-R I$ nel caso 4 (corrente discorde verso l'alto).

=== Esempio svolto 1 — Verso arbitrario della corrente e calcolo delle potenze

#figure(
  image("../figures/01.1/esempio1-verso-arbitrario.png", width: 82%),
  caption: [Circuito elementare E = 10 V, R = 5 ohm risolto con i due possibili versi arbitrari della corrente I.],
)

Guarda i due circuiti nella figura qui sopra: rappresentano lo stesso identico circuito fisico (un generatore ideale $E = 10 "V"$ con morsetto positivo in A e negativo in B collegato a un resistore $R = 5 Omega$), ma cambiamo la freccia scelta per la corrente $I$:
1. Schema in alto (freccia di $I$ uscente da A verso $R$): sul generatore $V_(A B) = E = 10 "V"$, mentre sul resistore la corrente scende da A verso B quindi $V_(A B) = +R I$. Uguagliando le due espressioni: $E = R I$, da cui $I = E \/ R = 10 \/ 5 = +2 "A"$.
2. Schema in basso (freccia di $I$ rivolta nel verso opposto, da $R$ verso A): sul generatore resta $V_(A B) = 10 "V"$, mentre sul resistore la corrente sale da B verso A quindi $V_(A B) = -R I$. Uguagliando si ottiene $I = -E \/ R = -2 "A"$: stesso identico flusso fisico (2 A che escono dal polo positivo A).
3. Calcolo delle potenze in convenzione dell'utilizzatore (corrente entrante nel morsetto $+$ A): nel resistore entra $+I$, quindi $P_(R ("c.u.")) = V_(A B) dot I = 10 dot 2 = +20 "W"$ (potenza assorbita); nel generatore entra $-I$, quindi $P_(E ("c.u.")) = V_(A B) dot (-I) = 10 dot (-2) = -20 "W"$ (potenza erogata). Verifica del bilancio: $P_E + P_R = -20 + 20 = 0 "W"$.

= 2. Equivalenza tra Rete e Bipolo, Serie e Partitore di Tensione

Spesso in una rete complessa non interessa conoscere la corrente in ogni singolo ramo interno, ma solo cosa accade ai due morsetti esterni A e B dove colleghiamo un generatore o un carico. Una rete è equivalente a un bipolo quando, vista dai morsetti esterni A e B, presenta la stessa tensione $V_(A B)$ e la stessa corrente $I$ della rete originaria: il resto del circuito non si accorge della sostituzione.

#figure(
  image("../figures/01.1/generatore-prova-vp.png", width: 72%),
  caption: [Equivalenza tra una rete passiva N e la sua resistenza equivalente mediante generatore di prova Vp.],
)

Come illustra la figura, se la rete $N$ è puramente passiva, la sua resistenza equivalente vista da A e B si può sempre definire operativamente collegando un generatore di tensione di prova $V_p$ tra i due morsetti, misurando la corrente $I_p$ che entra nel nodo A e calcolando il rapporto $R_("eq", A B) = V_p \/ I_p$.

#attenzione-box("Errore tipico: dimenticare da quali morsetti guardi la rete")[
  La resistenza equivalente non è una proprietà assoluta del circuito, ma dipende sempre dalla coppia di morsetti da cui la guardi. La stessa rete di resistori, collegando il generatore di prova tra due coppie diverse di nodi, presenta valori di $R_("eq")$ completamente differenti.
]

== 2.1 Resistori collegati in serie

#analogia-box("Analogia: due caselli autostradali uno dopo l'altro")[
  Se due caselli sono in fila sulla stessa corsia senza uscite intermedie, ogni auto che passa dal primo deve passare anche dal secondo: il flusso di auto (la corrente) è identico. Il ritardo totale (la caduta di tensione totale) è la somma dei ritardi ai due caselli.
]

Definizione: due o più bipoli sono collegati in serie se sono percorsi dalla medesima corrente $I$ (condividono un morsetto a cui non è collegato nessun altro ramo). In generale ai loro morsetti insiste una differenza di potenziale diversa (può essere uguale solo se le resistenze hanno lo stesso valore).

#figure(
  image("../figures/01.1/serie-resistori.png", width: 60%),
  caption: [Collegamento in serie di due resistori R1 e R2 (a sinistra) e bipolo equivalente R visto dai morsetti A–B (a destra).],
)

Guarda i due circuiti della figura qui sopra: a sinistra la stessa corrente $I$ che esce dal morsetto A attraversa in sequenza $R_1$ e poi $R_2$ senza incontrare deviazioni, ritornando al morsetto B; a destra l'intero ramo tra A e B è sostituito dall'unico resistore equivalente $R$. Scrivendo l'equazione alla maglia in senso orario a sinistra si ha $E = R_1 I + R_2 I = (R_1 + R_2) I$, mentre a destra si ha $E = R_("eq") I$. Affinché il generatore veda la stessa coppia $(E, I)$, deve valere per due e in generale per $n$ resistori in serie:
$ R_("eq") = R_1 + R_2 quad arrow.r.double quad R_("eq") = sum_(k=1)^n R_k $

== 2.2 Formula del partitore di tensione

Nella serie appena vista la corrente vale $I = E \/ (R_1 + R_2)$. Applicando la legge di Ohm ai capi di $R_1$ si ottiene $V_(R_1) = R_1 I$, da cui la formula del partitore di tensione:
$ V_(R_1) = E dot R_1 / (R_1 + R_2) , quad V_(R_2) = E dot R_2 / (R_1 + R_2) $
Per $n$ resistori in serie, la tensione ai capi del resistore $R_k$ è uguale alla tensione totale applicata alla serie moltiplicata per $R_k$ e divisa per la somma di tutti i resistori della serie. La tensione si concentra di più sul resistore più grande.

Quando vale e quando non vale: vale solo se i resistori sono effettivamente in serie (nessun altro ramo preleva corrente dal nodo intermedio tra $R_1$ e $R_2$). Se al nodo intermedio è collegato un terzo ramo percorso da corrente, non puoi applicare il partitore direttamente.

=== Esempio svolto 2 — Partitore di tensione

Con riferimento allo schema della serie nella figura qui sopra, supponiamo che il generatore valga $E = 24 "V"$ e alimenti in serie $R_1 = 4 Omega$ e $R_2 = 8 Omega$:
1. Resistenza equivalente della serie: $R_("eq") = R_1 + R_2 = 4 + 8 = 12 Omega$, corrente $I = E \/ R_("eq") = 24 \/ 12 = 2 "A"$.
2. Applicando il partitore di tensione ai due resistori della serie:
   $ V_(R_1) = 24 dot 4 / (4 + 8) = 8 "V" , quad V_(R_2) = 24 dot 8 / (4 + 8) = 16 "V" $
3. Controllo (legge di Kirchhoff alle tensioni): $V_(R_1) + V_(R_2) = 8 + 16 = 24 "V" = E$. Verificato.

= 3. Parallelo di Resistori, Partitore di Corrente e Casi Limite

== 3.1 Resistori collegati in parallelo

#analogia-box("Analogia: due casse aperte al supermercato")[
  Due casse poste fianco a fianco servono la stessa fila di clienti: la spinta ad attraversarle (differenza di potenziale) è la stessa per entrambe, ma i clienti (la corrente totale) si dividono. La maggior parte delle persone sceglie la cassa più veloce, cioè quella che oppone meno resistenza. Aprire una seconda cassa riduce sempre la resistenza complessiva.
]

Definizione: due o più bipoli sono collegati in parallelo se ai loro morsetti insiste la medesima differenza di potenziale $V_(A B)$ (hanno entrambi i morsetti in comune, collegati da cortocircuiti). In generale sono percorsi da correnti diverse.

#figure(
  image("../figures/01.1/parallelo-resistori.png", width: 78%),
  caption: [Collegamento in parallelo di due resistori R1 e R2 tra i nodi A e B (a sinistra) e bipolo equivalente R (a destra).],
)

Osserva lo schema a sinistra: entrambi i resistori $R_1$ e $R_2$ sono collegati direttamente tra il nodo superiore A e il nodo inferiore B, quindi sono sottoposti alla stessa tensione $E$. La corrente totale $I$ che arriva al nodo A si divide nei due rami $I_1 = E \/ R_1$ e $I_2 = E \/ R_2$. Per la prima legge di Kirchhoff al nodo A:
$ I = I_1 + I_2 = E / R_1 + E / R_2 = E (1 / R_1 + 1 / R_2) quad arrow.r.double quad E = I / (1 / R_1 + 1 / R_2) $
Confrontando con $E = R_("eq") I$ dello schema equivalente a destra si ottiene la formula generale per $n$ resistori in parallelo e quella rapida valida solo per due resistori:
$ R_("eq") = 1 / (sum_(k=1)^n 1 / R_k) , quad text("per 2 resistori: ") R_("eq") = (R_1 R_2) / (R_1 + R_2) $
La resistenza equivalente di un parallelo è sempre minore della più piccola tra le resistenze che lo compongono.

#attenzione-box("Errore tipico: estendere prodotto/somma a 3 resistori")[
  La formula $(R_1 R_2) \/ (R_1 + R_2)$ vale solo per due resistori. Non scrivere mai $(R_1 R_2 R_3) \/ (R_1 + R_2 + R_3)$: è dimensionalmente sbagliata (dà $Omega^2$ invece di $Omega$). Con 3 o più resistori usa sempre la somma dei reciproci oppure fai il parallelo due alla volta.
]

== 3.2 Formula del partitore di corrente e regola del segno

Nello schema in parallelo la tensione ai capi di A–B si può scrivere sia sul primo ramo ($V_(A B) = R_1 I_1$) sia sul parallelo equivalente ($V_(A B) = R_("eq") I$). Uguagliando $R_1 I_1 = R_("eq") I$ si ricava la formula generale (valida per qualsiasi numero di rami) e quella per 2 resistori:
$ I_1 = plus.minus I dot R_("eq") / R_1 , quad text("per 2 resistori: ") I_1 = plus.minus I dot R_2 / (R_1 + R_2) $
Osserva la differenza cruciale rispetto al partitore di tensione: per 2 resistori in parallelo, al numeratore compare la resistenza dell'altro ramo ($R_2$ per trovare $I_1$, $R_1$ per trovare $I_2$), perché la corrente preferisce passare dove la resistenza è minore.

Regola del segno: nella formula si mette il segno $+$ se la corrente cercata $I_1$ ha verso concorde con la corrente totale $I$ che entra nel parallelo (cioè $I$ entra nel nodo A e $I_1$ esce dal nodo A verso B, come nella figura precedente); si mette il segno $-$ se il verso di $I_1$ è opposto.

=== Esempio svolto 3 — Partitore di corrente

Con riferimento allo schema del parallelo tra i nodi A e B nella figura qui sopra, supponiamo che una corrente totale di 12 A entri nel nodo A e si divida sui due rami di 6 ohm e 3 ohm (entrambe le frecce rivolte da A verso B):
1. Calcoliamo la resistenza equivalente del parallelo (minore del resistore più piccolo) e le due correnti con segno positivo perché i versi sono concordi:
   $ R_("eq") = (6 dot 3) / (6 + 3) = 2 Omega , quad I_1 = 12 dot 3 / (6 + 3) = 4 "A" , quad I_2 = 12 dot 6 / (6 + 3) = 8 "A" $
2. Controllo immediato: la somma delle due correnti fa 4 + 8 = 12 A, e la tensione ai capi è identica sui due rami (6 per 4 = 24 V e 3 per 8 = 24 V). Se la freccia sul primo ramo fosse stata rivolta dal basso verso l'alto, il partitore avrebbe restituito −4 A.

== 3.3 Casi limite con cortocircuito e circuito aperto

Prima di impostare calcoli lunghi su una rete, controlla sempre se qualche resistore è in serie o in parallelo a un cortocircuito o a un circuito aperto.

#figure(
  image("../figures/01.1/casi-limite-cc-ca.png", width: 88%),
  caption: [I quattro casi limite di serie e parallelo tra un resistore R1, un cortocircuito e un circuito aperto.],
)

Leggendo i quattro schemi da sinistra verso destra nella figura qui sopra, applicando direttamente i partitori si ottengono risultati immediati:
1. Serie con cortocircuito (resistenza nulla): la resistenza equivalente rimane uguale a quella del resistore, e tutta la tensione applicata cade su di esso mentre sul corto la tensione è zero.
2. Serie con circuito aperto (resistenza infinita): il percorso è interrotto, quindi non circola corrente, sul resistore cade tensione nulla e tutta la tensione applicata si ritrova ai morsetti aperti.
3. Parallelo con cortocircuito (resistenza nulla): è il caso più frequente negli esercizi d'esame. La resistenza equivalente crolla a zero, tutta la corrente sceglie la via a resistenza nulla e il resistore in parallelo non è attraversato da corrente, quindi si elimina dallo schema.
4. Parallelo con circuito aperto (resistenza infinita): il ramo aperto non assorbe corrente, tutta la corrente attraversa il resistore e la resistenza equivalente rimane invariata.

== 3.4 Stessa rete vista da coppie di morsetti diverse

#figure(
  image("../figures/01.1/rete-tre-morsetti.png", width: 76%),
  caption: [La stessa rete resistiva R2..R6 alimentata dal generatore di prova Vp su tre diverse coppie di morsetti: A–C, B–F e B–D.],
)

=== Esempio svolto 4 — Stessa rete, tre resistenze equivalenti diverse

Prendiamo la rete nella figura qui sopra con valori da 2 a 6 ohm (cioè 2 ohm per R2, 3 ohm per R3, 4 ohm per R4, 5 ohm per R5 e 6 ohm per R6). Spostando il generatore di prova cambiano completamente serie e paralleli:
1. Morsetti A–C (schema in alto): partendo dal lato più lontano dai morsetti, i due resistori di destra R5 e R6 sono in serie (5 + 6 = 11 ohm); questa serie è in parallelo al ramo centrale R4 (circa 2.933 ohm); il risultato è in serie al ramo superiore R3 (circa 5.933 ohm); infine tutto è in parallelo a R2:
   $ R_("eq", A C) = {[(R_5 + R_6) parallel R_4] + R_3} parallel R_2 = 178 / 119 approx 1.50 Omega $
2. Morsetti B–F (schema centrale): ora il lato più lontano è a sinistra, dove R2 e R3 risultano in serie (2 + 3 = 5 ohm), in parallelo al ramo centrale R4 (circa 2.222 ohm), poi in serie al ramo inferiore R5 (circa 7.222 ohm) e infine in parallelo a R6:
   $ R_("eq", B F) = {[(R_2 + R_3) parallel R_4] + R_5} parallel R_6 = 390 / 119 approx 3.28 Omega $
3. Morsetti B–D (schema in basso): guardando la rete dal ramo centrale tra B e D, i tre percorsi — il ramo sinistro (5 ohm), il ramo centrale (4 ohm) e il ramo destro (11 ohm) — fanno tutti capo direttamente ai morsetti B e D, quindi sono tre rami in parallelo (nota: nello schema manoscritto compare una piccola svista di trascrizione sul ramo sinistro come R2 + R5 anziché R2 + R3):
   $ R_("eq", B D) = R_4 parallel (R_2 + R_3) parallel (R_5 + R_6) = 1 / (1/4 + 1/5 + 1/11) = 220 / 119 approx 1.85 Omega $

= 4. Induttori e Condensatori in Serie e in Parallelo

Le stesse regole di equivalenza ai morsetti si estendono agli altri due bipoli passivi fondamentali: l'induttore $L$ (misurato in henry, H) e il condensatore $C$ (misurato in farad, F). Fissarle adesso rende immediati i passaggi dei blocchi successivi su transitori e regime sinusoidale.

== 4.1 Induttori non accoppiati mutuamente

Un induttore si oppone alle variazioni di corrente secondo la legge $v_L = L (dif i) \/ (dif t)$.

#coppia-figure(
  "../figures/01.1/induttori-serie.png",
  [Induttori non accoppiati in serie e induttore equivalente.],
  "../figures/01.1/induttori-parallelo.png",
  [Induttori non accoppiati in parallelo e induttore equivalente.],
)

Confronta i due schemi affiancati:
- A sinistra (serie): la stessa corrente $I$ attraversa $L_1$ e $L_2$ passando per il nodo intermedio N; le tensioni ai capi si sommano, quindi le induttanze si sommano esattamente come le resistenze:
  $ L_("eq") = L_1 + L_2 + dots + L_n = sum_(k=1)^n L_k $
- A destra (parallelo): $L_1$ e $L_2$ sono compresi tra gli stessi nodi A e B (stessa tensione $E$), mentre al nodo A la corrente si divide in $I_1 + I_2$; derivando nel tempo si ottiene la stessa legge del reciproco dei resistori in parallelo:
  $ L_("eq") = 1 / (sum_(k=1)^n 1 / L_k) , quad text("per 2 induttori: ") L_("eq") = (L_1 L_2) / (L_1 + L_2) $

== 4.2 Condensatori

#analogia-box("Analogia: serbatoi d'acqua in parallelo vs in serie")[
  Un condensatore è un serbatoio di carica elettrica ($Q = C V$). Se colleghi due serbatoi affiancati in parallelo alla stessa pressione $V$, la capacità totale di accumulo si somma ($C_1 + C_2$). Se invece li metti in serie, la stessa carica $Q$ si distribuisce sulle armature e le tensioni si sommano, per cui la capacità equivalente diminuisce (regola del reciproco).
]

#coppia-figure(
  "../figures/01.1/condensatori-serie.png",
  [Condensatori in serie e capacità equivalente.],
  "../figures/01.1/condensatori-parallelo.png",
  [Condensatori in parallelo e capacità equivalente.],
)

Per i condensatori le formule sono esattamente duali (invertite) rispetto a resistori e induttori:
- Nello schema a sinistra (serie): la stessa corrente porta la stessa carica $Q$ sulle armature di $C_1$ e $C_2$, mentre la tensione totale è $V = Q \/ C_1 + Q \/ C_2$, quindi si sommano i reciproci:
  $ C_("eq") = 1 / (sum_(k=1)^n 1 / C_k) , quad text("per 2 condensatori: ") C_("eq") = (C_1 C_2) / (C_1 + C_2) $
- Nello schema a destra (parallelo): entrambi i condensatori sono tra i nodi A e B alla stessa tensione $V$ e la carica totale accumulata è $Q = Q_1 + Q_2 = (C_1 + C_2) V$, quindi le capacità si sommano direttamente:
  $ C_("eq") = C_1 + C_2 + dots + C_n = sum_(k=1)^n C_k $

=== Esempio svolto 5 — Induttori e condensatori in serie e in parallelo

Con riferimento agli schemi affiancati di induttori e condensatori nelle figure precedenti: dati $L_1 = 10 "mH"$ e $L_2 = 30 "mH"$, in serie valgono $L_("ser") = 10 + 30 = 40 "mH"$, in parallelo $L_("par") = (10 dot 30) \/ (10 + 30) = 300 \/ 40 = 7.5 "mH"$. Dati $C_1 = 6 mu"F"$ e $C_2 = 3 mu"F"$, in serie valgono $C_("ser") = (6 dot 3) \/ (6 + 3) = 18 \/ 9 = 2 mu"F"$, in parallelo $C_("par") = 6 + 3 = 9 mu"F"$.

== 4.3 Induttori accoppiati mutuamente (anteprima in regime sinusoidale)

Quando due avvolgimenti $L_1$ e $L_2$ sono vicini su uno stesso nucleo magnetico, la corrente che scorre nel primo induce una tensione anche nel secondo (e viceversa) tramite il coefficiente di mutua induzione $M$ (con $M_(12) = M_(21) = M$ per reciprocità). In regime sinusoidale a pulsazione $omega$, indicando con $j$ l'unità immaginaria, l'impedenza di ciascun ramo è $overline(Z)_1 = R_1 + j omega L_1$, $overline(Z)_2 = R_2 + j omega L_2$ e l'impedenza mutua è $overline(Z)_M = j omega M$.

#testo-figura(
  "../figures/01.1/mutui-serie.png",
  [Due rami accoppiati in serie (pallini concordi).],
  img-width: 38%,
)[
  Serie di due induttori accoppiati: nello schema a destra la corrente $I$ entra nel pallino di $L_1$, passa dal nodo N ed entra anche nel pallino di $L_2$. Poiché entra in entrambi i pallini, i flussi magnetici si sommano ($M > 0$) e il termine mutuo vale $+2 M$ (oppure $-2 M$ se un pallino è invertito):
  $ overline(Z)_("eq") = (R_1 + R_2) + j omega (L_1 + L_2 plus.minus 2 M) $
]

#testo-figura(
  "../figures/01.1/mutui-parallelo.png",
  [Due rami accoppiati in parallelo (pallini sui morsetti superiori).],
  img-width: 24%,
)[
  Parallelo di due induttori accoppiati: nello schema a destra le correnti $I_1$ e $I_2$ scendono entrambe dall'alto entrando nei pallini superiori dei due avvolgimenti ($M > 0$). Risolvendo il sistema ai due rami con la regola di Cramer si ottiene l'impedenza equivalente tra A e B (con $-$ al denominatore se $M > 0$, $+$ se $M < 0$):
  $ overline(Z)_("eq") = (overline(Z)_1 overline(Z)_2 - overline(Z)_M^2) / (overline(Z)_1 + overline(Z)_2 minus.plus 2 overline(Z)_M) $
]
Se i simboli complessi $j omega$ e $overline(Z)$ ti sembrano nuovi, per ora fissa il senso fisico del termine $plus.minus 2 M$ (interazione magnetica tra i due avvolgimenti): li riprenderemo con tutti gli esercizi nei blocchi sul regime sinusoidale e sui mutui accoppiamenti.

= 5. Trasformazione Stella-Triangolo ($Y arrow.l.r Delta$)

Capita spesso che una rete di resistori contenga un ponte o una maglia centrale in cui nessuna coppia di resistori è né in serie né in parallelo. In questi casi si usa la trasformazione Stella-Triangolo per sbloccare la semplificazione.

#analogia-box("Analogia: tre città con una rotonda centrale o con una circonvallazione")[
  Immagina tre città A, B e C. Puoi collegarle con tre strade che si incontrano in una rotonda centrale O (collegamento a Stella, detto anche a T), oppure con tre strade dirette da città a città lungo il perimetro (collegamento a Triangolo, detto anche a $Pi$). La trasformazione $Y arrow.l.r Delta$ calcola i valori delle tre strade che rendono identica la resistenza vista da chi viaggia tra A, B e C.
]

== 5.1 Riconoscimento e formule compatte

- Stella (o T): tre resistori $R_1, R_2, R_3$ hanno un morsetto in comune O (centro stella) e gli altri tre morsetti distinti A, B, C.
- Triangolo (o $Pi$): tre resistori $R_(A B), R_(A C), R_(B C)$ sono collegati a due a due tra tre morsetti distinti A, B, C formando una maglia chiusa.

#figure(
  image("../figures/01.1/stella-triangolo.png", width: 82%),
  caption: [Sovrapposizione geometrica e formule compatte per il passaggio Stella-Triangolo (con Rp) e Triangolo-Stella (con Rs).],
)

Guarda la sovrapposizione disegnata nella figura: ciascun lato del triangolo esterno (per esempio $R_(A B)$) unisce i vertici dei due rami interni della stella che arrivano in A e in B ($R_1$ e $R_2$); viceversa ciascun ramo della stella interna (per esempio $R_A$) esce dal vertice A tra i due lati adiacenti del triangolo ($R_(A B)$ e $R_(A C)$). Da qui nascono le formule compatte facilissime da ricordare senza errori:

1. Da Stella a Triangolo: calcola prima il parallelo ausiliario dei tre rami della stella (anche se fisicamente non sono in parallelo!):
   $ R_p = R_1 parallel R_2 parallel R_3 = 1 / (1/R_1 + 1/R_2 + 1/R_3) $
   Ogni lato del triangolo è il prodotto dei due rami della stella collegati ai suoi vertici, diviso questo parallelo ausiliario:
   $ R_(A B) = (R_1 R_2) / R_p , quad R_(A C) = (R_1 R_3) / R_p , quad R_(B C) = (R_2 R_3) / R_p $

2. Da Triangolo a Stella: calcola prima la somma ausiliaria dei tre lati del triangolo ($R_s = R_(A B) + R_(B C) + R_(A C)$). Ogni ramo della stella che parte da un vertice è il prodotto dei due lati del triangolo che convergono in quel vertice, diviso questa somma:
   $ R_A = (R_(A B) R_(A C)) / R_s , quad R_B = (R_(A B) R_(B C)) / R_s , quad R_C = (R_(A C) R_(B C)) / R_s $

3. Caso particolare (stelle o triangoli equilibrati, tutti i resistori uguali):
   $ R_Delta = 3 R_Y , quad R_Y = R_Delta / 3 $
   Controllo rapido a mente: passare da stella a triangolo fa sempre aumentare i valori delle resistenze (nel caso equilibrato triplicano); passare da triangolo a stella li fa sempre diminuire (si dividono per 3).

== 5.2 Parallelo diretto di due stelle

Se due stelle di centri A e B condividono gli stessi tre morsetti esterni e non esiste alcun generatore tra i due centri, puoi evitare di trasformare entrambe in triangolo e fare direttamente i tre paralleli ramo-ramo (primo ramo con quarto, secondo con quinto, terzo con sesto) se e solo se i due centri sono allo stesso potenziale. Ciò è sempre vero quando le stelle sono uguali oppure singolarmente equilibrate; se sono squilibrate, vale solo quando i rapporti tra rami corrispondenti coincidono:
$ R_4 / R_1 = R_5 / R_2 = R_6 / R_3 $

= 6. Esercizio Completo d'Aula Passo-Passo

Mettiamo ora insieme tutti gli strumenti visti fin qui (cortocircuito in parallelo, serie, parallelo, Stella-Triangolo, legge di Ohm generalizzata e potenze) su un circuito completo a nove resistori con generatore reale.

Dati: $E = 20 "V"$, $R_E = 0.5 Omega$, $R_i = i Omega$ (cioè $R_1 = 1 Omega, R_2 = 2 Omega, dots, R_9 = 9 Omega$). Richiesta: calcolare la corrente $I$ erogata dal generatore, la potenza generata $P_("gen")$ da $E$ e la potenza erogata $P_("erog")$ dal generatore reale $(E, R_E)$ in convenzione dell'utilizzatore.

#coppia-figure(
  "../figures/01.1/esercizio-stella-triangolo.png",
  [Circuito iniziale completo con generatore reale E, RE e rete R1..R9.],
  "../figures/01.1/esercizio-stella-triangolo-step1.png",
  [Passo 1: eliminato R8 e ridotti R25 e R79; resta esposta la stella R3, R4, R6.],
)

=== Passo 1 — Eliminazione del cortocircuito e prime riduzioni

Confronta i due schemi qui sopra (iniziale a sinistra, dopo il Passo 1 a destra):
- Guarda $R_8$ in basso a sinistra nello schema iniziale: entrambi i suoi morsetti sono collegati al nodo B tramite il filo inferiore privo di resistenze. $R_8$ è quindi in parallelo a un cortocircuito ($R_8 parallel R_("cc") = 0 Omega$), perciò nello schema a destra $R_8$ sparisce e tutti i punti B si fondono in un solo nodo.
- In alto a destra $R_2$ e $R_5$ condividono il nodo D senza altri rami, quindi nello schema a destra diventano l'unica resistenza serie $R_(25) = R_2 + R_5 = 2 + 5 = 7 Omega$.
- In basso a destra $R_7$ e $R_9$ sono entrambi tra i nodi B e F, quindi nello schema a destra si fondono nel parallelo:
  $ R_(79) = R_7 parallel R_9 = (7 dot 9) / (7 + 9) = 63 / 16 = 3.9375 Omega approx 3.94 Omega $

=== Passo 2 — Sblocco tramite trasformazione Stella $arrow.r$ Triangolo

Guarda ora lo schema a destra del Passo 1: tra i nodi C, B, F e il nodo centrale G restano $R_3 = 3 Omega$, $R_4 = 4 Omega$ e $R_6 = 6 Omega$, e nessuna coppia è più in serie o in parallelo. Riconosciamo la stella di centro G e vertici C, B, F e calcoliamo prima il parallelo ausiliario $R_p$:
$ R_p = 1 / (1/R_3 + 1/R_4 + 1/R_6) = 1 / (1/3 + 1/4 + 1/6) = 1 / ((4 + 3 + 2)/12) = 12 / 9 = 4 / 3 Omega approx 1.333 Omega $
Calcoliamo i tre lati del triangolo equivalente tra C, B e F (disegnati in verde nello schema qui sotto):
$ R_(C F) = (3 dot 6) / (4/3) = 13.50 Omega , quad R_(B F) = (4 dot 6) / (4/3) = 18.00 Omega , quad R_(C B) = (3 dot 4) / (4/3) = 9.00 Omega $

=== Passo 3 — Riduzione finale alla maglia singola

#testo-figura(
  "../figures/01.1/esercizio-stella-triangolo-step2.png",
  [Passo 2: triangolo verde RCF, RBF, RCB.],
  img-width: 38%,
)[
  Osservando il triangolo verde nello schema a destra, la rete si è completamente sbloccata: $R_(C F)$ è ora in parallelo a $R_(25)$ (entrambi tra C e F), mentre $R_(B F)$ è in parallelo a $R_(79)$ (entrambi tra B e F):
  $ R_(p 1) = (13.5 dot 7) / (13.5 + 7) = 189 / 41 approx 4.61 Omega $
  $ R_(p 2) = (18 dot 3.9375) / (18 + 3.9375) = 42 / 13 approx 3.23 Omega $
]
Il nodo F collega ora soltanto $R_(p 1)$ e $R_(p 2)$, che diventano la serie $R_s = R_(p 1) + R_(p 2) = 4.61 + 3.23 = 7.84 Omega$ (mostrata sul ramo destro dello schema qui sotto). Questa serie $R_s$ è compresa tra C e B, quindi è in parallelo con il lato verticale $R_(C B) = 9 Omega$:
$ R_(p 3) = R_s parallel R_(C B) = (7.8405 dot 9) / (7.8405 + 9) = 12537 / 2992 approx 4.19 Omega $
Infine $R_(p 3)$ resta in serie con $R_1 = 1 Omega$, chiudendo la riduzione alla maglia singola finale:
$ R_("eq") = R_(p 3) + R_1 = 4.19 + 1 = 5.19 Omega $

#figure(
  image("../figures/01.1/esercizio-stella-triangolo-step3.png", width: 76%),
  caption: [Passo 3: riduzioni successive fino alla maglia singola finale con Req = 5.19 ohm.],
)

=== Passo 4 — Calcolo di corrente, tensione ai morsetti e potenze
Dall'ultima maglia equivalente ($R_E I - E + R_("eq") I = 0$) ricaviamo subito la corrente $I$:
$ I = E / (R_("eq") + R_E) = 20 / (5.1902 + 0.5) = 20 / 5.6902 approx 3.51 "A" $
Applichiamo la legge di Ohm generalizzata sul ramo del generatore reale (da A verso B, con $I$ uscente da A quindi discorde col percorso A $arrow.r$ B):
$ V_(A B) = E - R_E I = 20 - 0.5 dot 3.5148 approx 18.24 "V" $
In convenzione dell'utilizzatore (corrente entrante nel morsetto $+$ A pari a $-I$):
$ P_("gen", E) = E (-I) = 20 dot (-3.5148) approx -70.30 "W" \
  P_("erog", E-R_E) = V_(A B) (-I) = 18.2426 dot (-3.5148) approx -64.12 "W" $
Controllo energetico: la potenza dissipata nella resistenza interna è $P_("diss", R_E) = R_E I^2 = 0.5 dot (3.5148)^2 approx +6.18 "W"$. Sommando la potenza erogata alla rete esterna ($64.12 "W"$) e quella persa internamente ($6.18 "W"$) si ottiene $64.12 + 6.18 = 70.30 "W"$, esattamente uguale alla potenza generata da $E$.

= Bibliografia

Materiale didattico ufficiale del corso `[1945]` Elettrotecnica (UniME, Prof. B. Azzerboni — programma solo monofase) utilizzato per la stesura e gli schemi di questa dispensa:
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=1")[B. Azzerboni, _Bipoli in serie ed in parallelo_ (`teoria-01-bipoli-serie-parallelo.pdf`), pp. 1–15.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-01-Reti-DC.pdf#page=1")[Appunti di lezione — Blocco 01 Reti DC (`Sofia-Gregorio-Blocco-01-Reti-DC.pdf`), pp. 1–26.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-01-Reti-DC.pdf#page=1")[Appunti integrativi — Blocco 01 Reti DC (`Docsity-Blocco-01-Reti-DC.pdf`), pp. 1–16.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[Archivio correzioni d'esame (`errata-compiti.pdf`), p. 1.]
