#import "_stile.typ": *

#show: dispensa-doc.with(
  short-title: "Blocco 01 · Sottoblocco 01.4 · Solo Monofase",
  title: "Sovrapposizione degli Effetti, Thévenin, Norton, Millman e Generatori Controllati",
  subtitle: "Dispensa completa da zero — [1945] Elettrotecnica (UniME, Prof. B. Azzerboni)",
  indice: true,
)

= 1. Sistemi Lineari e Principio di Sovrapposizione degli Effetti

Nelle dispense precedenti abbiamo ridotto resistori in serie o in parallelo e risolto reti generiche con Kirchhoff, potenziali nodali e correnti agli anelli. Quando però una rete ha più generatori, oppure vogliamo trovare la corrente o la tensione di un solo ramo senza risolvere l'intero sistema, usiamo quattro strumenti risolutivi rapidi: Sovrapposizione degli Effetti, Millman, Thévenin e Norton. Nell'ultima parte estenderemo tutti questi metodi anche alle reti con generatori controllati (dipendenti).

== 1.1 Caratteristica esterna, bipoli lineari e circuito lineare

#analogia-box("Analogia: la molla elastica ideale")[
  Immagina una molla ideale: se appendi 1 kg si allunga di 2 cm; con 2 kg si allunga di 4 cm; con 1 kg e 3 kg insieme si allunga di $2 + 6 = 8$ cm. L'allungamento è proporzionale al peso e con peso nullo vale zero. Un bipolo lineare funziona così: raddoppiando la causa raddoppia l'effetto, e la somma di due cause produce la somma dei due effetti.
]

Si chiama caratteristica esterna di un bipolo la curva che lega le sue grandezze esterne (tensione ai morsetti e corrente che lo attraversa). Un bipolo si dice lineare se la sua caratteristica esterna è una retta passante per l'origine ($y = k x$), che soddisfa additività $f(x_1 + x_2) = f(x_1) + f(x_2)$ e omogeneità $f(alpha x) = alpha f(x)$ per ogni $alpha in RR$.

#testo-figura(
  "../figures/01.4/01.4_fig01_caratteristica_r.png",
  [Resistore lineare: $v = R i$ (pendenza $R$ costante).],
  img-width: 24%,
)[
  I tre bipoli passivi fondamentali sono lineari quando i loro parametri ($R, L, C$) sono costanti:
  - Bipolo resistivo lineare (schema accanto): la tensione $v$ è proporzionale alla corrente $i$, cioè $v = R i$.
  - Bipolo induttivo lineare (sotto a sinistra): il flusso magnetico concatenato $phi_Sigma$ è proporzionale alla corrente $i$, cioè $phi_Sigma = L i$.
  - Bipolo capacitivo lineare (sotto a destra): la carica $q$ è proporzionale alla tensione $v$, cioè $q = C v$.
]

#coppia-figure(
  "../figures/01.4/01.4_fig02_caratteristica_l.png",
  [Induttore lineare: $phi_Sigma = L i$ ($L$ costante).],
  "../figures/01.4/01.4_fig03_caratteristica_c.png",
  [Condensatore lineare: $q = C v$ ($C$ costante).],
)

Commento delle figure: tutte e tre le caratteristiche sono rette per l'origine $(0, 0)$ a pendenza costante ($R$, $L$, $C$). Definiamo quindi circuito lineare (o rete lineare) una rete in cui tutti i bipoli sono lineari ($R$, $L$, $C$ a parametri costanti e generatori controllati lineari), fatta eccezione per i generatori indipendenti di tensione e di corrente: questi ultimi vengono esclusi perché svolgono il ruolo di cause (ingressi), mentre correnti e tensioni nei rami sono gli effetti (risposte) legati alle cause da equazioni lineari.

Richiamo algebrico: un'equazione lineare nelle $n$ incognite $x_1, dots, x_n$ ha forma $a_1 x_1 + dots + a_n x_n - b = 0$; un sistema lineare raccoglie $m$ equazioni con termini noti $b_i$ (che rappresentano i generatori indipendenti) e si dice omogeneo se tutti i $b_i = 0$.

== 1.2 Principio di Sovrapposizione degli Effetti (P.S.E.)

#analogia-box("Analogia: due persone che spingono lo stesso carrello")[
  Immagina un carrello su un binario spinto da due persone: Marco spinge a destra e Luca a sinistra. Puoi calcolare prima lo spostamento prodotto dal solo Marco (Luca fermo), poi quello prodotto dal solo Luca (Marco fermo) e infine sommare algebricamente i due effetti con segno $+$ a destra e $-$ a sinistra.
]

Enunciato generale: in un sistema fisico lineare l'effetto prodotto da più cause agenti contemporaneamente è uguale alla somma algebrica degli effetti prodotti da ciascuna causa agente separatamente dalle altre.

Enunciato per le reti elettriche: in una rete lineare, la corrente (o la tensione) in un qualsiasi ramo è uguale alla somma algebrica delle correnti (o tensioni) che ciascun generatore indipendente produrrebbe in quel ramo agendo da solo, mentre tutti gli altri generatori indipendenti sono resi passivi:
- Generatore indipendente di tensione ($E = 0$): si sostituisce la sola f.e.m. ideale con un cortocircuito (filo ideale); se reale, la sua resistenza interna $R$ in serie rimane al suo posto.
- Generatore indipendente di corrente ($J = 0$): si sostituisce il solo generatore ideale con un circuito aperto (ramo interrotto); se reale, la sua resistenza interna $R$ in parallelo rimane al suo posto.

#figure(
  image("../figures/01.4/01.4_fig04_passivazione_gen.png", width: 68%),
  caption: [Passivazione: a sinistra generatore reale di tensione (f.e.m. $E$ sostituita dal cortocircuito rosso tra A e B, resta $R$ tra B e C); a destra generatore reale di corrente ($J$ aperto tra i morsetti rossi, resta $R$ tra A e B).],
)

Commento della figura: nella coppia sinistra sparisce solo il simbolo di $E$ sostituito dal tratto rosso continuo, mentre $R$ rimane in serie; nella coppia destra il ramo di $J$ è interrotto (cerchietti rossi aperti), mentre $R$ rimane in parallelo tra A e B.

#attenzione-box("Errore tipico: mai sovrapporre le potenze e attenzione ai generatori reali")[
  1. Il P.S.E. vale solo per grandezze lineari (correnti e tensioni), mai per la potenza ($P = R I^2$ è quadratica: $R (I' + I'')^2 != R (I')^2 + R (I'')^2$). Trova prima la corrente totale $I = I' + I''$ e calcola $P = R I^2$ solo alla fine.
  2. Domanda d'orale: come si passiva un generatore reale di tensione? Si cortocircuita solo la f.e.m. ideale $E$, lasciando nel circuito la resistenza interna in serie.
]

== 1.3 Esempi svolti con il P.S.E.

=== Esempio svolto 1 — Rete a due maglie con due generatori di tensione

Consideriamo la rete con $E_1$ (a sinistra, $+$ in alto), $E_2$ (a destra, $+$ in alto) e $R_1, R_2, R_3$. I versi scelti nello schema a) sono: $I_1$ uscente da $E_1$ verso destra, $I_2$ uscente da $E_2$ verso sinistra, $I_3$ verso il basso in $R_3$.

#figure(
  image("../figures/01.4/01.4_fig05_esempio_pse_abc.png", width: 68%),
  caption: [a) Circuito completo; b) Solo $E_1$ attivo ($E_2$ in cortocircuito); c) Solo $E_2$ attivo ($E_1$ in cortocircuito).],
)

Commento della figura: nello schema b) spegnendo $E_2$ si ottiene $R_2 parallel R_3$ in serie con $R_1$ (nota che $I'_2$ punta a destra, opposta a $I_2$). Nello schema c) spegnendo $E_1$ si ottiene $R_1 parallel R_3$ in serie con $R_2$ ($I''_1$ punta a sinistra, opposta a $I_1$). Posto $Delta = R_1 R_2 + R_1 R_3 + R_2 R_3$:

1. Solo $E_1$ (schema b): $R_(e q 1) = R_1 + (R_2 R_3) slash (R_2 + R_3) = Delta slash (R_2 + R_3)$, quindi:
   $ I'_1 = (R_2 + R_3) / Delta E_1 , quad I'_2 = I'_1 dot R_3 / (R_2 + R_3) = R_3 / Delta E_1 , quad I'_3 = I'_1 dot R_2 / (R_2 + R_3) = R_2 / Delta E_1 $
2. Solo $E_2$ (schema c): per simmetria $R_(e q 2) = Delta slash (R_1 + R_3)$, quindi:
   $ I''_2 = (R_1 + R_3) / Delta E_2 , quad I''_1 = R_3 / Delta E_2 , quad I''_3 = R_1 / Delta E_2 $
3. Sovrapposizione algebrica rispetto ai versi dello schema a) ($+$ concorde, $-$ discorde):
   $ I_1 = I'_1 - I''_1 = ((R_2 + R_3) E_1 - R_3 E_2) / Delta , quad I_2 = -I'_2 + I''_2 = (-R_3 E_1 + (R_1 + R_3) E_2) / Delta $
   $ I_3 = I'_3 + I''_3 = (R_2 E_1 + R_1 E_2) / Delta $

Avvertenza sui partitori: quando usi un partitore di corrente o tensione in un circuito parziale, metti il segno meno se la grandezza incognita è orientata in verso opposto al flusso principale.

=== Esempio svolto 2 — Rete con generatore di tensione e generatore di corrente

#testo-figura(
  "../figures/01.4/01.4_fig05b_sg_pse_es2.png",
  [Circuito dell'Esempio 2: tre rami in parallelo tra A (sopra) e B (sotto) con generatore reale di tensione, resistore centrale e generatore di corrente.],
  img-width: 34%,
)[
  Commento dello schema: tra il nodo superiore A e il nodo inferiore B sono collegati tre rami in parallelo: a sinistra il generatore $E$ (positivo verso A) in serie a $R_E$; al centro il resistore $R$ percorso dalla corrente incognita $I_R$ diretta verso il basso (da A a B); a destra il generatore ideale di corrente $J$ con freccia verso l'alto (da B verso A).
]

- Solo generatore di corrente attivo (il generatore di tensione viene sostituito da un cortocircuito): i due resistori risultano in parallelo e ricevono la corrente entrante nel nodo A, quindi per il partitore la corrente verso il basso nel resistore centrale (concorde al verso scelto, segno positivo) vale:
  $ I'_R = J dot R_E / (R_E + R) $
- Solo generatore di tensione attivo (il generatore di corrente viene sostituito da un circuito aperto): il ramo destro si apre e resta un'unica maglia chiusa con i due resistori in serie. Orientando anche questo contributo verso il basso (concorde al verso scelto, segno positivo) si ottiene (mentre orientandolo verso l'alto si avrebbe il segno opposto e si sottrarrebbe, con risultato identico):
  $ I''_R = E / (R_E + R) $
- Sovrapposizione algebrica dei due contributi:
  $ I_R = I'_R + I''_R = (R_E J + E) / (R_E + R) $

Con lo stesso principio si verificano le prevalenze: in parallelo tra $E$ ideale e $J$ ideale si ha $V_(A B) = E + 0 = E$ ($E$ prevale); in serie si ha $I = 0 + J = J$ ($J$ prevale). Ricorda però che il generatore trascurato esiste comunque e scambia potenza!

= 2. Teorema di Millman e Millman 2.0

Quando una rete ha più rami in parallelo tra gli stessi due nodi A e B, il Teorema di Millman li sostituisce tutti con un unico generatore reale di tensione in un solo passaggio.

== 2.1 Teorema di Millman classico (rami con generatori reali di tensione)

#analogia-box("Analogia: la media pesata dei voti con i crediti universitari")[
  Immagina esami con voti diversi ($E_1, E_2, E_3$) e pesi in crediti diversi ($G_1 = 1/R_1, G_2 = 1/R_2, G_3 = 1/R_3$). Un ramo con resistenza piccola ha conduttanza grande (pesa come un esame da 12 CFU); un ramo con resistenza alta pesa pochissimo. La f.e.m. di Millman $E_M$ è la media pesata delle f.e.m. con pesi le conduttanze.
]

Enunciato (Millman classico): $N$ rami in parallelo tra A e B, ciascuno con un generatore reale di tensione ($E_k, R_k$), equivalgono a un unico generatore reale di tensione (generatore di Millman) con:
$ E_M = (sum_(k=1)^N plus.minus E_k / R_k) / (sum_(k=1)^N 1 / R_k) , quad R_M = 1 / (sum_(k=1)^N 1 / R_k) $

#figure(
  image("../figures/01.4/01.4_fig06_sg_millman_non_parallelo.png", width: 66%),
  caption: [Avvertenza: nella rete originale a sinistra $R_1$ e $R_2$ non sono in parallelo (i nodi interni F e G hanno $V_(F G) != 0$), ma nell'equivalente di Millman la resistenza interna vale comunque $R_M = R_1 parallel R_2$.],
)

Commento della figura: nella rete a sinistra $R_1$ e $R_2$ condividono solo il nodo B, mentre in alto terminano su F e G separati da $E_1$ ed $E_2$, quindi non sono in parallelo. Eppure l'equivalente di Millman ha resistenza $R_M = R_1 parallel R_2$.

#coppia-figure(
  "../figures/01.4/01.4_fig07_sg_millman_equivalenza.png",
  [Equivalenza di Millman per due rami tra A e B ($E_1$ con $+$ verso A, $E_2$ con $+$ verso B) $equiv$ ($E_M, R_M$).],
  "../figures/01.4/01.4_fig08_sg_millman_bipolo_aperto.png",
  [Rete chiusa su due nodi A e B vista come bipolo aperto ($I = 0$): $V_(A B) = E_M$ e non serve calcolare $R_M$.],
)

Dimostrazione per due rami (figura a sinistra, $E_M$ con $+$ verso A, corrente esterna $I$ entrante in A): per Ohm generalizzata $I_1 = (V_(A B) - E_1) slash R_1$ e $I_2 = (V_(A B) + E_2) slash R_2$. Dalla LKC $I = I_1 + I_2 = V_(A B) (1 slash R_1 + 1 slash R_2) - (E_1 slash R_1 - E_2 slash R_2)$, esplicitando $V_(A B)$ otteniamo:
$ V_(A B) = (E_1 / R_1 - E_2 / R_2) / (1 / R_1 + 1 / R_2) + 1 / (1 / R_1 + 1 / R_2) I = E_M + R_M I $

Regole operative:
- Segni al numeratore: fissato il $+$ di $E_M$ verso A, prende $+$ chi ha il $+$ verso A ($E_1$) e $-$ chi ha il $+$ verso B ($E_2$). Invertendo la polarità di $E_M$ cambiano tutti i segni al numeratore.
- Ramo puramente resistivo ($E_k = 0$): dà $0$ al numeratore, ma $1 slash R_k$ resta al denominatore.
- Bipolo aperto (figura a destra): se tutta la rete sta tra A e B ($I = 0$), allora $V_(A B) = E_M$ e non serve calcolare $R_M$. Se applichi Millman solo a un sottoinsieme dei rami, nell'equivalente scorre corrente ($I != 0$) e serve anche $R_M$.

== 2.2 Estensione Millman 2.0 (generatori di corrente e generatore ideale di tensione)

#analogia-box("Analogia: il rubinetto a portata fissa nel collettore")[
  Un tubo con pompa volumetrica a portata fissa (generatore ideale di corrente $J$) inietta nel collettore sempre la stessa portata $J$, anche se lungo il tubo c'è una strozzatura (resistenza in serie a $J$). Quando però spegniamo tutte le pompe per misurare la conduttanza del collettore, la pompa volumetrica spenta chiude del tutto il suo tubo: la sua conduttanza è zero e quel ramo non compare mai al denominatore.
]

#figure(
  image("../figures/01.4/01.4_fig09_sg_millman2_gen_corrente.png", width: 48%),
  caption: [Millman 2.0: rete tra A e B con generatori reali di tensione, ramo resistivo $R_3$ e generatore ideale di corrente $J$ (verso B), equivalente a ($E_M, R_M$) con $+$ verso B.],
)

Commento della figura: $E_2$ e $J$ spingono verso B (stesso verso del $+$ di $E_M$, quindi segno $+$ al numeratore), $E_1$ spinge verso A (segno $-$), $R_3$ dà $0$ al numeratore ma entra al denominatore.

Enunciato di Millman 2.0: dati $N$ rami in parallelo tra A e B contenenti generatori reali di tensione, resistori o generatori di corrente, essi equivalgono a $(E_M, R_M)$ dove:
- il numeratore di $E_M$ è la somma algebrica delle correnti di cortocircuito dei singoli rami ($plus.minus E_k slash R_k$ per rami con generatore reale di tensione, $0$ per rami resistivi, $plus.minus J_k$ per rami con generatore di corrente);
- il denominatore di $E_M$ è la somma delle conduttanze dei singoli rami resi passivi (e $R_M$ ne è l'inverso).

#attenzione-box("Errore tipico: resistenza in serie a J ideale e generatore ideale E in parallelo")[
  1. Resistore in serie a un generatore ideale di corrente $J$: al numeratore entra $plus.minus J$ (mai diviso per la resistenza!). Passivando il ramo, $J$ si apre ($R arrow infinity arrow.r.double G = 0$): la resistenza in serie a $J$ non compare mai né al numeratore né al denominatore di Millman (regola confermata anche negli errata d'esame).
  2. Generatore ideale di tensione $E$ in parallelo: Millman perde di valore sull'intero parallelo perché $E$ impone già $V_(A B) = E$. Per trovare la corrente in $E$, applica Millman solo agli altri rami escludendo $E$, ottenendo una singola maglia con $E_M, R_M$ ed $E$.
]

== 2.3 Esercizi d'aula con Millman (cascata, prevalenza, strumenti ideali)

=== Esercizio svolto 1 — Millman a cascata

Dati: $E_1 = 10$ V, $E_2 = 5$ V, $J = 1$ A, $R_1 = 2$ $Omega$, $R_2 = 1$ $Omega$, $R_3 = 10$ $Omega$, $R_4 = 20$ $Omega$. Calcolare $P_(R_4) = R_4 I_4^2$.

#testo-figura(
  "../figures/01.4/01.4_fig10_sg_es1_millman_cascata.png",
  [Circuito dell'Esercizio 1: nodi A (alto), C (sinistra) e B (tratto inferiore arancione); il contorno giallo evidenzia i due rami tra C e B.],
  img-width: 24%,
)[
  Commento dello schema: i due punti inferiori uniti dal filo orizzontale formano un unico nodo B. Tra C e B ci sono due rami in parallelo (il resistore centrale e il ramo inferiore con generatore e resistore in serie); tra A e B abbiamo il ramo sinistro in serie al blocco C–B, il ramo centrale con il quarto resistore e il ramo destro con il generatore di corrente verso l'alto. Riducendo prima il blocco inferiore con Millman e poi sommando in serie sul ramo sinistro, resteranno tre rami in parallelo tra A e B.
]

1. Millman 1 tra C e B (scegliendo il morsetto positivo verso B):
   $ E_(M 1) = (-E_2 / R_2) / (1 / R_2 + 1 / R_3) = (-5) / (11 / 10) = -50 / 11 approx -4.55 " V" , quad R_(M 1) = 10 / 11 approx 0.91 Omega $
2. Serie sul ramo sinistro tra A e B (morsetto positivo verso A):
   $ E_("sx") = E_1 - E_(M 1) = 10 + 50 / 11 = 160 / 11 " V" , quad R_("sx") = R_1 + R_(M 1) = 32 / 11 Omega $
3. Millman 2 su tutti e tre i rami tra A e B (bipolo aperto a corrente nulla, positivo verso A):
   $ V_(A B) = E_M = (E_("sx") / R_("sx") + J) / (1 / R_("sx") + 1 / R_4) = (5 + 1) / (11 / 32 + 1 / 20) = 6 / (63 / 160) = 320 / 21 approx 15.24 " V" $
4. Corrente nel quarto resistore e potenza dissipata:
   $ I_4 = V_(A B) / R_4 = 16 / 21 approx 0.762 " A" , quad P_(R_4) = R_4 I_4^2 = 20 dot (16 / 21)^2 = 5120 / 441 approx 11.61 " W" $

=== Esercizio svolto 2 — Rete con generatore ideale di tensione in parallelo (doppio metodo)

Dati: $E_1 = 20$ V, $E_2 = 3$ V, $R_1 = 1$ $Omega$, $R_2 = 5$ $Omega$, $J = 0.5$ A. Calcolare la potenza assorbita o erogata dal generatore ideale di tensione nella convenzione dell'utilizzatore (corrente entrante nel morsetto positivo).

#testo-figura(
  "../figures/01.4/01.4_fig11_sg_es2_millman_escluso_e2.png",
  [Circuito dell'Esercizio 2: quattro rami in parallelo tra A (sopra) e B (sotto), incluso il generatore ideale di tensione.],
  img-width: 34%,
)[
  Commento dello schema: tra i due nodi principali A e B sono collegati quattro rami in parallelo. Da sinistra troviamo un generatore reale di tensione, un generatore ideale di corrente verso l'alto, il generatore ideale di tensione con il morsetto positivo in alto e infine un resistore verticale. Poiché il terzo ramo è ideale, fissa direttamente la tensione tra A e B.
]

- Metodo 1 (Prevalenza e legge ai nodi): il generatore ideale impone direttamente la tensione tra i due nodi:
  $ V_(A B) = E_2 = 3 " V" , quad I_(R_2) = 3 / 5 = 0.6 " A" , quad I_1 = (20 - 3) / 1 = 17 " A" $
  Applicando la prima legge di Kirchhoff al nodo superiore A otteniamo la corrente cercata:
  $ I_2 = I_1 + J - I_(R_2) = 17 + 0.5 - 0.6 = 16.9 " A" $
- Metodo 2 (Millman sui tre rami escludendo il generatore ideale, poi legge alle maglie):
  $ E_M = (20 / 1 + 0.5) / (1 / 1 + 1 / 5) = 205 / 12 " V" , quad R_M = 5 / 6 Omega , quad I_2 = (E_M - E_2) / R_M = (205 / 12 - 3) / (5 / 6) = 16.9 " A" $
- Potenza in convenzione dell'utilizzatore (valore positivo, quindi potenza assorbita):
  $ P_(E_2) = E_2 I_2 = 3 dot 16.9 = 50.7 " W" $

=== Esercizio svolto 3 — Strumenti di misura ideali, stella-triangolo e tre Millman

#analogia-box("Analogia: il manometro e il contalitri nell'impianto idraulico")[
  Per misurare la pressione senza rubare acqua si usa un manometro in derivazione (parallelo) che non fa passare flusso: ecco il voltmetro ideale ($R_V arrow infinity$, circuito aperto). Per misurare la portata si inserisce un contalitri lungo il tubo (serie) che non oppone resistenza: ecco l'amperometro ideale ($R_A = 0$, cortocircuito).
]

Dati: $E_1 = 26$ V, $E_2 = 10$ V, $R_1 = R_2 = 1$ $Omega$, $R_3 = 1.237$ $Omega$, $R_4 = R_8 = 5$ $Omega$, $R_5 = R_6 = R_7 = 10$ $Omega$, $J = 0.5$ A. Calcolare la tensione letta dal voltmetro ideale in parallelo al quarto resistore e la corrente verso destra letta dall'amperometro ideale in serie all'ottavo resistore.

#coppia-figure(
  "../figures/01.4/01.4_fig12_sg_es3_strumenti_ideali.png",
  [Circuito originale con voltmetro ideale su $R_4$ e amperometro ideale in serie a $R_8$.],
  "../figures/01.4/01.4_fig12b_sg_es3_nodi.png",
  [Modello con strumenti sostituiti (voltmetro aperto, amperometro in corto) e nodi A, B, C, D, F evidenziati.],
)

Commento delle due figure: sostituendo il voltmetro con un circuito aperto e l'amperometro con un cortocircuito individuiamo i cinque nodi A (alto sinistra), B (sotto $R_4$), C (alto destra), D (centro della stella $R_5, R_6, R_7$) ed F (basso destra). I resistori $R_2$ e $R_3$ non sono in parallelo (i punti G e H hanno potenziali diversi) e $R_3 = 1.237$ $Omega$ è in serie a $J$, quindi scompare in Millman (dato esca).

1. Stella equilibrata trasformata in triangolo tra A, C ed F (tre resistori uguali al triplo del ramo a stella):
   $ R_(A C) = R_(A F) = R_(F C) = 3 dot 10 = 30 Omega $
2. Primo Millman tra B ed F (positivo verso B) e parallelo tra A e C:
   $ E_(M 1) = (E_2 / R_2 + J) / (1 / R_2) = 10.5 " V" , quad R_(M 1) = R_2 = 1 Omega , quad R_(8 A C) = 5 parallel 30 = 30 / 7 approx 4.286 Omega $

#figure(
  image("../figures/01.4/01.4_fig12c_sg_es3_riduzioni.png", width: 78%),
  caption: [Passi intermedi di riduzione: a sinistra dopo stella-triangolo, parallelo $R_(8 A C)$ e primo Millman ($E_(M 1), R_(M 1)$); a destra dopo il secondo Millman ($E_(M 2), R_(M 2)$) tra C ed F, lasciando tre rami in parallelo tra A ed F.],
)

3. Secondo Millman tra C ed F (positivo verso C) sul ramo destro $(E_1, R_1)$ e sul lato $R_(F C)$:
   $ E_(M 2) = (26 / 1) / (1 + 1 / 30) = 780 / 31 approx 25.16 " V" , quad R_(M 2) = 30 / 31 approx 0.968 Omega $
4. Terzo Millman sui tre rami residui tra A ed F (sinistro da $6$ $Omega$, centrale da $30$ $Omega$, destro da $1140 slash 217 approx 5.253$ $Omega$):
   $ V_(A F) = (10.5 / 6 + (780 / 31) / (1140 / 217)) / (1 / 6 + 1 / 30 + 217 / 1140) = 1491 / 89 approx 16.75 " V" $
5. Risalita tramite legge di Ohm generalizzata (con $I_(M 2)$ corrente nel ramo destro da A verso C):
   $ I_4 = (V_(A F) - E_(M 1)) / (R_4 + R_(M 1)) = 371 / 356 approx 1.042 " A" arrow.r.double V_(R_4) = R_4 I_4 = 1855 / 356 approx 5.21 " V" $
   $ I_(M 2) = (V_(A F) - E_(M 2)) / (R_(M 2) + R_(8 A C)) approx -1.601 " A" , quad V_(A C) = R_(8 A C) I_(M 2) approx -6.860 " V" $
   $ I_(R_8) = V_(A C) / R_8 = -1221 / 890 approx -1.37 " A" $

Osservazione sugli strumenti reali: se gli strumenti di misura non sono ideali, l'amperometro aggiunge una piccola resistenza in serie al proprio ramo (per esempio $0.5$ $Omega$, portando il ramo superiore a $5.5$ $Omega$) e il voltmetro introduce una resistenza finita in parallelo al resistore misurato (per esempio $50$ $Omega$ in parallelo a $5$ $Omega$, pari a circa $4.545$ $Omega$). Ripetendo lo stesso procedimento con questi due valori modificati si ottengono misure leggermente diverse:
$ V_(R_4) approx 4.73 " V" , quad I_(R_8) approx -1.34 " A" $

= 3. Teoremi di Thévenin e di Norton

Millman vale solo per rami in parallelo tra due nodi. Per una rete lineare con topologia qualunque vista da due morsetti A e B usiamo i teoremi di Thévenin e di Norton.

== 3.1 Principio e Teorema di Thévenin

#analogia-box("Analogia: la scatola nera dietro una presa di corrente")[
  Ai due fori di una presa di casa non importa quanti cavi o trasformatori ci siano dietro il muro: tutta quella rete complessa si comporta esattamente come una sola batteria (pari alla tensione a vuoto) in serie a una sola resistenza interna (quella vista a centrale spenta).
]

Definizioni preliminari per una rete lineare $N$ vista dai morsetti A e B:
- Tensione a vuoto $V_(A B(0))$ (o $E_0$, $V_(T h)$): differenza di potenziale $V_A - V_B$ con i morsetti A e B aperti.
- Corrente di cortocircuito $I_(c c)$: corrente da A verso B quando A e B sono uniti da un cortocircuito.

Enunciato (Principio di Thévenin — Helmholtz 1853, Thévenin 1883): qualsiasi rete lineare $N$ vista da A e B equivale (limitatamente a tensione e corrente ai morsetti A e B) a un generatore reale indipendente di tensione con f.e.m. $V_(T h) = E_0 = V_(A B(0))$ in serie alla resistenza $R_(T h) = R_e = R_(N_0)$ vista da A e B a generatori indipendenti passivati.

#figure(
  image("../figures/01.4/01.4_fig13_thevenin_scatola_nera.png", width: 56%),
  caption: [Principio di Thévenin: una rete lineare arbitraria nella scatola nera equivale a $E_0$ in serie a $R_e$.],
)

Commento della figura: la scatola nera a sinistra contiene resistori e generatori indipendenti in topologia arbitraria; a destra è rimpiazzata da $E_0$ ($+$ verso A) in serie a $R_e$, preservando la stessa coppia $(V, I)$ su qualunque carico esterno.

#figure(
  image("../figures/01.4/01.4_fig14_thevenin_dim_fig1_fig2.png", width: 82%),
  caption: [Dimostrazione di Thévenin: la rete $N$ chiusa sul carico $R$ (sinistra) equivale alla stessa rete chiusa su un generatore di corrente $I$ che impone la stessa corrente (destra).],
)

Dimostrazione per sovrapposizione degli effetti (schema a destra):
1. Agiscono solo i generatori interni di $N$ ($I$ aperto): i morsetti A e B sono a vuoto, quindi $V' = E_0 = V_(E_1) + dots + V_(E_n) + V_(I_1) + dots + V_(I_n)$.
2. Agisce solo il generatore esterno $I$ (rete passivata $N_0$ di resistenza $R_e$): la corrente $I$ entra in B ed esce da A, quindi produce una caduta negativa $V'' = -R_e I$.
3. Sovrapponendo: $V = E_0 - R_e I$, che è la caratteristica esterna del generatore reale $(E_0, R_e)$.

#testo-figura(
  "../figures/01.4/01.4_fig16_thevenin_teorema_fig3.png",
  [Teorema di Thévenin: equivalente ($E_0, R_e$) chiuso sul carico $R$.],
  img-width: 34%,
)[
  Teorema di Thévenin (figura accanto): ricollegando il carico $R$ tra A e B si forma una singola maglia chiusa, quindi:
  $ I = E_0 / (R_e + R) $
  Note operative:
  - Cambio polarità: se il $+$ di $V'_(T h)$ è verso B, allora $V'_(T h) = -V_(A B(0)) = V_(B A(0))$.
  - Confronto con Millman: Millman vale solo per rami in parallelo ed è un corollario di Thévenin.
  - Regime sinusoidale (AC): valgono fasore $dot(V)_(T h)$ e impedenza $overline(Z)_(T h)$ (uno per ogni frequenza se le sorgenti hanno frequenze diverse).
]

== 3.2 Principio e Teorema di Norton e trasformazione dei generatori

#analogia-box("Analogia: il distributore d'acqua a portata costante con valvola di sfogo")[
  Norton è lo specchio di Thévenin: invece di una batteria con resistenza in serie, descriviamo la rete come una pompa a portata fissa (pari alla corrente di cortocircuito $I_(c c)$) dotata di un tubo di sfogo in parallelo (la stessa resistenza passivata $R_N = R_(T h)$). Quando colleghi un carico, la portata si divide tra il tubo di sfogo e il carico.
]

Enunciato (Principio di Norton): qualsiasi rete lineare $N$ vista da A e B equivale a un generatore reale indipendente di corrente $J_N = I_(c c)$ (da A verso B) in parallelo alla resistenza $R_N = R_(A B) = R_(T h)$ vista da A e B a rete passivata.

#testo-figura(
  "../figures/01.4/01.4_fig17_norton_dim_fig4.png",
  [Dimostrazione di Norton: rete $N$ chiusa sul generatore di tensione $E$ con corrente $I$ entrante in A.],
  img-width: 20%,
)[
  Dimostrazione per sovrapposizione: sostituiamo il carico esterno con un generatore ideale di tensione $E$ ($+$ verso A) che spinge la corrente $I$ entrante in $N$ dal nodo A, e applichiamo il P.S.E. in due passi.
]

#testo-figura(
  "../figures/01.4/01.4_fig18_norton_dim_fig5.png",
  [Passo 1: $E$ in cortocircuito; da A esce $I_(c c)$ ($I' = -I_(c c)$).],
  img-width: 20%,
)[
  1. Solo generatori interni di $N$ ($E$ in cortocircuito): tra A e B c'è un filo ideale, quindi $N$ eroga verso destra la corrente $I_(c c)$. Poiché $I$ è orientata verso sinistra (entrante in $N$), si ha $I' = -I_(c c)$.
]

#testo-figura(
  "../figures/01.4/01.4_fig19_norton_dim_fig6.png",
  [Passo 2: rete passivata $N_0$ alimentata da $E$ ($I'' = E slash R_(A B)$).],
  img-width: 20%,
)[
  2. Solo generatore esterno $E$ (rete passivata $N_0$ di resistenza $R_(A B)$): $E$ invia in $N_0$ una corrente concorde a $I$ pari a $I'' = E slash R_(A B)$.
]

#testo-figura(
  "../figures/01.4/01.4_fig20_norton_dim_fig7.png",
  [Equivalente di Norton ($I_(c c) parallel R_(A B)$) chiuso su $E$: verifica la LKC al nodo A.],
  img-width: 26%,
)[
  3. Sovrapposizione: $I = -I_(c c) + E slash R_(A B)$, che coincide con la LKC al nodo A del circuito equivalente qui accanto ($I_(c c) + I = I'' = E slash R_(A B)$). Invertendo il verso di $J'_N$ verso B si ha $J'_N = I_(c c (B A)) = -I_(c c (A B))$.
]

#testo-figura(
  "../figures/01.4/01.4_fig21_norton_teorema_fig8.png",
  [Rete lineare $N$ chiusa sul carico resistivo $R$ (corrente $I$ da A verso B).],
  img-width: 20%,
)[
  Teorema di Norton: collegando un resistore di carico $R$ ai morsetti A e B della rete $N$ (qui accanto) e sostituendo $N$ con il suo equivalente di Norton (sotto), $R_(A B)$ e $R$ risultano in parallelo.
]

#testo-figura(
  "../figures/01.4/01.4_fig22_norton_teorema_fig9.png",
  [Teorema di Norton: equivalente ($I_(c c) parallel R_(A B)$) chiuso sul carico $R$.],
  img-width: 26%,
)[
  Per il partitore di corrente, la corrente $I$ nel carico $R$ vale:
  $ I = I_(c c) dot R_(A B) / (R_(A B) + R) $
  I due equivalenti hanno stessa resistenza $R_(T h) = R_N$ e soddisfano $V_(A B(0)) = R_(T h) I_(c c)$. Scegli Thévenin se è più rapido calcolare $V_(A B(0))$ a vuoto, Norton se è più rapido calcolare $I_(c c)$ in cortocircuito.
]

Trasformazione tra generatori reali tramite Norton e Thévenin:

#figure(
  image("../figures/01.4/01.4_fig23_trasf_v_to_i.png", width: 58%),
  caption: [Da generatore reale di tensione ($E, R$) a corrente tramite Norton: $I_(c c) = E slash R$, passivazione (a carico $R_(C A)$ staccato, nonostante il refuso grafico nel terzo schema) che dà $R_(A B) = R$, equivalente finale $(E slash R) parallel R$.],
)

#figure(
  image("../figures/01.4/01.4_fig24_trasf_i_to_v.png", width: 60%),
  caption: [Da generatore reale di corrente ($J, R$) a tensione tramite Thévenin: a vuoto $V_(A B(0)) = R J$, passivazione di $J$ (aperto) che dà $R_(A B) = R$, equivalente finale $R J$ in serie a $R$.],
)

Commento delle due figure: applicando Norton a un generatore reale di tensione si ottiene $J = E slash R$ in parallelo a $R$; applicando Thévenin a un generatore reale di corrente si ottiene $E = R J$ in serie a $R$.

== 3.3 Esercizio d'aula di sintesi: Thévenin + Millman + Potenze

Dati: $E_1 = E_2 = 25$ V, $R_1 = R_2 = 1$ $Omega$, $J = 2$ A, $R_3 = 5$ $Omega$, $R_J = 10$ $Omega$, $R_4 = R_5 = R_6 = 6$ $Omega$. Calcolare $V_(R_3) = V_(A D)$, $P_(R_5) = R_5 I_5^2$, $P_("gen " J) = V_(C B) J$ (utilizzatore) e $P_("eq " J-R_J) = V_(B C) I_1$.

#figure(
  image("../figures/01.4/01.4_fig25_sg_es4_thevenin_millman.png", width: 58%),
  caption: [Esercizio 4: schema originale a sinistra (nel ramo sotto $E_2$ il resistore è $R_2 = 1$ $Omega$, indicato per refuso come $R_4$) e schema ridotto a destra dopo Thévenin tra B–C e Millman tra D–E.],
)

Commento della figura: trasformando il generatore reale di corrente con Thévenin tra B e C e il parallelo destro con Millman tra D ed E (zone azzurre a destra), l'intero circuito diventa un parallelo di tre rami tra A e C.

1. Thévenin tra B e C (positivo verso B) e primo Millman tra D ed E (positivo verso D):
   $ E_(T h) = R_J J = 20 " V" , quad R_(T h) = 10 Omega , quad E_(M 1) = (25 / 1) / (1 + 1 / 6) = 150 / 7 approx 21.43 " V" , quad R_(M 1) = 6 / 7 approx 0.857 Omega $
2. Secondo Millman tra A e C (positivo verso A, rami da $11$ $Omega$, $6$ $Omega$ e $83 slash 7$ $Omega$):
   $ V_(A C) = (45 / 11 + (150 / 7) / (83 / 7)) / (1 / 11 + 7 / 83 + 1 / 6) = 32310 / 1873 approx 17.25 " V" $
3. Correnti di ramo e tensione sul terzo resistore:
   $ I_1 = (V_(A C) - 45) / 11 approx -2.523 " A" , quad I_6 = V_(A C) / 6 approx 2.875 " A" $
   $ I_3 = -I_1 - I_6 approx -0.352 " A" , quad V_(R_3) = R_3 I_3 approx -1.76 " V" $
4. Tensioni interne e potenze richieste (valori positivi = potenza assorbita):
   $ V_(B C) = 20 + 10 (-2.523) approx -5.23 " V" , quad V_(D E) = 21.429 + (6 / 7) (-0.352) approx 21.13 " V" $
   $ I_5 = V_(D E) / 6 approx 3.521 " A" , quad P_(R_5) = 6 dot 3.521^2 approx 74.39 " W" $
   $ P_("gen " J) = (+5.227) dot 2 approx 10.45 " W" , quad P_("eq " J-R_J) = (-5.227)(-2.523) approx 13.19 " W" $
   Controllo: $13.19 - 10.45 = 2.74$ W coincide con la potenza dissipata nella resistenza interna del generatore ($5.227^2 slash 10 approx 2.73$ W).

= 4. Generatori Controllati (Dipendenti)

Nei circuiti elettronici e nei compiti d'esame compaiono generatori la cui tensione o corrente dipende da un'altra tensione o corrente (grandezza pilota) altrove nella rete: i generatori controllati (o dipendenti).

== 4.1 I quattro generatori controllati lineari

#analogia-box("Analogia: il rubinetto motorizzato comandato da un sensore in un'altra stanza")[
  Immagina un rubinetto con motore elettrico che si apre in proporzione alla pressione in un tubo posto in un'altra stanza. Se la pressione di controllo è zero, il rubinetto resta chiuso; se raddoppia, il rubinetto raddoppia la sua apertura. Il tubo nella prima stanza porta la grandezza pilota; il rubinetto motorizzato produce la grandezza controllata.
]

I generatori controllati si disegnano con un simbolo a rombo (per distinguerli da quelli indipendenti, tondi) e possono essere ideali o reali. Nel corso studiamo solo quelli lineari (pedice $u$ = uscita, pedice $i$ = ingresso pilota):

#figure(
  image("../figures/01.4/01.4_fig26_4_tipi_gen_controllati.png", width: 82%),
  caption: [I quattro generatori controllati lineari: a) GTDT; b) GTDC; c) GCDT; d) GCDC.],
)

Commento della figura: a sinistra di ciascun blocco entra la grandezza pilota ($V_i$ o $I_i$), a destra il rombo genera la grandezza di uscita ($V_u$ o $I_u$):
1. GTDT (Tensione Dipendente da Tensione, schema a): $V_u = alpha_V V_i$ ($alpha_V$ adimensionale).
2. GTDC (Tensione Dipendente da Corrente, schema b): $V_u = R_m I_i$ ($R_m$ in $Omega$, resistenza differenziale).
3. GCDT (Corrente Dipendente da Tensione, schema c): $I_u = G_m V_i$ ($G_m$ in S $= Omega^(-1)$, transconduttanza).
4. GCDC (Corrente Dipendente da Corrente, schema d): $I_u = alpha_I I_i$ ($alpha_I$ adimensionale).

== 4.2 Analisi con Kirchhoff e Millman in presenza di generatori controllati

In Kirchhoff i generatori controllati si trattano come quelli indipendenti (mai scegliere maglie che attraversino un generatore di corrente!), aggiungendo però un'equazione ausiliaria (Ohm generalizzata) per ogni generatore dipendente da una tensione (GTDT, GCDT). Nei metodi sistematici (nodi/anelli) la loro presenza fa perdere la simmetria alle matrici delle conduttanze o delle resistenze.

=== Esempi svolti 1–4 — Impostazione di Kirchhoff sui 4 tipi

Rete base con 3 nodi (A sopra, B centro-sinistra, C centro-destra) e 5 rami: B–A con $(E_1, R_1, I_1)$, B–C con $(R_2, I_2)$, C–A con $(R_J, J)$, A–C con $(R, I)$ e ramo inferiore B–C con $R_3$ e ciascuno dei 4 controllati:

#testo-figura(
  "../figures/01.4/01.4_fig27_es1_gtdt.png",
  [Esempio 1: GTDT nel ramo inferiore.],
  img-width: 24%,
)[
  Esempio 1 (GTDT): ci sono quattro correnti incognite più la tensione pilota tra A e B, quindi servono cinque equazioni: due ai nodi A e C, la legge alle maglie sull'anello superiore esterno (escludendo il ramo con il generatore di corrente), la legge alle maglie sull'anello inferiore e infine l'equazione ausiliaria che esprime la tensione pilota sul ramo sinistro.
  $ I_1 + J - I = 0 , quad I_2 - J + I + I_3 = 0 , quad E_1 = R_1 I_1 + R I - R_2 I_2 $
  $ alpha_V V_(A B) = R_2 I_2 - R_3 I_3 , quad V_(A B) = E_1 - R_1 I_1 $
]

#testo-figura(
  "../figures/01.4/01.4_fig28_es2_gtdc.png",
  [Esempio 2: GTDC nel ramo inferiore.],
  img-width: 24%,
)[
  Esempio 2 (GTDC): la grandezza pilota è la corrente nel ramo destro, che è già una delle quattro correnti incognite. Bastano quindi quattro equazioni: le stesse due equazioni ai nodi e la stessa maglia superiore dell'Esempio 1, più la maglia inferiore con il generatore controllato di tensione:
  $ R_m I = R_2 I_2 - R_3 I_3 $
]

#testo-figura(
  "../figures/01.4/01.4_fig29_es3_gcdt.png",
  [Esempio 3: GCDT nel ramo inferiore.],
  img-width: 24%,
)[
  Esempio 3 (GCDT): il generatore controllato di corrente nel ramo inferiore fissa direttamente la corrente di quel ramo e impedisce di scrivere la legge alle maglie sull'anello inferiore. Restano tre correnti incognite più la tensione pilota (quattro equazioni): il nodo A, la maglia superiore, il nodo C aggiornato e l'equazione ausiliaria:
  $ I_2 - J + I + G_m V_(A B) = 0 , quad V_(A B) = E_1 - R_1 I_1 $
]

#testo-figura(
  "../figures/01.4/01.4_fig30_es4_gcdc.png",
  [Esempio 4: GCDC nel ramo inferiore.],
  img-width: 24%,
)[
  Esempio 4 (GCDC): qui la corrente nel ramo inferiore dipende direttamente dalla corrente del ramo destro, già incognita. Non serve alcuna equazione ausiliaria: bastano tre equazioni nelle tre correnti incognite (nodo A, maglia superiore e nodo C):
  $ I_2 - J + I + alpha_I I = 0 $
]

=== Esempio svolto 5 — Millman con generatori controllati (GTDT e GCDC)

In Millman i generatori controllati si includono normalmente al numeratore: $E_M$ diventa funzione delle grandezze pilota (disegnato a rombo), mentre $R_M$ resta nota e indipendente dai guadagni.

#figure(
  image("../figures/01.4/01.4_fig31_es5_millman_circuito.png", width: 74%),
  caption: [Circuito dell'Esempio 5: sette rami in parallelo tra A (basso) e B (alto) con GTDT ($alpha_V V_(C B)$) e GCDC ($alpha_I I_1$).],
)

#testo-figura(
  "../figures/01.4/01.4_fig32_es5_millman_eq.png",
  [Equivalente di Millman: $E_M$ a rombo (dipende dalle pilota), $R_M$ passiva.],
  img-width: 30%,
)[
  Dati: $E_1 = 2$ V, $R_1 = 1$ $Omega$, $E_2 = 1$ V, $R_2 = 2$ $Omega$, $J = 0.1$ A, $R_J = 3$ $Omega$, $R_3 = 5$ $Omega$, $R_4 = 1$ $Omega$, $alpha_I = 2$, $R_5 = 7$ $Omega$, $alpha_V = 3.5$, $R_6 = 4$ $Omega$.
  Ricorda: $R_J$ (in serie a $J$) e $R_6$ (in serie al GCDC $alpha_I I_1$) non entrano in Millman!
]

1. Millman per $V_(A B) = E_M$ ($+$ verso A):
   $ V_(A B) = (E_1 / R_1 - E_2 / R_2 - J - (alpha_V V_(C B)) / R_5 + alpha_I I_1) / (1 / R_1 + 1 / R_2 + 1 / R_3 + 1 / R_4 + 1 / R_5) , quad G_("tot") = 1 + 1 / 2 + 1 / 5 + 1 + 1 / 7 = 199 / 70 " S" $
2. Grandezze pilota in funzione di $V_(A B)$: $I_1 = (V_(A B) - E_1) / R_1 = V_(A B) - 2$ e $V_(C B) = V_(A B) + E_2 = V_(A B) + 1$.
3. Sostituzione (numeratore $= 2 - 0.5 - 0.1 - 0.5 (V_(A B) + 1) + 2 (V_(A B) - 2) = 1.5 V_(A B) - 3.1$):
   $ 199 / 70 V_(A B) = 3 / 2 V_(A B) - 31 / 10 arrow.r.double 94 / 70 V_(A B) = -217 / 70 arrow.r.double V_(A B) = -217 / 94 approx -2.31 " V" $
4. Correnti (e verifica LKC al nodo B $= 0$): $V_(C B) approx -1.31$ V, $I_1 approx -4.31$ A, $I_2 = V_(C B) / 2 approx -0.65$ A, $I_3 = -V_(A B) / 5 approx +0.46$ A, $I_4 = V_(A B) / 1 approx -2.31$ A, $I_5 = (V_(A B) + 3.5 V_(C B)) / 7 approx -0.98$ A, $alpha_I I_1 approx -8.62$ A (identici alla risoluzione diretta con Kirchhoff).

== 4.3 Generatori controllati da una grandezza del proprio ramo

#analogia-box("Analogia: il pedaggio proporzionale al proprio passaggio")[
  Immagina un casello autostradale automatico: più auto passano al minuto (corrente $I$), più il casello frena il flusso chiedendo una quota proporzionale al traffico (caduta di tensione $V_(A B) = +R_m I$). Dall'esterno quel casello si comporta esattamente come un restringimento fisso della strada, cioè un resistore positivo $+R_m$. Se invece immagini una corsia assistita che spinge le auto in proporzione al traffico invece di frenarle, ottieni un dispositivo attivo che cede energia al flusso: ecco un resistore negativo $-R_m$.
]

#coppia-figure(
  "../figures/01.4/01.4_fig33_gen_proprio_ramo.png",
  [Generatori controllati dal proprio ramo: a–b) GTDC $V_(A B) = R_m I$; c–d) GCDT $I = G_m V_(A B)$.],
  "../figures/01.4/01.4_fig34_resistenze_eq.png",
  [Resistenze equivalenti: a) $+R_m$; b) $-R_m$; c) $+1/G_m$; d) $-1/G_m$.],
)

Commento delle figure (morsetto A sopra, B sotto): in a) e c) la corrente $I$ va da A verso B (convenzione utilizzatore), quindi i bipoli equivalgono alle resistenze positive $+R_m$ e $+1/G_m$; in b) e d) la corrente $I$ va da B verso A (convenzione generatore), quindi equivalgono alle resistenze negative $-R_m$ e $-1/G_m$. GTDT e GCDC pilotati dal proprio ramo non hanno significato fisico (salvo il caso banale $alpha = 1$).

= 5. Thévenin e Norton con Generatori Controllati

Quando la rete $N$ vista dai morsetti A e B contiene un generatore controllato, tutto dipende da una domanda: la grandezza pilota si trova dentro $N$ oppure fuori da $N$ (nel ramo staccato)?

== 5.1 Grandezza pilota interna alla rete (metodo del generatore di prova)

#analogia-box("Analogia: misurare la rigidità di una scatola con un motorino interno")[
  Se dentro la scatola c'è un motorino che reagisce non appena premi lo stantuffo (pilota interna), non puoi spegnerlo! Per misurare la resistenza equivalente della scatola devi applicare una spinta nota dall'esterno (generatore di prova $V_P$), misurare la risposta $I_P$ e fare il rapporto $R_(T h) = V_P / I_P$.
]

Regola (pilota INTERNA a $N$):
- $V_(A B(0))$ (o $I_(c c)$): la pilota è interna e si elimina con un'equazione interna, quindi $V_(A B(0))$ è un numero noto.
- $R_(T h) = R_N$: si passivano solo i generatori indipendenti, lasciando ATTIVO il controllato; si collega ai morsetti A–B un generatore di prova $V_P$ (o $I_P$) e si calcola $R_(T h) = V_P / I_P$, che dipende dal guadagno del controllato.

=== Esempio svolto 6 — Thévenin con pilota interna ($I_3$ dentro $N$)

Dati: $E_1 = 1$ V, $E_2 = 4$ V, $R = R_1 = 1$ $Omega$, $R_2 = 2$ $Omega$, $R_3 = 3$ $Omega$, $R_4 = 4$ $Omega$, $alpha_I = 2$. Trovare $I$ in $R$.

#testo-figura(
  "../figures/01.4/01.4_fig35_es6_thevenin_int_circuito.png",
  [Esempio 6: il GCDC $alpha_I I_3$ e la sua pilota $I_3$ sono entrambi dentro $N$.],
  img-width: 24%,
)[
  Commento dello schema: fuori da $N$ c'è solo $R$ (corrente $I$ da A a B). Dentro $N$ ci sono quattro rami in parallelo tra A (sinistra) e B (destra): $(E_1, R_1)$, $(E_2, R_2)$, $R_3$ (percorso dalla pilota interna $I_3$) e il GCDC $alpha_I I_3$ in serie a $R_4$ ($R_4$ non entra in Millman).
]

#testo-figura(
  "../figures/01.4/01.4_fig36_es6_thevenin_int_vuoto.png",
  [Passo 1: rete $N$ a vuoto per $V_(A B(0))$.],
  img-width: 20%,
)[
  1. Tensione a vuoto $V_(A B(0))$ (Millman su $N$, $+$ verso A):
     $ V_(A B(0)) = (E_1 / R_1 - E_2 / R_2 - alpha_I I_3) / (1 / R_1 + 1 / R_2 + 1 / R_3) = (-1 - 2 I_3) / (11 / 6) = -6 / 11 - 12 / 11 I_3 $
     Con la relazione interna $I_3 = V_(A B(0)) slash R_3 = V_(A B(0)) slash 3$:
     $ V_(A B(0)) = -6 / 11 - 4 / 11 V_(A B(0)) arrow.r.double 15 / 11 V_(A B(0)) = -6 / 11 $
     $ V_(A B(0)) = -2 / 5 = -0.40 " V" $
]

#testo-figura(
  "../figures/01.4/01.4_fig37_es6_thevenin_int_rth.png",
  [Passo 2: $E_1, E_2$ passivati, GCDC ATTIVO, generatore di prova $V_P$.],
  img-width: 20%,
)[
  2. Resistenza $R_(T h)$ col generatore di prova $V_P$ ($-$ ad A, $+$ a B, $I_P$ entra in B):
     $V_(A B) = -V_P$, quindi $I_k = -V_P / R_k$ ($k = 1, 2, 3$). Dalla LKC al nodo B ($I_P + I_1 + I_2 + I_3 + alpha_I I_3 = 0$):
     $ I_P = V_P (1 / R_1 + 1 / R_2 + 1 / R_3 + alpha_I / R_3) = V_P (1 + 1 / 2 + 1 / 3 + 2 / 3) = 5 / 2 V_P $
     $ R_(T h) = V_P / I_P = 2 / 5 = 0.40 Omega quad "(dipende da " alpha_I ")" $
]

#testo-figura(
  "../figures/01.4/01.4_fig38_es6_thevenin_int_eq.png",
  [Equivalente di Thévenin chiuso su $R$: $V_(A B(0))$ indipendente, $R_(T h)(alpha_I)$.],
  img-width: 34%,
)[
  3. Corrente $I$ nel carico $R$ e verifica diretta con Millman:
     $ I = V_(A B(0)) / (R + R_(T h)) = (-0.40) / (1 + 0.40) = -2 / 7 approx -0.286 " A" $
     Verifica Millman su tutti e 5 i rami: $V_(A B) = (-1 - 2 / 3 V_(A B)) / (17 / 6) arrow.r.double V_(A B) = -2 / 7$ V $arrow.r.double I = -2 / 7$ A.
]

== 5.2 Grandezza pilota esterna alla rete

#analogia-box("Analogia: un regolatore dentro la scatola comandato da un sensore fuori dalla stanza")[
  Se il motorino dentro la scatola è comandato da un sensore sul carico esterno, a carico staccato la tensione a vuoto resta espressa in funzione della grandezza esterna. Quando però spegni tutto per misurare la resistenza interna, il segnale esterno si spegne come una sorgente indipendente: il controllato si passiva e $R_(T h)$ non dipende dal guadagno.
]

Regola (pilota ESTERNA a $N$):
- $V_(A B(0))$ (o $I_(c c)$): resta funzione della pilota esterna (generatore equivalente disegnato a rombo).
- $R_(T h) = R_N$: il controllato si passiva come un generatore indipendente (c.c. se di tensione, c.a. se di corrente), quindi $R_(T h)$ è puramente passiva e indipendente dal guadagno.

=== Esempio svolto 7 — Thévenin con pilota esterna ($I$ fuori da $N$)

Stesso circuito e stessi dati dell'Esempio 6, ma nel ramo inferiore c'è $alpha_I I$, pilotato dalla corrente esterna $I$ su $R$.

#testo-figura(
  "../figures/01.4/01.4_fig39_es7_thevenin_est_circuito.png",
  [Esempio 7: il GCDC $alpha_I I$ è dentro $N$, ma la pilota $I$ è fuori da $N$.],
  img-width: 24%,
)[
  Commento dello schema: rispetto all'Esempio 6 cambia solo il pedice nel rombo ($alpha_I I$ invece di $alpha_I I_3$). Poiché $I$ scorre sul ramo esterno $R$, siamo nel caso di pilota ESTERNA.
]

#testo-figura(
  "../figures/01.4/01.4_fig40_es7_thevenin_est_vuoto.png",
  [Passo 1: rete $N$ a vuoto; $V_(A B(0))$ resta funzione di $I$.],
  img-width: 20%,
)[
  1. Tensione a vuoto $V_(A B(0))$ (Millman su $N$):
     $ V_(A B(0)) = (-1 - 2 I) / (11 / 6) = -6 / 11 - 12 / 11 I approx -0.545 - 1.091 I " V" $
     Non essendoci legame interno per $I$, $V_(A B(0))$ resta funzione di $I$.
]

#testo-figura(
  "../figures/01.4/01.4_fig41_es7_thevenin_est_rth.png",
  [Passo 2: $E_1, E_2$ e anche il GCDC sono passivati (ramo inferiore aperto).],
  img-width: 20%,
)[
  2. Resistenza $R_(T h)$: passivando $E_1, E_2$ (cortocircuiti) e anche il GCDC (circuito aperto, quindi $R_4$ isolata), restano solo $R_1 parallel R_2 parallel R_3$:
     $ R_(T h) = (1 + 1 / 2 + 1 / 3)^(-1) = 6 / 11 approx 0.545 Omega quad "(indipendente da " alpha_I ")" $
]

#figure(
  image("../figures/01.4/01.4_fig42_es7_thevenin_est_eq.png", width: 46%),
  caption: [Equivalente di Thévenin chiuso su $R$: $V_(A B(0))$ a rombo (dipende da $I$), $R_(T h)$ costante.],
)

3. Corrente $I$ nel carico $R$ e verifica diretta con Millman sull'intera rete:
   $ I = (-6 / 11 - 12 / 11 I) / (1 + 6 / 11) = (-6 - 12 I) / 17 arrow.r.double 29 I = -6 arrow.r.double I = -6 / 29 approx -0.207 " A" $
   Verifica Millman su tutti e 5 i rami ($I = V_(A B) slash R = V_(A B)$): $V_(A B) = (-1 - 2 V_(A B)) slash (17 slash 6) arrow.r.double I = -6 slash 29$ A.

#table(
  columns: (1.2fr, 1.4fr, 1.4fr),
  [*Aspetto*], [*Pilota INTERNA alla rete $N$*], [*Pilota ESTERNA alla rete $N$*],
  [$V_(A B(0))$ o $I_(c c)$], [Valore numerico noto (pilota eliminata internamente).], [Resta funzione della pilota esterna (generatore a rombo).],
  [Passivazione per $R_(T h)$], [Solo gli indipendenti; il controllato resta ATTIVO.], [Sia gli indipendenti sia il controllato (c.c. se V, c.a. se I).],
  [Calcolo di $R_(T h) = R_N$], [Generatore di prova $V_P$ (o $I_P$): $R_(T h) = V_P / I_P$.], [Riduzione serie/parallelo della rete passivata.],
  [Dipendenza dal guadagno], [$R_(T h)$ dipende dal guadagno.], [$R_(T h)$ indipendente dal guadagno.],
)

= Bibliografia

Tutti i concetti, le convenzioni, gli schemi e gli esercizi di questa dispensa derivano esclusivamente dal materiale ufficiale del corso `[1945]` Elettrotecnica (UniME, Prof. B. Azzerboni, programma solo monofase):

- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=1")[teoria-05-sistemi-lineari-sovrapposizione.pdf] (pp. 1–7): caratteristica esterna, bipoli lineari, sistemi lineari, Principio di Sovrapposizione degli Effetti ed esempio simbolico.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=1")[teoria-06-thevenin-norton.pdf] (pp. 1–8): Principi e Teoremi di Thévenin e Norton, dimostrazioni per sovrapposizione e trasformazione tra generatori reali.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=1")[teoria-07-generatori-controllati.pdf] (pp. 1–23): i 4 generatori controllati lineari, Kirchhoff, Millman, Thévenin con pilota interna ed esterna, generatori controllati dal proprio ramo.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-01-Reti-DC.pdf#page=28")[Sofia-Gregorio-Blocco-01-Reti-DC.pdf] (pp. 28–49): lezioni d'aula su P.S.E., Teorema di Millman e Millman 2.0, strumenti di misura ideali e reali, Thévenin/Norton ed esercizi svolti.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-01-Reti-DC.pdf#page=17")[Docsity-Blocco-01-Reti-DC.pdf] (pp. 17–43): appunti di supporto su equivalenza dei generatori e perdita di simmetria delle matrici con generatori controllati.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[errata-compiti.pdf]: conferma della regola sulle resistenze/impedenze in serie a generatori ideali di corrente nel Teorema di Millman (appello 22/11/2018, Es. 2).
