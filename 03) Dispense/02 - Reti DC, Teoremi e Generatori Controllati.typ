// Dispensa d'Esame Ufficiale di [1945] Elettrotecnica — Prof. Bruno Azzerboni & Anna Giordano (UniME)
// Moduli 01–04 (Weekend 0): Reti DC, Metodi Sistematici, Teoremi delle Reti e Generatori Controllati
// Stile Unico Clean Blu Reale (#0038a8) per tablet via _stile.typ (Budget KLM-GOMS: 27.0 min) — SOLO MONOFASE

#import "_stile.typ": *

#show: dispensa-doc.with(
  title: "Moduli 01–04: Reti DC, Teoremi e Generatori Controllati",
  short-title: "[1945] Elettrotecnica — Dispensa 02",
  subtitle: "Prof. Bruno Azzerboni & Anna Giordano · Weekend 0 (DC Core) · Budget KLM-GOMS: 27.0 min",
)

#analogia-box("Idea in Parole Semplici e Ponte da Fisica II — Reti DC Core")[
  Pensa a una rete elettrica lineare in corrente continua come a una rete idraulica a regime stazionario: i generatori di tensione impongono un salto di quota (pressione), i generatori di corrente impongono una portata fissa e i resistori oppongono attrito proporzionale al flusso. La differenza decisiva rispetto a Fisica II sta negli strumenti: invece di scrivere ogni volta tutte le equazioni di Kirchhoff a mano, in Elettrotecnica puoi sostituire intere sottoreti con un solo bipolo equivalente (Thévenin o Norton) oppure calcolare la tensione tra due nodi principali in un colpo solo (Millman). (Archetipo Core 80%: 51,4% delle prove testuali 2021–2026; solo monofase.)
]

== Mappa di Svolgimento su Foglio Protocollo (Budget KLM-GOMS: 27.0 Minuti)

#table(
  columns: (1.25fr, 3.25fr, 1.45fr, 1.05fr),
  align: (center, left, center, center),
  hrule-top,
  table.header(
    [Fase / Sezione],
    [Oggetto della Dimostrazione e Passaggi Chiave],
    [Fonti Ufficiali],
    [Tempo Reale],
  ),
  hrule-mid,
  [Fase 0: Convenzioni], [Utilizzatore vs generatore, bipoli serie/parallelo, $Y arrow.l.r Delta$], [teoria-01, 02, 03], [3.5 min],
  [Punto 1: Metodi], [Kirchhoff, taglio, nodi e anelli modificati (supernodi/supermaglie)], [teoria-04 pp. 2–20], [5.0 min],
  [Punto 2: Teoremi], [PSE, Thévenin, Norton, Millman esteso e rami invarianti], [teoria-05, 06, 02 p. 16], [6.5 min],
  [Punto 3: Controllati], [4 tipologie, calcolo $R_"th"$ con generatore di prova $V_p \/ I_p$], [teoria-07 pp. 2–21], [5.5 min],
  [Punto 4: Esempi DC], [Rete Millman con $R$ su $J$ + rete VCCS verificati], [`solve_circuit.py`], [6.5 min],
  [*Totale d'Esame*], [*Trattazione analitica completa e verifica numerica (Moduli 01–04)*], [*Sofia G. pp. 1–49*], [*27.0 min*],
  hrule-bot,
)

= 1. Reset Notazioni (Fisica II vs Elettrotecnica) e Bipoli Lineari

Prima di risolvere qualunque circuito dell'Es. 1 occorre fissare le convenzioni adottate nel corso del Prof. Bruno Azzerboni (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2")[teoria-01 pp. 2–6], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=11")[Sofia Gregorio pp. 11–14]):

1. Convenzione dell'utilizzatore (bipoli passivi): la corrente $i$ entra nel morsetto contrassegnato con $+$ della tensione $v$. Per il resistore lineare vale $v = R i$ ($i = G v$ con $G = 1/R$), e la potenza assorbita è $p = v i = R i^2 >= 0$.
2. Convenzione del generatore (sorgenti): la corrente $i$ esce dal morsetto $+$ della tensione $e$. Se $p = e i > 0$ il generatore eroga potenza attiva alla rete; se $p < 0$ la assorbe (caso frequente in reti con più generatori).
3. Generatori indipendenti ideali e reali (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=2")[teoria-02 pp. 2–5]): un generatore reale di tensione ($E$ in serie a $R_i$) equivale esternamente a un generatore reale di corrente ($J = E / R_i$ in parallelo a $R_i$). Non si pongono mai due generatori ideali di tensione diversi in parallelo, né due generatori ideali di corrente diversi in serie; se in parallelo a un generatore ideale di tensione $E$ vi è un resistore (o un ramo con $J$), per i morsetti esterni il generatore $E$ è prevalente e fissa la tensione.
4. Spostamento dei generatori (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=2")[teoria-03 pp. 2–6]): un generatore ideale di tensione si può spostare oltre un nodo inserendo su ciascun ramo adiacente un generatore di uguale tensione con polarità, rispetto al nodo, opposta a quella del generatore eliminato (`teoria-03` p. 2); un generatore ideale di corrente si può spostare lungo una maglia chiusa sostituendolo con generatori di uguale corrente in parallelo ai singoli rami della maglia (`teoria-03` p. 4).
5. Partitori e trasformazione stella–triangolo ($Y arrow.l.r Delta$) (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=3")[teoria-01 pp. 3–6], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=25")[Sofia Gregorio pp. 25–26]):
   $ v_k = V dot R_k / (sum_j R_j) quad ("serie"), quad quad i_k = I dot G_k / (sum_j G_j) = I dot (1\/R_k) / (sum_j 1\/R_j) quad ("parallelo") $
   $ R_a = (R_"ab" R_"ca") / (R_"ab" + R_"bc" + R_"ca") quad (Delta -> Y), quad quad R_"ab" = (R_a R_b + R_b R_c + R_c R_a) / R_c quad (Y -> Delta) $

= 2. Kirchhoff, Regola del Taglio e Metodi Sistematici

In una rete connessa con $l$ lati (rami) e $n$ nodi (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=2")[teoria-04 pp. 2–5]):
1. Prima legge di Kirchhoff (LKC): la somma algebrica delle correnti entranti (o uscenti) in un nodo è nulla ($n - 1$ equazioni indipendenti). Estesa a qualunque superficie chiusa che racchiude una sottorete prende il nome di regola del taglio: la somma delle correnti che attraversano la superficie di taglio è zero.
2. Seconda legge di Kirchhoff (LKT): la somma algebrica delle tensioni lungo una maglia chiusa è nulla ($l - n + 1$ equazioni indipendenti).
3. Metodo dei potenziali nodali (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=6")[teoria-04 pp. 6–12, 19]): si sceglie un nodo di riferimento ($V_0 = 0$). Senza generatori ideali di tensione, la matrice delle conduttanze $bold(G) bold(v) = bold(i)$ ha sulla diagonale la somma delle conduttanze incidenti al nodo e fuori diagonale le mutue conduttanze cambiate di segno. In presenza di un generatore ideale di tensione tra due nodi non di riferimento si fondono i due nodi in un supernodo, scrivendo la LKC sul taglio attorno al supernodo e l'equazione di vincolo $v_a - v_b = E$.
4. Metodo delle correnti agli anelli (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=13")[teoria-04 pp. 13–18, 20]): si assegnano correnti fittizie di anello $i_(m k)$ in senso concorde. Se un lato interno contiene un generatore ideale di corrente $J$, si evita di attraversarlo formando una supermaglia e aggiungendo il vincolo tra le due correnti di anello adiacenti ($i_(m 1) - i_(m 2) = J$).

= 3. Teoremi delle Reti Lineari: PSE, Thévenin, Norton e Millman

Un circuito è lineare se tutti i suoi bipoli hanno caratteristica esterna lineare (omogeneità e additività) (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=2")[teoria-05 pp. 2–5]):

1. Principio di Sovrapposizione degli Effetti (PSE): la risposta (tensione o corrente) in qualsiasi ramo è la somma algebrica delle risposte dovute a ciascun generatore indipendente agente da solo, avendo spento gli altri (generatore di tensione $->$ cortocircuito; generatore di corrente $->$ circuito aperto). Il PSE non si applica mai direttamente alle potenze perché $p = R i^2$ è quadratica.

#grid(
  columns: (1.05fr, 1.0fr),
  gutter: 10pt,
  [
    2. Teorema di Thévenin (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=2")[teoria-06 pp. 2–4]): ogni rete lineare vista da una coppia di morsetti A–B equivale a un generatore reale di tensione con f.e.m. $E_0 = V_("AB",0)$ (tensione a vuoto ai morsetti A–B scollegando il carico) in serie a una resistenza equivalente $R_e = R_"th"$ vista da A–B dopo aver passivato i soli generatori indipendenti.
    3. Teorema di Norton (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=5")[teoria-06 pp. 5–7]): dualmente, la stessa rete equivale a un generatore ideale di corrente $J_N = I_"cc"$ (corrente di cortocircuito tra A e B, da A verso B) in parallelo alla medesima $R_N = R_"th"$, con $E_0 = R_"th" I_"cc"$.
  ],
  [
    #figure(
      image("figures/02_dc_teoremi/fig01_thevenin_equivalente.png", width: 96%),
      caption: [Equivalenza esterna di Thévenin ai morsetti A–B (teoria-06 p. 2).]
    )
  ]
)

4. Teorema di Millman esteso (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=16")[teoria-02 p. 16], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=8")[teoria-07 p. 8]): per una rete binodale tra i nodi A e B composta da rami con generatori reali di tensione ($E_k$–$R_k$), rami puramente resistivi ($E_k = 0$) e rami con generatori ideali di corrente ($J_m$):
   $ V_"AB" = (sum_k E_k / R_k + sum_m J_m) / (sum_k 1 / R_k) $
   dove $E_k$ e $J_m$ hanno segno $+$ se puntano verso il nodo A e $-$ se puntano verso il nodo B.

#grid(
  columns: (1.05fr, 1.0fr),
  gutter: 10pt,
  [
    Componenti che non influenzano Millman (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=16")[teoria-02 p. 16]):
    - qualunque resistore (o impedenza) in serie a un generatore ideale di corrente non entra né al denominatore né al numeratore (la corrente del ramo è fissata da $J_m$);
    - qualunque resistore in parallelo a un generatore ideale di tensione dentro un ramo trasformabile, o collegato fra due rami con generatori ideali di tensione verso il nodo comune, non altera le correnti nei nodi A–B.
  ],
  [
    #figure(
      image("figures/02_dc_teoremi/fig03_millman_componenti_invarianti.png", width: 82%),
      caption: [Componenti segnati con X che non entrano nella formula di Millman (teoria-02 p. 16).]
    )
  ]
)

5. Nota sul Teorema di Reciprocità (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-08-teorema-di-reciprocita.pdf#page=2")[teoria-08 pp. 2–5]): nel fascicolo ufficiale il docente dimostra il teorema di reciprocità specificamente per gli accoppiamenti induttivi ($M_(12) = M_(21)$ mediante bilancio del lavoro magnetico su ciclo chiuso), argomento ripreso nel Modulo 05.

= 4. Generatori Controllati (Dipendenti) e Calcolo di $R_"th"$

Un generatore controllato genera una tensione o una corrente proporzionale a una grandezza pilota ($V_i$ o $I_i$) di un altro ramo della rete (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=2")[teoria-07 p. 2]):

#figure(
  image("figures/02_dc_teoremi/fig02_generatori_controllati.png", width: 88%),
  caption: [Le quattro tipologie: (a) GTDT/VCVS ($alpha_V V_i$), (b) GTDC/CCVS ($R_m I_i$), (c) GCDT/VCCS ($G_m V_i$), (d) GCDC/CCCS ($alpha_I I_i$) (teoria-07 p. 2).]
)

#attenzione-box("Regola d'Oro sui Generatori Controllati (teoria-07 pp. 12–21)")[
  I generatori controllati non si spengono mai né nel PSE né nel calcolo di $R_"th"$ ai morsetti A–B. Per calcolare $R_"th"$ in presenza di generatori controllati si spengono i soli generatori indipendenti e si applicano alternativamente: (1) un generatore di prova $V_p$ (o $I_p$) ad A–B ricavando $R_"th" = V_p / I_p$; oppure (2) il rapporto $R_"th" = V_"AB,0" / I_"cc"$ rispettando la coerenza dei segni. Con generatori controllati $R_"th"$ può risultare anche negativa. Se un generatore dipende da una grandezza del proprio stesso ramo, equivale a un resistore positivo o negativo (`teoria-07` p. 21).
]

= 5. Due Esercizi d'Esame Svolti e Verificati (`solve_circuit.py`)

== Esempio A — Rete Binodale con Trappola di Millman (`R` in serie a `J`)

Traccia: fra i nodi A e 0 sono collegati in parallelo quattro rami: (1) $E_1 = 24 "V"$ (+ verso A) in serie a $R_1 = 4 Omega$; (2) $E_2 = 12 "V"$ (+ verso 0, quindi $-12 "V"$ verso A) in serie a $R_2 = 6 Omega$; (3) generatore di corrente $J_1 = 3 "A"$ entrante in A in serie a $R_3 = 10 Omega$; (4) resistore $R_4 = 12 Omega$ tra A e 0. Determinare $V_"AB" = V_A$, le correnti di ramo e la tensione $V_(n_3)$ a monte di $R_3$.

1. Riconoscimento della trappola: il resistore $R_3 = 10 Omega$ è in serie al generatore ideale di corrente $J_1 = 3 "A"$, quindi per `teoria-02` p. 16 e `errata-compiti.pdf` p. 1 non entra in Millman.
2. Calcolo di $V_A$ con Millman:
   $ V_A = (24 / 4 + (-12) / 6 + 3 + 0 / 12) / (1 / 4 + 1 / 6 + 1 / 12) = (6 - 2 + 3) / (0.25 + 0.1667 + 0.0833) = 7 / 0.5 = 14.00 "V" $
3. Correnti di ramo (verso positivo da A verso 0, quindi $I_k = (V_A - E_k)/R_k$):
   - Ramo 1: $I_1 = (14 - 24) / 4 = -2.50 "A"$ (il generatore $E_1$ eroga $2.50 "A"$ in A).
   - Ramo 2: $I_2 = (14 - (-12)) / 6 = 26 / 6 = +4.333 "A"$.
   - Ramo 3: $I_3 = -J_1 = -3.00 "A"$ (costante); a monte di $R_3$ si ha $V_(n_3) = V_A + J_1 R_3 = 14 + 3 dot 10 = 44.00 "V"$.
   - Ramo 4: $I_4 = 14 / 12 = +1.167 "A"$. Somma uscente da A: $-2.50 + 4.333 - 3.00 + 1.167 = 0.00 "A"$.

== Esempio B — Equivalente di Thévenin/Norton con Generatore Controllato VCCS

Traccia: una rete DC contiene $V_1 = 12 "V"$ (+ su $n_1$, $-$ su $0$), $R_1 = 4 Omega$ tra $n_1$ e $x$, $R_2 = 4 Omega$ tra $x$ e $0$, $R_3 = 2 Omega$ tra $x$ e A, e un generatore di corrente controllato in tensione (VCCS) $G_1 = 0.25 v_x$ diretto da $0$ verso A (con $v_x = V_x - V_0$). Calcolare Thévenin/Norton ai morsetti A–0 e la tensione $V_A$ con carico $R_L = 10 Omega$ tra A e $0$.

1. Tensione a vuoto $V_"th" = V_(A,0)$: a morsetti A–0 aperti la LKC al nodo A impone $(V_A - V_x)/2 - 0.25 V_x = 0$, da cui $V_A = 1.5 V_x$ e la corrente da $x$ verso A vale $-0.25 V_x$. Scrivendo la LKC al nodo $x$:
   $ (V_x - 12) / 4 + V_x / 4 - 0.25 V_x = 0 quad ==> quad (0.25 + 0.25 - 0.25) V_x = 3 quad ==> quad V_x = 12.00 "V" $
   Quindi $V_"th" = 1.5 dot 12 = 18.00 "V"$.
2. Corrente di cortocircuito $I_N = I_"cc"$ (cortocircuitando A con $0$, $V_A = 0$): la LKC al nodo $x$ diventa:
   $ (V_x - 12) / 4 + V_x / 4 + V_x / 2 = 0 quad ==> quad V_x = 3.00 "V" $
   La corrente che esce da A verso il cortocircuito è la somma dei rami in A: $I_"cc" = V_x / R_3 + 0.25 V_x = 3 / 2 + 0.25 dot 3 = 2.25 "A"$.
3. Resistenza equivalente $R_"th"$ (e verifica con generatore di prova):
   $ R_"th" = V_"th" / I_"cc" = 18.00 / 2.25 = 8.00 Omega $
   (Attenzione: spegnendo per errore $G_1$ si otterrebbe $(4 || 4) + 2 = 4.00 Omega$, sbagliato del 50%.) Applicando invece $V_p$ ad A–0 con $V_1 = 0$: al nodo $x$ si ha $V_x (1/4 + 1/4 + 1/2) = V_p / 2 ==> V_x = 0.5 V_p$; la corrente entrante da $V_p$ è $I_p = (V_p - V_x)/2 - 0.25 V_x = (0.5 - 0.125) V_p = 0.125 V_p ==> R_"th" = V_p / I_p = 8.00 Omega$.
4. Verifica con carico $R_L = 10 Omega$ tra A e $0$: $V_A = V_"th" dot R_L / (R_"th" + R_L) = 18 dot 10 / 18 = 10.00 "V"$ (con $V_x = 8.00 "V"$ e corrente erogata da $V_1$ pari a $1.00 "A"$).

#table(
  columns: (1.5fr, 1.4fr, 1.3fr, 1.3fr, 1.4fr),
  align: (left, left, right, right, left),
  hrule-top,
  table.header(
    [Caso di Verifica],
    [Grandezza],
    [Analitico],
    [`solve_circuit.py`],
    [Stato (`< 1e-6`)],
  ),
  hrule-mid,
  [Esempio A (Millman)], [$V_A$ [V] / $R_"eq"$ [$Omega$]], [$14.000$ / $2.000$], [$14.000$ / $2.000$], [VERIFICATO],
  [Esempio A (MNA)], [$V_(n_3)$ [V] / $I_1$ [A]], [$44.000$ / $-2.500$], [$44.000$ / $-2.500$], [VERIFICATO],
  [Esempio B (Controllato)], [$V_"th"$ [V] / $I_N$ [A]], [$18.000$ / $2.250$], [$18.000$ / $2.250$], [VERIFICATO],
  [Esempio B (Controllato)], [$R_"th"$ [$Omega$] / $V_A (R_L)$ [V]], [$8.000$ / $10.000$], [$8.000$ / $10.000$], [VERIFICATO],
  hrule-bot,
)

= 6. Riscontro sulle Prove d'Esame (2021–2026) & Errata

Nelle prove scritte del Prof. Bruno Azzerboni i teoremi DC compaiono nel `51,4%` dei compiti testuali come Esercizio 1 (insieme al calcolo di $W_C, W_L$ a regime o potenze $P_R, P_J$):
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-11-25.pdf#page=1")[soluzione-2025-11-25.pdf (Es. 1)]: Norton + $P_(R_8)$ con generatore controllato.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-23.pdf#page=1")[soluzione-2025-01-23.pdf (Es. 1)]: Norton con generatore controllato.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-11-27.pdf#page=1")[soluzione-2024-11-27.pdf (Es. 1)]: Thévenin classico su rete mista.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-20.pdf#page=1")[soluzione-2024-09-20.pdf (Es. 1)]: Millman + calcolo potenze sui generatori.

Controllo errata (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[errata-compiti.pdf, p. 1]): attenzione alle soluzioni #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2023-02-01.pdf#page=1")[2023-02-01] ($R_p = R_5 || R$ anziché $R_2$) e #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2021-11-15.pdf#page=1")[2021-11-15] ($E_4 = E_1$).

== Quadro Sinottico & Domande Trabocchetto Orale (Moduli 01–04)

#table(
  columns: (1.25fr, 2.25fr, 2.1fr),
  align: (left, left, left),
  hrule-top,
  table.header(
    [Strumento / Legge],
    [Quando Conviene Usarlo],
    [Trappola Classica d'Esame],
  ),
  hrule-mid,
  [Utilizzatore / Generatore], [Sempre in Fase 0 su ogni bipolo], [Invertire i segni di $p = v i$ sui generatori che assorbono],
  [Millman esteso], [Reti riducibili a 2 nodi A–B in parallelo], [Includere $R$ o $Z$ in serie a un generatore ideale $J$],
  [PSE], [Reti lineari con più sorgenti indipendenti], [Applicarlo alle potenze $P = R i^2$ (non lineari)],
  [Thévenin / Norton], [Calcolo su 1 ramo finale, $C$, $L$ o carico], [Spegnere generatori controllati nel calcolo di $R_"th"$],
  hrule-bot,
)

1. "Come identifico qualunque componente elettrico?" — Dalla caratteristica tensione–corrente ai suoi morsetti (`teoria-01` p. 2).
2. "Differenza tra anello e maglia?" — Un anello è una maglia che non racchiude altre maglie al suo interno (`teoria-04`, Sofia Gregorio p. 15).
3. "Che potenza dissipa un resistore collegato a un ramo aperto?" — Nulla ($0 "W"$), perché non vi circola corrente ($p = R i^2 = 0$).
4. "Perché non si possono collegare in parallelo due generatori ideali di tensione diversi?" — Viola la LKT imponendo due tensioni diverse tra gli stessi due nodi (`teoria-02` p. 17).

