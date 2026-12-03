#import "_stile.typ": *

#show: dispensa-doc.with(
  short-title: "Blocco 01 · Sottoblocco 01.3 · Solo Monofase",
  title: "Leggi di Kirchhoff, Regola del Taglio, Potenziali Nodali e Correnti agli Anelli",
  subtitle: "Dispensa completa da zero — [1945] Elettrotecnica (UniME, Prof. B. Azzerboni)",
  indice: true,
)

= 1. Topologia delle Reti e Leggi di Kirchhoff

Nelle dispense precedenti abbiamo imparato a ridurre resistori in serie o in parallelo e a semplificare i generatori. Quando una rete è più articolata, però, i rami non sono sempre riducibili a serie e paralleli semplici: serve un metodo sistematico che funzioni per qualunque circuito. Il problema dell'analisi delle reti consiste proprio in questo: note le resistenze dei conduttori e le forze elettromotrici (f.e.m.) presenti in ciascun ramo, determinare le correnti nei singoli rami.

Le f.e.m. presenti in una rete si distinguono in due categorie: le f.e.m. esterne, inserite dall'esterno tramite generatori indipendenti o controllati, e le f.e.m. interne, che nascono da fenomeni fisici interni al circuito come le tensioni indotte negli induttori o le tensioni sui condensatori.

== 1.1 Nodi, rami, maglie e teoria dei grafi

#analogia-box("Analogia: la mappa stradale di una città")[
  Immagina la mappa di una città fatta solo di incroci e strade a senso unico. Ogni incrocio è un nodo, ogni tratto di strada diretto tra due incroci è un ramo (o lato), e ogni giro ad anello che ti riporta all'incrocio di partenza senza percorrere due volte la stessa strada è una maglia. Se chiudi con una transenna il numero minimo di strade necessario a dividere la città in due zone che non comunicano più tra loro, hai creato un insieme di taglio: tutte le auto che passano da una zona all'altra devono attraversare quelle strade transennate.
]

Per descrivere la forma di un circuito indipendentemente dai componenti che contiene si usa il suo grafo: un insieme di punti detti nodi collegati da segmenti detti lati (o rami). Se su ogni lato fissiamo una freccia di orientazione (che vale sia per la corrente sia per la tensione secondo la convenzione dei riferimenti associati, cioè la convenzione dell'utilizzatore), otteniamo un grafo orientato. Un grafo si dice connesso se è possibile andare da qualunque nodo a qualunque altro seguendo i lati; se invece ha un solo nodo si dice grafo degenere. Una parte del grafo si chiama sottografo.

Le tre definizioni topologiche fondamentali sono:
- Nodo: punto della rete in cui convergono almeno due conduttori. Nel conteggio operativo per scrivere le equazioni di Kirchhoff si contano però solo i nodi essenziali (dove si incontrano almeno tre rami), ricordando che due punti collegati da un filo ideale senza componenti (un cortocircuito) costituiscono lo stesso nodo.
- Ramo: conduttore che collega direttamente due nodi tra loro, contenente uno o più bipoli in serie.
- Maglia: percorso chiuso costituito da rami della rete che consente di partire da un nodo e tornarci percorrendo una sola volta i rami costituenti (in termini di grafi, un sottografo connesso in cui su ogni nodo incidono esattamente due lati; una maglia priva di nodi ripetuti si dice maglia propria).

Un concetto più generale del singolo nodo è l'insieme di taglio (cut-set): è un sottoinsieme minimo di lati la cui rimozione divide un grafo connesso in due parti separate. Un singolo nodo è il caso particolare in cui si tagliano tutti i rami che vi convergono.

#figure(
  image("../figures/01.3/01.3_fig01_nodo_maglia_kirchhoff.png", width: 54%),
  caption: [A) Nodo N con cinque rami e correnti orientate per la KCL; B) Maglia chiusa ABCD percorsa in senso orario per la KVL.],
)

Osserva lo schema in alto. Nella parte A cinque conduttori convergono nel nodo N: le correnti $i_1$, $i_2$ e $i_3$ hanno la freccia entrante nel nodo, mentre $i_4$ e $i_5$ hanno la freccia uscente (negli schemi le correnti sono talvolta indicate in minuscolo $i_k$ e nelle formule in maiuscolo $I_k$, ma indicano le stesse correnti di ramo). Nella parte B vediamo una maglia chiusa formata dai quattro nodi A, B, C, D collegati da quattro rami: il ramo AB contiene il generatore di tensione $E_1$ (il pallino indica il morsetto positivo, qui in alto verso B) e il resistore $R_1$, con corrente $I_1$ da A a B; il ramo BC contiene $E_2$ (pallino verso destra) e $R_2$, con corrente $I_2$ da B a C; il ramo CD contiene $E_3$ (pallino in alto verso C) e $R_3$, con corrente $I_3$ dal basso verso l'alto (da D verso C); il ramo DA contiene solo $R_4$, con corrente $I_4$ da A verso D. La freccia curva al centro indica il verso di percorrenza scelto per la maglia (in senso orario: A, B, C, D, A).

In qualunque grafo connesso con $n$ nodi e $b$ rami (spesso indicati anche con $r$), il numero $l$ di maglie indipendenti (o anelli fondamentali nel caso planare) soddisfa il teorema fondamentale dei grafi:
$ l = b - n + 1 $

== 1.2 Prima legge di Kirchhoff ai nodi (KCL)

#analogia-box("Analogia: il bivio idraulico senza perdite")[
  Immagina un raccordo tra cinque tubi pieni d'acqua, senza serbatoi né perdite. Ogni secondo, tutta l'acqua che entra dai tubi d'ingresso deve uscire dai tubi di uscita: se entrano 10 litri al secondo in totale, ne devono uscire esattamente 10 litri al secondo. Nel raccordo non si crea e non si accumula acqua; allo stesso modo in un nodo elettrico non si crea e non si accumula carica.
]

Enunciato (Prima legge di Kirchhoff, o KCL / LKC): se in un nodo non esiste capacità di generare o accumulare cariche elettriche, la somma algebrica delle correnti entranti e uscenti dal nodo è nulla. In modo equivalente (forma aritmetica), la somma delle correnti entranti è uguale alla somma delle correnti uscenti.

Convenzione di segno: si sceglie arbitrariamente un segno per le correnti entranti e il segno opposto per quelle uscenti. Guardando il nodo N della parte A della figura precedente:
- scegliendo positive le correnti entranti ($I_1, I_2, I_3$) e negative le uscenti ($I_4, I_5$):
  $ I_1 + I_2 + I_3 - I_4 - I_5 = 0 $
- scegliendo positive le correnti uscenti e negative le entranti:
  $ -I_1 - I_2 - I_3 + I_4 + I_5 = 0 $

Le due equazioni sono identiche (basta moltiplicare per $-1$). In forma generale, per un nodo su cui convergono $n$ rami:
$ sum_(k=1)^n I_k = 0 $
La KCL si estende senza modifiche a qualunque insieme di taglio (superficie chiusa che racchiude una parte della rete): la somma algebrica di tutte le correnti che attraversano la superficie chiusa è nulla. Useremo questa proprietà tra poco per il supernodo.

Dipendenza lineare delle equazioni ai nodi: in una rete con $n$ nodi, le equazioni KCL linearmente indipendenti sono esattamente $(n - 1)$. L'equazione dell'$n$-esimo nodo è sempre la somma (cambiata di segno) delle prime $(n - 1)$ equazioni, perché ogni ramo esce da un nodo ed entra in un altro: quindi non aggiunge alcuna informazione nuova.

== 1.3 Seconda legge di Kirchhoff alle maglie (KVL)

#analogia-box("Analogia: una passeggiata in montagna con ritorno al punto di partenza")[
  Parti dal rifugio A, sali al passo B (+300 m), sali ancora alla cima C (+200 m), scendi al lago D (-400 m) e rientri al rifugio A (-100 m). Quando torni esattamente al punto di partenza, la somma algebrica di tutte le salite e discese di quota è per forza zero: $+300 + 200 - 400 - 100 = 0$. In un circuito il potenziale elettrico è la quota, i generatori sono gli impianti di risalita e i resistori sono le discese: lungo qualunque percorso chiuso la somma delle variazioni di tensione è zero.
]

Enunciato (Seconda legge di Kirchhoff, o KVL / LKT): lungo qualunque maglia chiusa di un circuito, la somma algebrica delle differenze di potenziale incontrate è nulla (fisicamente significa che il lavoro compiuto dal campo elettrico su una carica lungo un percorso chiuso è nullo). In forma operativa con resistori e f.e.m., la somma algebrica delle f.e.m. agenti lungo la maglia è uguale alla somma algebrica delle cadute di tensione resistive.

Derivazione dalla legge di Ohm generalizzata sulla maglia ABCD della parte B della figura precedente (percorrenza oraria A -> B -> C -> D -> A; ricordiamo che per un ramo con f.e.m. e resistore la legge di Ohm generalizzata scrive $V_(A B) = -E_1 + R_1 I_1$, che portata a sinistra diventa $V_(A B) + E_1 = R_1 I_1$):
1. Ramo AB: $E_1$ e $I_1$ concordi al senso orario, quindi $V_(A B) + E_1 = R_1 I_1$.
2. Ramo BC: $E_2$ e $I_2$ concordi al senso orario, quindi $V_(B C) + E_2 = R_2 I_2$.
3. Ramo CD: $E_3$ (pallino verso C) e $I_3$ (da D verso C) discordi, quindi $V_(C D) - E_3 = -R_3 I_3$.
4. Ramo DA: nessun generatore, $I_4$ (da A verso D) discorde, quindi $V_(D A) = -R_4 I_4$.

Sommando membro a membro le quattro equazioni, le tensioni tra nodi si elidono perché $V_(A B) + V_(B C) + V_(C D) + V_(D A) = (V_A - V_B) + (V_B - V_C) + (V_C - V_D) + (V_D - V_A) = 0$. Rimane:
$ E_1 + E_2 - E_3 = R_1 I_1 + R_2 I_2 - R_3 I_3 - R_4 I_4 $

Convenzione di segno nella KVL:
- f.e.m. $E_k$: positiva se agisce nel verso di percorrenza della maglia (si entra dal morsetto $-$ e si esce dal morsetto $+$ / pallino), negativa se discorde;
- caduta resistiva $R_k I_k$: positiva se la corrente $I_k$ è concorde al verso di percorrenza della maglia, negativa se discorde.

In forma generale per una maglia di $n$ rami (oppure in termini di tensioni di ramo $V_i$):
$ sum_(k=1)^n E_k = sum_(k=1)^n R_k I_k , quad sum_i plus.minus V_i = 0 $

= 2. Risoluzione con Kirchhoff e Regola del Taglio

Applicare le leggi di Kirchhoff sembra immediato, ma nelle reti con molte maglie si rischia di scrivere equazioni ridondanti (cioè una maglia che è solo la somma di altre due già scritte). Serve una procedura sicura che garantisca di scrivere il numero esatto di equazioni linearmente indipendenti.

== 2.1 Conteggio delle equazioni indipendenti e Regola del Taglio

#analogia-box("Analogia: sbarrare un sentiero per volta nella rete dei sentieri")[
  Immagina una rete di sentieri chiusi che formano tanti anelli intrecciati. Se vuoi essere sicuro di aver elencato tutti i giri indipendenti senza mai ripetere una combinazione di giri già contati, scegli un giro, lo annoti e poi sbarri un sentiero di quel giro. Ogni sbarramento elimina esattamente un giro senza staccare la rete. Quando non riesci più a fare nessun percorso chiuso, hai trovato esattamente tutti i giri indipendenti: né uno di più, né uno di meno.
]

Consideriamo un circuito con $r$ rami e $n$ nodi. Le incognite sono le $r$ correnti di ramo, quindi servono $r$ equazioni linearmente indipendenti:
- dalle KCL ai nodi ricaviamo esattamente $(n - 1)$ equazioni indipendenti;
- le restanti $r - (n - 1) = r - n + 1$ equazioni indipendenti si ricavano dalle KVL alle maglie tramite la Regola del Taglio.

Procedimento della Regola del Taglio:
1. Scegli una maglia chiusa a piacere, fissane il verso di percorrenza e scrivi la sua KVL.
2. Taglia (rimuovi idealmente dal disegno) un ramo qualsiasi appartenente a quella maglia: quel ramo non potrà più essere attraversato nelle maglie successive, garantendo l'indipendenza lineare.
3. Sul grafo residuo scegli una nuova maglia chiusa, scrivi la sua KVL e taglia un suo ramo.
4. Ripeti fino a eliminare tutte le maglie chiuse (al termine resta un grafo connesso privo di cicli, detto albero, e avrai eseguito esattamente $r - n + 1$ tagli).

#figure(
  image("../figures/01.3/01.3_fig02_regola_taglio_grafo.png", width: 84%),
  caption: [Sequenza grafica della Regola del Taglio (passi 1–5) su una rete con 5 nodi (A, B, C, D, E) e 8 rami.],
)

Commento della figura: nel grafo 1 ci sono $n = 5$ nodi (A, B, C, D, E) e $r = 8$ rami, quindi servono $r - (n - 1) = 8 - 4 = 4$ equazioni alle maglie. Nel passo 1 si scrive la KVL sulla maglia superiore sinistra (A–B–E–A) e si taglia il ramo esterno AB, ottenendo il grafo 2. Nel passo 2 si scrive la KVL sulla maglia superiore destra (B–C–E–B) e si taglia il ramo BC, ottenendo il grafo 3. Nel passo 3 si scrive la KVL sulla maglia inferiore destra (E–C–D–E) e si taglia il ramo CD, ottenendo il grafo 4. Nel passo 4 si scrive la KVL sull'ultima maglia rimasta (A–E–D–A) e si taglia il ramo AD, ottenendo il grafo 5: una croce priva di maglie chiuse. Abbiamo scritto esattamente 4 KVL indipendenti.

=== Esempio svolto 1 — Regola del taglio simbolica su rete a due nodi

Applichiamo la Regola del Taglio a una rete con $n = 2$ nodi (nodo 1 in alto e nodo 2 in basso) e $r = 3$ rami in parallelo: il ramo sinistro ha $V_1$ e $R_1$ con corrente $I_1$ entrante nel nodo 1; il ramo centrale ha $R_3$ con corrente $I_3$ da 1 verso 2; il ramo destro ha $R_2$ e $V_2$ con corrente $I_2$ uscente dal nodo 1 verso destra.

#figure(
  image("../figures/01.3/01.3_fig03_esempio_taglio_abc.png", width: 86%),
  caption: [A) Circuito completo con 2 nodi e 3 rami; B) Circuito dopo il primo taglio sul ramo sinistro; C) Grafo residuo privo di maglie dopo il secondo taglio sul ramo destro.],
)

Conteggio: con $n = 2$ e $r = 3$, servono $n - 1 = 1$ equazione ai nodi e $r - (n - 1) = 3 - 1 = 2$ equazioni alle maglie.
1. KCL al nodo 1 (entranti positive, uscenti negative):
  $ I_1 - I_2 - I_3 = 0 $
2. Prima maglia (sinistra, in figura A): scegliamo la maglia formata da $V_1, R_1, R_3$ percorsa in senso orario. $V_1$ ha il pallino in alto (concorde), $I_1$ e $I_3$ sono concordi al senso orario:
  $ V_1 = R_1 I_1 + R_3 I_3 $
  Tagliamo il ramo sinistro $(V_1, R_1)$ e otteniamo lo schema B.
3. Seconda maglia (unica rimasta in figura B): percorriamo la maglia $V_2, R_2, R_3$ in senso antiorario (salendo da 2 attraverso $V_2$, andando a sinistra su $R_2$, scendendo su $R_3$). $V_2$ ha il pallino in alto (concorde), $I_2$ va verso destra (discorde al senso antiorario), $I_3$ scende su $R_3$ (concorde):
  $ V_2 = -R_2 I_2 + R_3 I_3 $
  Tagliamo il ramo destro $(R_2, V_2)$ e otteniamo lo schema C, costituito dal solo ramo $R_3$: non restano più maglie chiuse e il sistema di 3 equazioni in 3 incognite è completo e indipendente.

== 2.2 Regole d'aula: cortocircuiti, generatori di corrente e bilancio potenze

Quando si applica Kirchhoff negli esercizi d'esame, quattro regole pratiche fanno la differenza tra un sistema pulito e un vicolo cieco:
1. Nodi uniti da un cortocircuito sono lo stesso nodo: se due punti del disegno sono collegati da un semplice filo senza bipoli, hanno lo stesso potenziale e contano come un unico nodo nel calcolo di $n$.
2. I generatori ideali di corrente riducono le incognite: se un ramo contiene un generatore ideale di corrente $J$, la corrente di quel ramo è già nota. Se nella rete ci sono $n_J$ generatori indipendenti di corrente, le incognite scendono da $r$ a $r - n_J$, e quindi servono solo $r - n_J$ equazioni (le $n - 1$ KCL più $r - n_J - (n - 1)$ KVL).
3. Non si scrive mai una KVL attraverso un generatore ideale di corrente: la tensione ai capi di un generatore ideale di corrente è incognita, quindi attraversarlo in una KVL introdurrebbe una nuova variabile inutile. Per applicare la Regola del Taglio, si tagliano subito idealmente i rami con generatori di corrente (oppure si evitano le maglie che li contengono).
4. Verifica finale con il bilancio delle potenze: dopo aver trovato tutte le correnti, si calcola la potenza di ogni bipolo in convenzione dell'utilizzatore ($P = V dot I$ con $I$ entrante nel morsetto $+$). La somma di tutte le potenze deve valere zero: $sum P = 0$.

#attenzione-box("Errore tipico: attraversare un generatore di corrente in una KVL")[
  Molti studenti scrivono $J$ oppure $0$ come tensione ai capi di un generatore di corrente dentro una KVL. Sbagliato: $J$ è una corrente (in ampere), non una tensione (in volt), e la tensione ai suoi capi non è zero. Se vuoi trovare la tensione ai capi di $J$ per calcolarne la potenza, cercala su un percorso parallelo fatto solo di resistori e generatori di tensione di cui conosci già correnti e f.e.m.
]

== 2.3 Esempi svolti con Kirchhoff e Regola del Taglio

=== Esempio svolto 2 — Rete a due generatori di tensione con bilancio delle potenze

Dati: $E_1 = 10 "V"$, $R_1 = 1 Omega$, $R = R_3 = 4 Omega$, $E_2 = 5 "V"$, $R_2 = 2 Omega$. Calcolare le tre correnti di ramo $I_1, I_2, I_3$ e verificare la soluzione con il bilancio delle potenze.

#testo-figura(
  "../figures/01.3/01.3_fig14_sofia_es1_kirchhoff.png",
  [Schema della rete d'aula con due nodi A, B e tre rami orientati.],
  img-width: 40%,
)[
  Descrizione dello schema: ci sono due nodi, A in alto e B in basso, e tre rami in parallelo tra loro. Nel ramo sinistro $E_1$ (polo positivo in alto, barretta lunga) è in serie a $R_1$ con corrente $I_1$ entrante in A. Nel ramo centrale c'è $R$ (chiamato anche $R_3$) con corrente $I_3$ diretta da A verso B. Nel ramo destro $E_2$ (barretta lunga in alto) è in serie a $R_2$ con corrente $I_2$ entrante in A (freccia verso sinistra).
]

=== Passo 1 — Conteggio e scrittura del sistema di Kirchhoff

Abbiamo $n = 2$ nodi e $r = 3$ rami, senza generatori di corrente: servono $n - 1 = 1$ KCL e $r - (n - 1) = 2$ KVL.
1. KCL al nodo A (entranti = uscenti):
  $ I_1 + I_2 = I_3 $
2. KVL alla maglia destra (percorrenza da A verso B su $R$, poi verso destra su $R_2$ e su attraverso $E_2$ fino ad A): $I_3$ è concorde, $I_2$ è concorde, $E_2$ spinge verso A (concorde):
  $ R I_3 + R_2 I_2 - E_2 = 0 arrow.r.double 4 I_3 + 2 I_2 = 5 $
3. KVL alla maglia esterna (percorrenza antioraria: da A scendiamo su $E_1$ e $R_1$ fino a B, poi risaliamo su $R_2$ ed $E_2$ fino ad A): $E_1$ è discorde, $I_1$ è discorde, $I_2$ è concorde, $E_2$ è concorde, quindi:
  $ -E_1 + E_2 = -R_1 I_1 + R_2 I_2 arrow.r.double E_2 - R_2 I_2 + R_1 I_1 - E_1 = 0 arrow.r.double I_1 - 2 I_2 = 5 $

=== Passo 2 — Risoluzione algebrica del sistema

Dalla terza equazione ricaviamo $I_1$ in funzione di $I_2$:
$ I_1 = 5 + 2 I_2 $
Sostituiamo $I_1$ nella KCL per esprimere anche $I_3$ in funzione di $I_2$:
$ I_3 = I_1 + I_2 = (5 + 2 I_2) + I_2 = 5 + 3 I_2 $
Sostituiamo $I_3$ nella seconda equazione ($4 I_3 + 2 I_2 = 5$):
$ 4 (5 + 3 I_2) + 2 I_2 = 5 arrow.r.double 20 + 12 I_2 + 2 I_2 = 5 arrow.r.double 14 I_2 = -15 arrow.r.double I_2 = - 15 / 14 approx -1.071 "A" $
Il segno negativo indica che la corrente $I_2$ in realtà scorre nel verso opposto alla freccia disegnata (esce dal nodo A ed entra nel polo positivo di $E_2$). Ricaviamo ora $I_1$ e $I_3$:
$ I_1 = 5 + 2 (- 15 / 14) = 5 - 15 / 7 = (35 - 15) / 7 = 20 / 7 approx 2.857 "A" $
$ I_3 = I_1 + I_2 = 20 / 7 - 15 / 14 = (40 - 15) / 14 = 25 / 14 approx 1.786 "A" $
La tensione tra i nodi A e B vale quindi:
$ V_(A B) = R_3 I_3 = 4 dot 25 / 14 = 50 / 7 approx 7.143 "V" $

=== Passo 3 — Bilancio delle potenze (verifica)

#testo-figura(
  "../figures/01.3/01.3_fig15_sofia_es1_potenze.png",
  [Stesso circuito con i punti intermedi C e D e le polarità per il calcolo delle potenze.],
  img-width: 40%,
)[
  Usiamo la convenzione dell'utilizzatore per tutti i bipoli (potenza positiva = assorbita, negativa = erogata). Sui tre resistori la potenza è sempre positiva ($R I^2$). Su $E_1$ la corrente $I_1$ esce dal polo positivo, quindi la corrente entrante nel polo positivo è $-I_1$; analogamente su $E_2$ la corrente entrante nel polo positivo è $-I_2$.
]

Calcoliamo le cinque potenze:
- Resistore $R_1$: $P_(R 1) = R_1 I_1^2 = 1 dot (20 / 7)^2 = 400 / 49 approx +8.16 "W"$
- Resistore $R_2$: $P_(R 2) = R_2 I_2^2 = 2 dot (- 15 / 14)^2 = 450 / 196 = 225 / 98 approx +2.30 "W"$
- Resistore $R_3$: $P_(R 3) = R_3 I_3^2 = 4 dot (25 / 14)^2 = 2500 / 196 = 625 / 49 approx +12.76 "W"$
- Generatore $E_1$: $P_(E 1) = E_1 dot (-I_1) = 10 dot (- 20 / 7) = - 200 / 7 approx -28.57 "W"$ (eroga)
- Generatore $E_2$: $P_(E 2) = E_2 dot (-I_2) = 5 dot (+ 15 / 14) = + 75 / 14 approx +5.36 "W"$ (assorbe, viene caricato da $E_1$)

Controllo del bilancio:
$ sum P = 8.16 + 2.30 + 12.76 - 28.57 + 5.36 = 0.01 approx 0 "W" $
(In frazioni esatte: $400/49 + 225/98 + 625/49 - 200/7 + 75/14 = (800 + 225 + 1250 - 2800 + 525)/98 = 0 / 98 = 0 "W"$).

=== Esempio svolto 3 — Rete con generatore di corrente reale e Regola del Taglio

Dati: $E_1 = 2 "V"$, $R_1 = 1 Omega$, $R = 10 Omega$, $R_J = 20 Omega$, e un generatore ideale di corrente $J$ orientato verso il basso. Risolvere il circuito nei due casi $J = 2 "A"$ e $J = 1 "A"$, e nel secondo caso calcolare le potenze generate ed erogate.

#coppia-figure(
  "../figures/01.3/01.3_fig16_sofia_es2_nodi_cc.png",
  [Circuito iniziale con i nodi cortocircuitati D–H e F–M evidenziati in arancione.],
  "../figures/01.3/01.3_fig17_sofia_es2_taglio.png",
  [Applicazione della Regola del Taglio: il taglio rosso apre il ramo sinistro dopo la prima KVL.],
)

Commento degli schemi: i punti D e H in alto sono collegati da un semplice filo senza componenti, quindi formano un unico nodo topologico ($D equiv H$); lo stesso vale in basso per F e M ($F equiv M$). I nodi sono dunque $n = 2$ e i rami sono $r = 4$ (il ramo sinistro $E_1$–$R_1$ con corrente $I_1$, indicata $I$ in figura, entrante in D; il ramo centrale $R$ con corrente $I_R$ verso l'alto, entrante in D; il ramo $R_J$ con corrente $I_(R J)$ uscente da H verso il basso; il ramo destro con $J$ uscente da H verso il basso). Poiché la corrente del ramo con $J$ è nota, le incognite sono $r - 1 = 3$ ($I_1, I_R, I_(R J)$). Servono $n - 1 = 1$ KCL e $3 - 1 = 2$ KVL, evitando la maglia con $J$.

=== Passo 1 — Scrittura delle equazioni con la Regola del Taglio

1. KCL al nodo superiore ($D equiv H$, entranti positive):
  $ I_1 + I_R - I_(R J) - J = 0 $
2. Prima KVL sulla maglia sinistra $(F - R_1 - E_1 - D - R - F)$ percorsa in senso orario ($I_1$ concorde, $E_1$ concorde, $I_R$ discorde):
  $ R_1 I_1 - R I_R = E_1 arrow.r.double 1 dot I_1 - 10 I_R = 2 arrow.r.double I_1 = 2 + 10 I_R $
  Applichiamo ora il taglio rosso sul ramo sinistro $(E_1, R_1)$, come mostrato nella figura a destra.
3. Seconda KVL sulla maglia residua senza generatori di corrente $(F - R - D - H - R_J - M - F)$, percorsa in senso orario ($I_R$ concorde, $I_(R J)$ concorde, nessuna f.e.m.):
  $ R I_R + R_J I_(R J) = 0 arrow.r.double 10 I_R + 20 I_(R J) = 0 arrow.r.double I_R = -2 I_(R J) $

=== Passo 2 — Risoluzione per Caso a ($J = 2 "A"$) e Caso b ($J = 1 "A"$)

Sostituiamo $I_R = -2 I_(R J)$ in $I_1 = 2 + 10 I_R$:
$ I_1 = 2 + 10 (-2 I_(R J)) = 2 - 20 I_(R J) $
Inseriamo $I_1$ e $I_R$ nella KCL ($I_1 + I_R - I_(R J) = J$):
$ (2 - 20 I_(R J)) + (-2 I_(R J)) - I_(R J) = J arrow.r.double 2 - 23 I_(R J) = J arrow.r.double I_(R J) = (2 - J) / 23 $

- Caso a ($J = 2 "A"$):
  $ I_(R J) = (2 - 2) / 23 = 0 "A" , quad I_R = -2 dot 0 = 0 "A" , quad I_1 = 2 - 0 = 2 "A" $
  Tutta la corrente di $E_1$ va dritta nel generatore $J$, la tensione $V_(D F) = E_1 - R_1 I_1 = 2 - 2 = 0 "V"$ e su $R$ e $R_J$ non passa corrente.
- Caso b ($J = 1 "A"$):
  $ I_(R J) = (2 - 1) / 23 = 1 / 23 approx 0.0435 "A" $
  $ I_R = -2 dot 1 / 23 = - 2 / 23 approx -0.0870 "A" $
  $ I_1 = 2 - 20 / 23 = (46 - 20) / 23 = 26 / 23 approx 1.130 "A" $
  Controllo KCL: $26/23 - 2/23 - 1/23 - 1 = 23/23 - 1 = 0$.

=== Passo 3 — Tensione ai capi di J e potenze nel Caso b ($J = 1 "A"$)

Per trovare la tensione $V_(H M)$ ai capi del generatore di corrente $J$, usiamo uno qualsiasi dei rami in parallelo tra i nodi $D equiv H$ e $F equiv M$ (ad esempio il ramo $E_1$–$R_1$):
$ V_(H M) = V_(D F) = E_1 - R_1 I_1 = 2 - 1 dot 26 / 23 = 20 / 23 approx 0.870 "V" $
(Verifica sugli altri due rami: $V_(D F) = R_J I_(R J) = 20 dot 1/23 = 20/23 "V"$, e $V_(D F) = -R I_R = -10 dot (-2/23) = 20/23 "V"$).

Calcoliamo le potenze (in convenzione dell'utilizzatore):
- Potenza generata da $E_1$: $P_("gen " E 1) = E_1 dot (-I_1) = 2 dot (- 26 / 23) = - 52 / 23 approx -2.26 "W"$ (eroga).
- Potenza erogata dal generatore reale $(E_1, R_1)$ ai morsetti D–F:
  $ P_("erog " E 1 - R 1) = V_(D F) dot (-I_1) = 20 / 23 dot (- 26 / 23) = - 520 / 529 approx -0.98 "W" $
  (la differenza $P_(R 1) = R_1 I_1^2 = 676/529 approx +1.28 "W"$ è dissipata nella resistenza interna $R_1$).
- Potenza del generatore ideale $J$: la corrente $J = 1 "A"$ va da H verso M, cioè entra nel morsetto positivo H ($V_(H M) > 0$), quindi in convenzione dell'utilizzatore ha segno positivo:
  $ P_("gen " J) = V_(H M) dot J = 20 / 23 dot 1 = + 20 / 23 approx +0.87 "W" quad text("(assorbe)") $
- Potenza del generatore reale $(J, R_J)$ ai morsetti H–M (corrente entrante in H nel blocco destro $= I_(R J) + J = 1/23 + 1 = 24/23 "A"$):
  $ P_("erog " J - R J) = V_(H M) dot (I_(R J) + J) = 20 / 23 dot 24 / 23 = + 480 / 529 approx +0.91 "W" quad text("(assorbe)") $
- Verifica bilancio ai morsetti D–F: $P_("erog " E 1 - R 1) + P_R + P_("erog " J - R J) = -520/529 + 10 dot (2/23)^2 + 480/529 = (-520 + 40 + 480)/529 = 0 "W"$.

= 3. Metodo dei Potenziali ai Nodi (Analisi Nodale)

Con Kirchhoff diretto, una rete con 4 nodi e 6 rami richiede un sistema di 6 equazioni in 6 incognite. Il metodo dei potenziali ai nodi (analisi nodale) riduce drasticamente il lavoro: invece di cercare subito le $r$ correnti di ramo, prende come incognite le sole $(n - 1)$ tensioni dei nodi rispetto a un nodo di riferimento. Nell'esempio appena citato, le incognite scendono da 6 a 3. Inoltre l'analisi nodale ha validità generale: funziona per qualunque rete, anche non planare.

== 3.1 Procedimento in 6 passi in assenza di generatori di tensione

#analogia-box("Analogia: le altitudini sul livello del mare")[
  Per misurare l'altezza di tutte le montagne di una regione non serve ricordare la differenza di quota tra ogni coppia di cime: basta fissare lo zero sul livello del mare e dare a ogni cima la sua altitudine. Da quelle sole altitudini ricavi subito il dislivello tra due cime qualunque facendo una semplice sottrazione. Nell'analisi nodale il livello del mare è il nodo di riferimento (massa, potenziale zero) e le altitudini sono i potenziali nodali $v_1, v_2, dots$
]

Quando nella rete sono presenti resistori e generatori di corrente (ma nessun generatore di tensione), l'analisi nodale si svolge in 6 passi fissi:
1. Scegli un nodo come nodo di riferimento (o massa, simbolo di terra): il suo potenziale è posto uguale a zero. Conviene scegliere il nodo su cui converge il maggior numero di rami.
2. Assegna le tensioni di nodo incognite $v_1, v_2, dots, v_(n-1)$ a tutti gli altri $(n - 1)$ nodi, sempre con il polo positivo sul nodo e il negativo sul nodo di riferimento.
3. Fissa arbitrariamente il verso delle correnti in ogni ramo resistivo.
4. Applica la KCL a ciascuno degli $(n - 1)$ nodi non di riferimento.
5. Usa la legge di Ohm per esprimere ogni corrente di ramo in funzione delle tensioni di nodo: la corrente scorre dal potenziale più alto a quello più basso, quindi per un resistore $R$ tra il nodo $a$ e il nodo $b$ (con freccia da $a$ a $b$) vale:
  $ i = (v_a - v_b) / R = G (v_a - v_b) $
  dove $G = 1 / R$ è la conduttanza del resistore.
6. Risolvi il sistema lineare nelle $(n - 1)$ tensioni di nodo e poi sostituiscile nelle relazioni del passo 5 per trovare tutte le correnti di ramo.

#testo-figura(
  "../figures/01.3/01.3_fig04_analisi_nodale_base.png",
  [Rete a 3 nodi per l'analisi nodale con riferimento (massa) sul nodo 3.],
  img-width: 38%,
)[
  Applichiamo i 6 passi allo schema qui a destra. Il nodo 3 in basso è scelto come massa ($v_3 = 0$). Le incognite sono le due tensioni di nodo $v_1$ e $v_2$ (frecce dal nodo 3 ai nodi 1 e 2). Le correnti sui resistori sono scelte come $i_1$ (da 1 a 3 su $R_1$), $i_2$ (da 1 a 2 su $R_2$) e $i_3$ (da 2 a 3 su $R_3$). Il generatore $I_1$ entra nel nodo 1, mentre $I_2$ esce dal nodo 1 ed entra nel nodo 2.
]

Scriviamo le due KCL (passo 4):
- Nodo 1 (entrante = uscenti): $I_1 = I_2 + i_1 + i_2$
- Nodo 2 (entranti = uscente): $I_2 + i_2 = i_3$

Sostituiamo la legge di Ohm (passo 5), ricordando che $i_1 = (v_1 - 0)/R_1 = G_1 v_1$, $i_2 = (v_1 - v_2)/R_2 = G_2 (v_1 - v_2)$ e $i_3 = (v_2 - 0)/R_3 = G_3 v_2$:
- Nodo 1: $I_1 = I_2 + G_1 v_1 + G_2 (v_1 - v_2) arrow.r.double (G_1 + G_2) v_1 - G_2 v_2 = I_1 - I_2$
- Nodo 2: $I_2 + G_2 (v_1 - v_2) = G_3 v_2 arrow.r.double -G_2 v_1 + (G_2 + G_3) v_2 = I_2$

In forma matriciale compatta il sistema diventa:
$ mat(G_1 + G_2, -G_2; -G_2, G_2 + G_3) vec(v_1, v_2) = vec(I_1 - I_2, I_2) $

== 3.2 Generatori di tensione nell'analisi nodale: riferimento e Supernodo

#analogia-box("Analogia: una passerella rigida tra due terrazze")[
  Se tra due terrazze (due nodi) c'è una rampa fissa che obbliga la terrazza di sinistra a stare sempre 20 metri più in alto di quella di destra, non puoi sapere quanta gente attraversa la rampa solo guardando l'altezza, perché la rampa non ha attrito (resistenza zero). Però puoi fare due cose facilissime: prima avvolgi entrambe le terrazze in un unico recinto (il supernodo) e conti tutte le persone che entrano ed escono dal recinto; poi annoti il vincolo fisso di dislivello ($v_1 - v_2 = 20$).
]

La presenza di un generatore ideale di tensione (indipendente o controllato) in un ramo impedisce di applicare la legge di Ohm su quel ramo, perché la corrente nel generatore non è determinata dalla sua tensione. Si distinguono due casi:

1. Caso 1 — Generatore di tensione collegato tra un nodo $k$ e il riferimento: è il caso più favorevole, perché fissa direttamente il potenziale di quel nodo e riduce di 1 il numero di incognite. Nello schema seguente il generatore $V_1$ è tra il nodo 1 e la massa, quindi:
  $ v_1 - V_1 = 0 arrow.r.double v_1 = V_1 $
2. Caso 2 — Generatore di tensione collegato tra due nodi non di riferimento: si racchiudono i due nodi, il generatore di tensione e gli eventuali rami ad esso collegati in parallelo dentro una superficie chiusa chiamata supernodo (o nodo generalizzato).

#figure(
  image("../figures/01.3/01.3_fig05_supernodo_schema.png", width: 80%),
  caption: [Analisi nodale con generatori di tensione: V#sub[1] fissa v#sub[1] al riferimento (Caso 1); V#sub[2] tra i nodi 2 e 3 forma un supernodo (Caso 2).],
)

Commento dello schema: $V_1$ collega il nodo 1 alla massa, fissando subito $v_1 = V_1$. Il generatore $V_2$ collega invece il nodo 2 al nodo 3 (nessuno dei due è massa): l'ovale tratteggiato li racchiude formando il supernodo. Nota che nelle frecce dello schema grafico le tensioni di nodo incognite compaiono in maiuscolo ($V_1, V_2, V_3$), ma nel testo le scriviamo in minuscolo ($v_1, v_2, v_3$) per distinguerle nettamente dai generatori $V_1$ e $V_2$. Le correnti che attraversano il confine del supernodo sono $i_1$ (da $R_1$, entrante), $i_4$ (da $R_4$, entrante), $i_2$ (verso $R_2$, uscente) e $i_3$ (verso $R_3$, uscente).

Scriviamo la KCL al contorno del supernodo:
$ i_1 + i_4 = i_2 + i_3 arrow.r.double (v_1 - v_2) / R_1 + (v_1 - v_3) / R_4 = v_2 / R_2 + v_3 / R_3 $

Poiché le incognite nel supernodo sono due ($v_2$ e $v_3$), serve una seconda equazione: la KVL sulla maglia $S$ che contiene il generatore $V_2$ e i riferimenti a massa dei nodi 2 e 3.

#testo-figura(
  "../figures/01.3/01.3_fig06_supernodo_kvl.png",
  [Maglia ausiliaria S per scrivere l'equazione di vincolo KVL del supernodo.],
  img-width: 42%,
)[
  Percorrendo la maglia $S$ in senso orario: saliamo dalla massa al nodo 2 (tensione $v_2$), attraversiamo $V_2$ dal pallino verso il polo negativo (scendiamo di $V_2$) e scendiamo dal nodo 3 alla massa (tensione $v_3$). Otteniamo l'equazione di vincolo del supernodo:
  $ v_2 - V_2 - v_3 = 0 arrow.r.double v_2 - v_3 = V_2 $
]

Ricorda le tre proprietà del supernodo:
- il generatore di tensione interno al supernodo fornisce l'equazione di vincolo (KVL) necessaria per legare i due potenziali nodali;
- un supernodo non ha una tensione propria (ciascuno dei suoi nodi mantiene il proprio potenziale distinto);
- un supernodo richiede sempre l'applicazione congiunta sia della KCL (alla superficie chiusa) sia della KVL (alla maglia del generatore).

== 3.3 Esempio svolto con due supernodi e generatore controllato

In questo esempio compare un simbolo a rombo: rappresenta un generatore controllato (o pilotato), cioè un generatore la cui tensione o corrente non è un numero fisso ma dipende da una tensione o da una corrente in un altro ramo del circuito (lo studieremo in dettaglio nel sottoblocco successivo; qui ci basta sapere che si tratta esattamente come un normale generatore, aggiungendo l'espressione della grandezza pilota).

=== Esempio svolto 4 — Analisi nodale con due supernodi e VCVS

Consideriamo la rete in figura con quattro nodi non di riferimento (1, 2, 3, 4), massa in basso, un generatore indipendente di corrente da $10 "A"$ entrante nel nodo 2, un generatore indipendente di tensione da $20 "V"$ tra i nodi 1 e 2 (pallino su 1) e un generatore di tensione controllato in tensione (VCVS) di valore $3 v_x$ tra i nodi 3 e 4 (pallino su 3), dove $v_x$ è la tensione ai capi del resistore da $3 Omega$ con $+$ sul nodo 1 e $-$ sul nodo 4. Determinare i quattro potenziali nodali $v_1, v_2, v_3, v_4$ e le correnti di ramo $i_1, dots, i_5$.

#figure(
  image("../figures/01.3/01.3_fig07_esempio_supernodi.png", width: 82%),
  caption: [Circuito con due supernodi (1–2 e 3–4), un generatore indipendente da 20 V e un generatore controllato 3v#sub[x].],
)

Commento dello schema: i generatori di tensione $20 "V"$ e $3 v_x$ sono entrambi collegati tra nodi non di riferimento, quindi formano due supernodi: il supernodo 1–2 e il supernodo 3–4. I resistori sono $2 Omega$ tra 1 e massa ($i_2$ verso massa), $3 Omega$ tra 1 e 4 ($i_1$ da 1 a 4), $6 Omega$ tra 2 e 3 ($i_3$ da 3 verso 2), $4 Omega$ tra 3 e massa ($i_5$ verso massa) e $1 Omega$ tra 4 e massa ($i_4$ verso massa). La grandezza pilota è $v_x = v_1 - v_4$.

=== Passo 1 — KCL ai due supernodi

1. KCL al supernodo 1–2 (entranti = uscenti: entrano $10 "A"$ e $i_3$; escono $i_1$ e $i_2$):
  $ 10 + i_3 = i_1 + i_2 $
  Esprimiamo le correnti con la legge di Ohm:
  $ 10 + (v_3 - v_2) / 6 = (v_1 - v_4) / 3 + v_1 / 2 $
  Moltiplichiamo tutto per 6 per eliminare i denominatori:
  $ 60 + v_3 - v_2 = 2 (v_1 - v_4) + 3 v_1 arrow.r.double 5 v_1 + v_2 - v_3 - 2 v_4 = 60 $
2. KCL al supernodo 3–4 (entra $i_1$; escono $i_3, i_4, i_5$):
  $ i_1 = i_3 + i_4 + i_5 $
  Esprimiamo le correnti con la legge di Ohm:
  $ (v_1 - v_4) / 3 = (v_3 - v_2) / 6 + v_4 / 1 + v_3 / 4 $
  Moltiplichiamo tutto per 12 (minimo comune multiplo di 3, 6 e 4):
  $ 4 (v_1 - v_4) = 2 (v_3 - v_2) + 12 v_4 + 3 v_3 arrow.r.double 4 v_1 + 2 v_2 - 5 v_3 - 16 v_4 = 0 $

=== Passo 2 — Equazioni di vincolo (KVL) sui due supernodi

#figure(
  image("../figures/01.3/01.3_fig08_esempio_supernodi_maglie.png", width: 66%),
  caption: [Maglie ausiliarie M#sub[1] e M#sub[2] per le KVL dei due supernodi (la maglia M#sub[3] è ridondante).],
)

Commento dello schema: servono due KVL (una per ciascun supernodo) per arrivare a 4 equazioni in 4 incognite.
1. Maglia $M_1$ (supernodo 1–2, senso orario): saliamo su $v_1$, scendiamo di $20 "V"$ (dal pallino al $-$), scendiamo su $v_2$:
  $ v_1 - 20 - v_2 = 0 arrow.r.double v_1 - v_2 = 20 arrow.r.double v_2 = v_1 - 20 $
2. Maglia $M_2$ (supernodo 3–4, senso orario): saliamo su $v_3$, scendiamo di $3 v_x$, scendiamo su $v_4$:
  $ v_3 - 3 v_x - v_4 = 0 $
  Sostituendo $v_x = v_1 - v_4$ otteniamo:
  $ v_3 - 3 (v_1 - v_4) - v_4 = 0 arrow.r.double -3 v_1 + v_3 + 2 v_4 = 0 arrow.r.double 3 v_1 - v_3 - 2 v_4 = 0 $
  (La terza maglia $M_3$ darebbe $-2 v_1 - v_2 + v_3 + 2 v_4 = 20$, che è solo la combinazione delle prime due e non va aggiunta).

=== Passo 3 — Risoluzione numerica completa del sistema

Sostituendo $v_2 = v_1 - 20$ nelle due KCL si ottiene il sistema $3 times 3$ in $v_1, v_3, v_4$:
- dalla prima KCL: $5 v_1 + (v_1 - 20) - v_3 - 2 v_4 = 60 arrow.r.double 6 v_1 - v_3 - 2 v_4 = 80$
- dalla seconda KCL: $4 v_1 + 2 (v_1 - 20) - 5 v_3 - 16 v_4 = 0 arrow.r.double 6 v_1 - 5 v_3 - 16 v_4 = 40$
- dalla KVL $M_2$: $3 v_1 - v_3 - 2 v_4 = 0$

In forma matriciale:
$ mat(3, -1, -2; 6, -1, -2; 6, -5, -16) vec(v_1, v_3, v_4) = vec(0, 80, 40) $
Nota come si risolve subito per sottrazione! Sottraiamo la prima riga dalla seconda riga:
$ (6 v_1 - v_3 - 2 v_4) - (3 v_1 - v_3 - 2 v_4) = 80 - 0 arrow.r.double 3 v_1 = 80 arrow.r.double v_1 = 80 / 3 approx 26.67 "V" $
Da $v_2 = v_1 - 20$ ricaviamo subito $v_2$:
$ v_2 = 80 / 3 - 20 = 20 / 3 approx 6.67 "V" $
Dalla prima riga ($3 v_1 - v_3 - 2 v_4 = 0$) sappiamo che $v_3 + 2 v_4 = 3 v_1 = 80$, quindi $v_3 = 80 - 2 v_4$. Sostituiamo nella terza riga ($6 v_1 - 5 v_3 - 16 v_4 = 40$, dove $6 v_1 = 160$):
$ 160 - 5 (80 - 2 v_4) - 16 v_4 = 40 arrow.r.double 160 - 400 + 10 v_4 - 16 v_4 = 40 $
$ -6 v_4 = 280 arrow.r.double v_4 = - 140 / 3 approx -46.67 "V" $
Infine ricaviamo $v_3$:
$ v_3 = 80 - 2 (- 140 / 3) = (240 + 280) / 3 = 520 / 3 approx 173.33 "V" $

=== Passo 4 — Calcolo delle correnti di ramo

- $i_1 = (v_1 - v_4) / 3 = (80 / 3 - (- 140 / 3)) / 3 = 220 / 9 approx 24.44 "A"$
- $i_2 = v_1 / 2 = (80 / 3) / 2 = 40 / 3 approx 13.33 "A"$
- $i_3 = (v_3 - v_2) / 6 = (520 / 3 - 20 / 3) / 6 = 500 / 18 = 250 / 9 approx 27.78 "A"$
- $i_4 = v_4 / 1 = - 140 / 3 approx -46.67 "A"$
- $i_5 = v_3 / 4 = (520 / 3) / 4 = 130 / 3 approx 43.33 "A"$

Controllo KCL al supernodo 1–2: $10 + i_3 = 10 + 250/9 = 340/9 "A"$; $i_1 + i_2 = 220/9 + 120/9 = 340/9 "A"$. Controllo KCL al supernodo 3–4: $i_3 + i_4 + i_5 = 250/9 - 420/9 + 390/9 = 220/9 = i_1$. Tutto torna esattamente.

== 3.4 Scrittura diretta per ispezione e fondamento matriciale

Quando la rete contiene solo resistori e generatori indipendenti di corrente (nessun generatore di tensione e nessun generatore controllato), il sistema nodale può essere scritto direttamente in forma matriciale per ispezione senza passare dalle correnti di ramo:
$ bold(G) bold(v) = bold(i) $
dove per una rete con $N$ nodi non di riferimento:
- $G_(k k)$ (elemento sulla diagonale principale): somma di tutte le conduttanze collegate direttamente al nodo $k$;
- $G_(k j) = G_(j k)$ (elemento fuori diagonale, con $k != j$): somma cambiata di segno di tutte le conduttanze collegate direttamente tra il nodo $k$ e il nodo $j$;
- $v_k$: tensione incognita del nodo $k$ rispetto al riferimento;
- $i_k$: somma algebrica delle correnti di tutti i generatori indipendenti di corrente collegati al nodo $k$ (positive se entranti, negative se uscenti).

In assenza di generatori controllati la matrice delle conduttanze $bold(G)$ è sempre simmetrica ($G_(k j) = G_(j k)$). Se invece è presente un generatore controllato (ad esempio un generatore di corrente pilotato dalla tensione di un altro ramo), conviene scrivere la KCL al nodo interessato, esprimere la tensione pilota in funzione dei potenziali nodali e aggiornare la corrispondente riga della matrice: in questo caso la matrice perde la simmetria.

Fondamento matriciale (per l'orale): raccogliamo in vettori colonna tutte le correnti di ramo ($bold(j)$), le tensioni di ramo ($bold(v)$), i potenziali dei nodi non di riferimento ($bold(e)$) e i generatori indipendenti di corrente e di tensione presenti nei rami ($bold(j)_s$ e $bold(v)_s$), mentre $bold(G)$ indica qui la matrice diagonale delle conduttanze dei rami. Definendo la matrice di incidenza ridotta $bold(A)$ (con righe per gli $n - 1$ nodi non di riferimento e colonne per i rami: $a_(i k) = +1$ se il ramo $k$ esce dal nodo $i$, $-1$ se entra, $0$ se non incide), la KCL si scrive $bold(A) bold(j) = bold(0)$ e la KVL si scrive $bold(v) = bold(A)^T bold(e)$. Sostituendo la legge costitutiva dei rami $bold(j) = bold(j)_s + bold(G) (bold(v) - bold(v)_s)$ si ottiene il sistema nodale generale:
$ bold(Y)_n bold(e) = bold(b)_s , quad bold(Y)_n = bold(A) bold(G) bold(A)^T , quad bold(b)_s = bold(A) (bold(G) bold(v)_s - bold(j)_s) $
La forma $bold(Y)_n = bold(A) bold(G) bold(A)^T$ dimostra rigorosamente che la matrice nodale è simmetrica e definita positiva (cioè ha determinante strettamente positivo ed è sempre invertibile, quando lo è $bold(G)$), garantendo che il sistema ammette sempre un'unica soluzione.

= 4. Metodo delle Correnti agli Anelli (Analisi agli Anelli)

Il metodo delle correnti agli anelli è il procedimento duale dell'analisi nodale: invece delle tensioni di nodo, prende come incognite delle correnti fittizie circolanti nei singoli anelli del circuito e utilizza le KVL al posto delle KCL.

== 4.1 Circuiti planari, anelli e procedimento in 4 passi

#analogia-box("Analogia: le piastrelle di un pavimento con vortici d'acqua")[
  Immagina un pavimento piatto diviso in poche piastrelle rettangolari (gli anelli). In ogni piastrella disegni un piccolo vortice d'acqua che gira sempre in senso orario lungo il bordo della piastrella. Sul lato esterno di una piastrella scorre un solo vortice; sul lato condiviso tra due piastrelle adiacenti i due vortici scorrono in versi opposti, quindi la corrente vera in quel lato è semplicemente la differenza tra i due vortici.
]

Definizioni preliminari:
- Anello: una maglia che non contiene altri rami al proprio interno (le "finestre" elementari del circuito).
- Circuito planare: un circuito che può essere disegnato su un piano senza che nessun ramo ne incroci un altro. Attenzione: un circuito disegnato con incroci può comunque essere planare se è possibile ridisegnarlo senza incroci.
- Limite di applicabilità: l'analisi agli anelli può essere applicata solo ai circuiti planari (a differenza dell'analisi nodale, che è generale).

#figure(
  image("../figures/01.3/01.3_fig09_circuito_planare.png", width: 55%),
  caption: [A) Circuito disegnato con incroci tra i rami da 5 ohm e 6 ohm; B) Lo stesso circuito ridisegnato senza incroci: è quindi planare.],
)

Commento dello schema: nella figura A i rami da $5 Omega$ (tra i nodi 1 e 5) e da $6 Omega$ (tra i nodi 2 e 5) si incrociano con il ramo centrale da $4 Omega$ (tra 4 e 3). Portando all'esterno il ramo da $5 Omega$ a sinistra e quello da $6 Omega$ a destra (figura B, sdoppiando graficamente il nodo 5 in basso collegato da un filo), tutti gli incroci spariscono: il circuito è topologicamente identico ed è planare.

Quando la rete è planare e contiene solo resistori e generatori di tensione (nessun generatore di corrente), l'analisi agli anelli si svolge in 4 passi fissi:
1. Assegna una corrente di anello ($i_1, i_2, dots, i_n$) a ciascuno degli anelli del circuito. Per comodità e per evitare errori di segno conviene orientarle tutte nello stesso verso (di norma tutte in senso orario).
2. Applica la KVL a ciascun anello.
3. Esprimi le tensioni sui resistori tramite la legge di Ohm in funzione delle correnti di anello: su un resistore esterno scorre una sola corrente di anello, mentre su un resistore condiviso tra l'anello $k$ e l'anello $j$ (con versi entrambi orari) scorre la differenza $(i_k - i_j)$.
4. Risolvi il sistema lineare nelle correnti di anello e ricava le correnti reali di ramo combinando le correnti di anello.

#figure(
  image("../figures/01.3/01.3_fig10_analisi_anelli_base.png", width: 70%),
  caption: [Circuito planare a due anelli con correnti d'anello orarie i#sub[1], i#sub[2] e correnti di ramo I#sub[1], I#sub[2], I#sub[3].],
)

Applichiamo i 4 passi alla figura qui sopra. Le correnti d'anello sono $i_1$ (anello sinistro, oraria) e $i_2$ (anello destro, oraria). Le correnti reali di ramo sono legate alle correnti d'anello dalle relazioni:
$ I_1 = i_1 , quad I_2 = i_2 , quad I_3 = i_1 - i_2 $
Scriviamo le due KVL (percorrendo entrambi gli anelli in senso orario):
- Anello 1 ($V_1$ ha il pallino in alto, concorde):
  $ V_1 = R_1 i_1 + R_3 (i_1 - i_2) arrow.r.double (R_1 + R_3) i_1 - R_3 i_2 = V_1 $
- Anello 2 ($V_2$ ha il pallino in alto, quindi in senso orario si entra dal $+$ e si esce dal $-$, discorde):
  $ -V_2 = R_2 i_2 + R_3 (i_2 - i_1) arrow.r.double -R_3 i_1 + (R_2 + R_3) i_2 = -V_2 $

In forma matriciale:
$ mat(R_1 + R_3, -R_3; -R_3, R_2 + R_3) vec(i_1, i_2) = vec(V_1, -V_2) $

== 4.2 Generatori di corrente nell'analisi agli anelli: anello singolo e Superanello

#analogia-box("Analogia: togliere la parete tra due stanze per misurare il perimetro esterno")[
  Immagina due stanze adiacenti divise da una parete in cui c'è una pompa a portata fissa (un generatore di corrente). Non puoi fare il giro di una singola stanza attraversando la parete, perché non conosci la caduta di pressione ai capi della pompa. Allora abbatti temporaneamente quella parete interna e fai il giro lungo il perimetro esterno comune delle due stanze (il superanello); poi usi la portata nota della pompa per scrivere il legame diretto tra i due vortici delle stanze.
]

Quando in un circuito planare è presente un generatore ideale di corrente (indipendente o controllato), si presentano due casi duali rispetto a quelli visti per i generatori di tensione nell'analisi nodale:

1. Caso 1 — Generatore di corrente presente in un solo anello (ramo esterno): la corrente di quell'anello è immediatamente fissata dal generatore di corrente (con segno $+$ se concorde al verso dell'anello, $-$ se discorde), riducendo di 1 le incognite. Non occorre scrivere la KVL su quell'anello.
2. Caso 2 — Generatore di corrente in comune a due anelli: si forma un superanello, escludendo il generatore di corrente e tutti gli eventuali elementi in serie ad esso sul ramo comune. Si scrive poi la KVL lungo il contorno esterno del superanello e la KCL su uno dei due nodi di estremità del ramo escluso.

Ricorda le tre proprietà del superanello:
- il generatore di corrente nel ramo escluso non viene dimenticato: fornisce l'equazione di vincolo (KCL) che lega le due correnti di anello;
- un superanello non ha una corrente propria (le correnti di anello $i_1$ e $i_2$ restano distinte lungo i rispettivi tratti del contorno);
- un superanello richiede sempre l'applicazione congiunta sia della KVL (al contorno del superanello) sia della KCL (su un nodo del ramo comune).

== 4.3 Esempi svolti: caso 1, superanello semplice e superanello composto

=== Esempio svolto 5 — Generatore di corrente su un solo anello (Caso 1)

Trovare le correnti d'anello $i_1$ e $i_2$ nella rete in figura: l'anello 1 contiene $10 "V"$ (pallino in alto), $4 Omega$ in alto e $6 Omega$ sul ramo centrale; l'anello 2 contiene $6 Omega$, $3 Omega$ in alto e un generatore ideale di corrente da $5 "A"$ sul ramo destro con freccia verso l'alto.

#figure(
  image("../figures/01.3/01.3_fig11_anelli_caso1_gen_corrente.png", width: 72%),
  caption: [Analisi agli anelli, Caso 1: il generatore da 5 A appartiene solo all'anello 2.],
)

Svolgimento passo per passo:
1. Sull'anello 2 il generatore da $5 "A"$ punta verso l'alto, mentre la corrente oraria $i_2$ sul ramo destro punta verso il basso (versi opposti):
  $ i_2 = -5 "A" $
2. Scriviamo la KVL sull'anello 1 in senso orario ($10 "V"$ concorde):
  $ 10 = 4 i_1 + 6 (i_1 - i_2) $
3. Sostituiamo $i_2 = -5 "A"$ e risolviamo:
  $ 10 = 4 i_1 + 6 (i_1 - (-5)) = 4 i_1 + 6 i_1 + 30 = 10 i_1 + 30 $
  $ 10 i_1 = 10 - 30 = -20 arrow.r.double i_1 = -2 "A" $

=== Esempio svolto 6 — Superanello semplice (Caso 2)

Trovare le correnti d'anello $i_1$ e $i_2$ nella rete in figura: $20 "V"$ (pallino in alto) sul ramo sinistro, $6 Omega$ in alto a sinistra, ramo centrale tra i nodi 0 e 1 con generatore di corrente da $6 "A"$ (freccia verso l'alto) in serie a $2 Omega$, $10 Omega$ in alto a destra e $4 Omega$ sul ramo destro.

#figure(
  image("../figures/01.3/01.3_fig12_superanello_schema.png", width: 88%),
  caption: [A sinistra: ramo comune con 6 A e 2 ohm da escludere; a destra: il superanello risultante per la scrittura della KVL.],
)

Commento dello schema: il generatore da $6 "A"$ è condiviso tra l'anello 1 e l'anello 2. Escludiamo l'intero ramo centrale (sia il generatore da $6 "A"$ sia il resistore da $2 Omega$ in serie ad esso), ottenendo il superanello a destra. Osserva che lungo il contorno del superanello, $6 Omega$ è attraversato da $i_1$, mentre $10 Omega$ e $4 Omega$ sono attraversati da $i_2$.

Svolgimento passo per passo:
1. KVL al contorno del superanello (senso orario):
  $ 20 = 6 i_1 + 10 i_2 + 4 i_2 arrow.r.double 6 i_1 + 14 i_2 = 20 $
2. Equazione di vincolo (KCL al nodo 0 in basso): la corrente $i_2$ entra nel nodo 0 da destra, mentre $i_1$ esce verso sinistra e $6 "A"$ esce verso l'alto:
  $ i_2 = 6 + i_1 $
3. Sostituiamo $i_2 = 6 + i_1$ nella KVL del superanello:
  $ 6 i_1 + 14 (6 + i_1) = 20 arrow.r.double 6 i_1 + 84 + 14 i_1 = 20 arrow.r.double 20 i_1 = -64 arrow.r.double i_1 = - 64 / 20 = -3.2 "A" $
4. Ricaviamo $i_2$:
  $ i_2 = 6 + (-3.2) = 2.8 "A" $
  Nota che il resistore da $2 Omega$ in serie al generatore da $6 "A"$ non influisce sulle correnti d'anello: in quel ramo scorre comunque $6 "A"$ imposti dal generatore di corrente.

=== Esempio svolto 7 — Superanello composto con generatore controllato (CCCS)

Determinare le quattro correnti d'anello $i_1, i_2, i_3, i_4$ nel circuito in figura. La rete ha 4 anelli (tutti orientati in senso orario): $2 Omega$ in alto sull'anello 1; generatore indipendente da $5 "A"$ (freccia a destra) tra anello 1 e anello 2; $6 Omega$ a sinistra sull'anello 2; generatore di corrente controllato in corrente (CCCS) di valore $3 i_0$ (freccia verso il basso, entrante nel nodo Q) tra anello 2 e anello 3; $4 Omega$ in alto sull'anello 3; $8 Omega$ tra anello 3 e anello 4; $2 Omega$ in alto sull'anello 4; generatore da $10 "V"$ (pallino in alto) a destra sull'anello 4, con corrente pilota $i_0$ diretta verso l'alto.

#figure(
  image("../figures/01.3/01.3_fig13_esempio_superanello_composto.png", width: 68%),
  caption: [Circuito a 4 anelli: i generatori di corrente 5 A e 3i#sub[0] fondono gli anelli 1, 2 e 3 in un unico superanello (linea tratteggiata).],
)

Commento dello schema: i due generatori di corrente ($5 "A"$ e $3 i_0$) sono entrambi su rami interni condivisi; escludendoli entrambi si fondono gli anelli 1, 2 e 3 in un unico superanello grande (evidenziato dal tratteggio). L'anello 4 a destra resta invece un anello normale. Sul ramo destro la corrente pilota $i_0$ va verso l'alto mentre $i_4$ scende, quindi $i_0 = -i_4$.

=== Passo 1 — Scrittura delle 4 equazioni

1. KVL al superanello composto 1–2–3 (senso orario, nessuna f.e.m. sul suo contorno):
  $ 2 i_1 + 4 i_3 + 8 (i_3 - i_4) + 6 i_2 = 0 arrow.r.double 2 i_1 + 6 i_2 + 12 i_3 - 8 i_4 = 0 $
  Dividendo tutto per 2:
  $ i_1 + 3 i_2 + 6 i_3 - 4 i_4 = 0 $
2. KCL al nodo P (vincolo del generatore da $5 "A"$): sul ramo tra 1 e 2, $i_2$ va verso destra (concorde a $5 "A"$) e $i_1$ va verso sinistra (discorde), quindi $i_2 - i_1 = 5$:
  $ i_2 = i_1 + 5 $
3. KCL al nodo Q (vincolo del generatore controllato $3 i_0$): entrano $3 i_0$ dall'alto e $i_3$ da destra, esce $i_2$ verso sinistra, quindi $i_2 = 3 i_0 + i_3$. Poiché $i_0 = -i_4$:
  $ i_2 = i_3 - 3 i_4 $
4. KVL all'anello 4 (senso orario; il generatore da $10 "V"$ ha il pallino in alto, quindi è discorde al senso orario):
  $ -10 = 8 (i_4 - i_3) + 2 i_4 arrow.r.double -8 i_3 + 10 i_4 = -10 $
  Dividendo tutto per 2:
  $ 5 i_4 - 4 i_3 = -5 $

=== Passo 2 — Risoluzione algebrica esatta

Dalla (2) abbiamo $i_1 = i_2 - 5$. Sostituendo nella (1):
$ (i_2 - 5) + 3 i_2 + 6 i_3 - 4 i_4 = 0 arrow.r.double 4 i_2 + 6 i_3 - 4 i_4 = 5 $
Sostituendo ora la (3), cioè $i_2 = i_3 - 3 i_4$, in quest'ultima equazione:
$ 4 (i_3 - 3 i_4) + 6 i_3 - 4 i_4 = 5 arrow.r.double 10 i_3 - 16 i_4 = 5 $
Mettiamo a sistema questa equazione con la (4) ($-4 i_3 + 5 i_4 = -5$): moltiplichiamo la prima per 2 e la seconda per 5 per eliminare $i_3$:
- $20 i_3 - 32 i_4 = 10$
- $-20 i_3 + 25 i_4 = -25$

Sommando membro a membro:
$ -7 i_4 = -15 arrow.r.double i_4 = 15 / 7 approx 2.143 "A" $
Ricaviamo ora a cascata $i_3, i_2, i_1$:
- dalla (4): $4 i_3 = 5 i_4 + 5 = 75 / 7 + 35 / 7 = 110 / 7 arrow.r.double i_3 = 55 / 14 approx 3.929 "A"$
- dalla (3): $i_2 = i_3 - 3 i_4 = 55 / 14 - 45 / 7 = (55 - 90) / 14 = - 35 / 14 = - 5 / 2 = -2.5 "A"$
- dalla (2): $i_1 = i_2 - 5 = -2.5 - 5 = -7.5 "A"$

(Nota pratica: se arrotondi a una sola cifra decimale ottieni $i_3 approx 3.9 "A"$ e $i_4 approx 2.1 "A"$, ma nel controllo delle equazioni conviene tenere sempre le frazioni esatte $55/14$ e $15/7$ per non accumulare errori di arrotondamento).

== 4.4 Scrittura diretta per ispezione, dualità e fondamento matriciale

Quando una rete planare contiene solo resistori e generatori indipendenti di tensione e tutte le correnti di anello sono scelte in senso orario, il sistema agli anelli si scrive direttamente per ispezione:
$ bold(R) bold(i) = bold(v) $
dove per una rete con $N$ anelli:
- $R_(k k)$ (elemento diagonale): somma di tutte le resistenze appartenenti all'anello $k$;
- $R_(k j) = R_(j k)$ (elemento fuori diagonale, con $k != j$): somma cambiata di segno di tutte le resistenze condivise tra l'anello $k$ e l'anello $j$;
- $i_k$: corrente incognita dell'anello $k$ (oraria);
- $v_k$: somma algebrica di tutti i generatori indipendenti di tensione nell'anello $k$, presi con segno positivo se concordi al senso orario e negativo se discordi.

Se si scelgono versi non tutti orari per le correnti di anello, l'elemento fuori diagonale $R_(k j)$ ha segno positivo se $i_k$ e $i_j$ scorrono concordemente sul ramo comune, negativo se scorrono in versi opposti. Anche in questo caso, la matrice $bold(R)$ è simmetrica purché non vi siano generatori controllati.

Dualità e fondamento matriciale (per l'orale): a ogni grafo planare $G$ (da non confondere con la matrice delle conduttanze $bold(G)$) privo di nodi di separazione (si dice grafo articolato un grafo che si spezza in due parti sconnesse rimuovendo un solo nodo) corrisponde un grafo duale $hat(G)$ in cui gli anelli di $G$ diventano i nodi di $hat(G)$ — dove l'anello esterno, cioè la regione illimitata all'esterno del circuito, diventa il nodo di riferimento — e i lati si corrispondono ruotati di $90 degree$ in senso orario. Indicando con $bold(i)$ il vettore delle correnti di anello, con $bold(j)$ e $bold(v)$ le correnti e tensioni di ramo, con $bold(j)_s$ e $bold(v)_s$ i generatori indipendenti di ramo e con $bold(R)$ la matrice diagonale delle resistenze di ramo, definiamo la matrice di incidenza agli anelli ridotta $bold(M)$ (che coincide con la matrice di incidenza nodale del grafo duale). La KVL si scrive $bold(M) bold(v) = bold(0)$ e le correnti di ramo si esprimono come $bold(j) = bold(M)^T bold(i)$. Inserendo la legge costitutiva dei rami si ottiene il sistema generale agli anelli:
$ bold(Z)_n bold(i) = bold(b) , quad bold(Z)_n = bold(M) bold(R) bold(M)^T , quad bold(b) = bold(M) (bold(R) bold(j)_s - bold(v)_s) $
Esattamente duale al sistema nodale $bold(Y)_n bold(e) = bold(b)_s$.

= 5. Guida alla Scelta del Metodo ed Errori Tipici d'Esame

== 5.1 Quando scegliere ciascun metodo

Davanti a un circuito nuovo all'esame, fermati 30 secondi prima di scrivere equazioni e conta nodi, rami, anelli e tipo di generatori:

#table(
  columns: (26%, 37%, 37%),
  table.header([Metodo], [Quando conviene sceglierlo], [Numero di incognite e limiti]),
  [Semplificazioni (serie, parallelo, equivalenza E–J)], [Quando l'esercizio chiede una sola grandezza (es. la potenza di un solo generatore) e la rete è riducibile.], [Nessun sistema; attenzione: riducendo si perdono le correnti interne ai blocchi semplificati.],
  [Kirchhoff + Regola del Taglio], [Reti piccole (2–3 rami) oppure quando il testo chiede esplicitamente di applicare Kirchhoff.], [$r - n_J$ incognite; non attraversare mai un generatore di corrente con una KVL.],
  [Potenziali ai Nodi (Analisi Nodale)], [Pochi nodi ($n - 1$ piccolo), molti rami in parallelo, generatori di corrente, oppure circuiti non planari.], [$n - 1$ incognite (meno 1 per ogni generatore di tensione al riferimento); vale sempre.],
  [Correnti agli Anelli (Analisi agli Anelli)], [Pochi anelli ($r - n + 1$ piccolo), molti generatori di tensione in serie ai rami, rete planare.], [$r - n + 1$ incognite (meno 1 per ogni generatore di corrente esterno); vale solo per circuiti planari.],
)

== 5.2 Check-list anti-trabocchetto prima di consegnare

1. Hai accorpato tutti i nodi uniti da cortocircuiti prima di contare $n$?
2. Nelle KVL di Kirchhoff, hai evitato di attraversare rami con generatori ideali di corrente?
3. Nei supernodi hai scritto sia la KCL al contorno del supernodo sia la KVL di vincolo del generatore interno?
4. Nei superanelli hai escluso sia il generatore di corrente sia gli elementi in serie ad esso, e hai scritto sia la KVL del contorno sia la KCL di vincolo su un nodo del ramo escluso?
5. In presenza di generatori controllati, hai espresso la grandezza pilota ($v_x$ o $i_0$) in funzione delle incognite del metodo (tensioni di nodo o correnti d'anello) prima di risolvere il sistema?
6. Hai verificato le correnti trovate con una KCL/KVL non usata o con il bilancio delle potenze ($sum P = 0$)?

= Bibliografia

Materiale didattico ufficiale del corso `[1945]` Elettrotecnica (UniME, Prof. B. Azzerboni — programma solo monofase) utilizzato per la stesura e gli schemi di questa dispensa:
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=1")[B. Azzerboni, _Metodi di analisi delle reti elettriche_ (`teoria-04-metodi-analisi-reti.pdf`), pp. 1–21.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Sofia-Gregorio-Blocco-01-Reti-DC.pdf#page=13")[Appunti di lezione — Blocco 01 Reti DC (`Sofia-Gregorio-Blocco-01-Reti-DC.pdf`), pp. 13–23.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Divisi/Docsity-Blocco-01-Reti-DC.pdf#page=17")[Appunti integrativi — Blocco 01 Reti DC (`Docsity-Blocco-01-Reti-DC.pdf`), pp. 17–43.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[Archivio correzioni d'esame (`errata-compiti.pdf`), p. 1.]
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/RELAZIONI.md")[Mappa relazioni tra prove d'esame e materiale didattico (`RELAZIONI.md`).]
