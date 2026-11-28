// Dispensa d'Esame Ufficiale di [1945] Elettrotecnica — Prof. Bruno Azzerboni & Anna Giordano (UniME)
// Modulo 08: Potenza in Regime Sinusoidale Monofase, Teorema di Boucherot e Rifasamento Monofase
// Stile Unico Clean Blu Reale (#0038a8) per tablet via _stile.typ (Budget KLM-GOMS: 27.5 min) — SOLO MONOFASE

#import "_stile.typ": *

#show: dispensa-doc.with(
  title: "Modulo 08: Potenza AC, Boucherot e Rifasamento Monofase",
  short-title: "[1945] Elettrotecnica — Dispensa 01",
  subtitle: "Prof. Bruno Azzerboni & Anna Giordano · Solo Monofase · Budget KLM-GOMS: 27.5 min",
)

#analogia-box("Traccia d'Esame e Idea in Parole Semplici — Modulo 08 (Solo Monofase)")[
  Immagina un impianto elettrico come una linea di trasporto idraulico: la potenza attiva P è il lavoro utile che arriva davvero a destinazione e scalda o muove i motori; la potenza reattiva Q è energia che rimbalza avanti e indietro tra generatore e campi magnetici senza produrre lavoro utile, ma ingombra i cavi aumentando la corrente I e le perdite per effetto Joule. Rifasare significa mettere un condensatore in parallelo al carico per fornire in loco questa energia di rimbalzo, alleggerendo la linea a monte. (Archetipo n. 1 Pareto 80/20: 75,7% delle prove testuali 2021–2026; solo monofase.)
]

== Mappa di Svolgimento su Foglio Protocollo (Budget KLM-GOMS: 27.5 Minuti)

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
  [Fase 0: Impostazione], [Convenzione utilizzatore, valori efficaci $V, I$, fasori $dot(V), dot(I)$], [teoria-22 pp. 11–16], [2.0 min],
  [Punto 1: Potenze AC], [Derivazione $p(t) = p_a + p_r$, $P, Q, S, macron(A)$, triangoli, max potenza], [teoria-22 pp. 11–18], [7.5 min],
  [Punto 2: Boucherot], [Bilancio $P_"tot", Q_"tot", S_"tot"$, 3 casi (RL, RL+RC, stesso $phi$)], [teoria-23 pp. 2–6], [5.0 min],
  [Punto 3: Rifasamento], [Schema $C$ parallelo, $C_"tot"$ e $C_"parz"$, effetto linea, criteri ENEL], [teoria-24 pp. 2–8], [7.0 min],
  [Punto 4: Esempio], [Impianto 3 carichi (RL+RL+RC), rif. $0.95$ vs $1.00$, $Delta I, Delta P_l$], [`solve_circuit.py`], [6.0 min],
  [*Totale d'Esame*], [*Trattazione analitica completa e verifica numerica (Solo Monofase)*], [*Sofia G. pp. 111–128*], [*27.5 min*],
  hrule-bot,
)

= 1. Potenza Istantanea, Attiva, Reattiva e Apparente (Regime Monofase)

In un bipolo lineare passivo $macron(Z) = R + j X = Z e^(j phi)$ in regime permanente sinusoidale (convenzione dell'utilizzatore: corrente entrante nel morsetto $+$), tensione e corrente istantanee espresse tramite i valori efficaci $V = V_M / sqrt(2)$ e $I = I_M / sqrt(2)$ sono (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=11")[teoria-22 p. 11], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=113")[Sofia Gregorio pp. 113–116]):
$ v(t) = sqrt(2) V sin(omega t + phi), quad i(t) = sqrt(2) I sin(omega t) $
dove $phi = phi_V - phi_I$ è lo sfasamento tensione–corrente ($phi > 0$ per carichi RL, $phi < 0$ per carichi RC).

== Scomposizione della Potenza Istantanea $p(t)$

Applicando le formule di Werner ($2 sin alpha sin beta = cos(alpha - beta) - cos(alpha + beta)$) e sviluppando $cos(2 omega t + phi)$ (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=12")[teoria-22 p. 12]):
$ p(t) = v(t) i(t) = 2 V I sin(omega t + phi) sin(omega t) = V I [ cos phi - cos(2 omega t + phi) ] $
$ p(t) = underbrace(V I cos phi (1 - cos 2 omega t), p_a (t) >= 0 " (attiva istantanea)") + underbrace(V I sin phi sin 2 omega t, p_r (t) " (reattiva istantanea)") $
La potenza istantanea oscilla a frequenza doppia ($2 f$) attorno al valor medio $P$, con ampiezza di oscillazione $S = V I$:
1. $p_a (t)$ (Potenza attiva istantanea): flusso unidirezionale ($p_a >= 0$) dissipato per effetto Joule nel resistore $R$; il suo valor medio nel periodo $T$ è la potenza attiva $P = V I cos phi = R I^2$ $["W"]$.
2. $p_r (t)$ (Potenza reattiva istantanea): flusso alternativo a valor medio nullo scambiato fra generatore e campi elettrico/magnetico; la sua ampiezza (con segno) è la potenza reattiva $Q = V I sin phi = X I^2$ $["var"]$ ($Q > 0$ induttiva, $Q < 0$ capacitiva).
3. Potenza apparente $S$ e potenza complessa $macron(A)$ (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=16")[teoria-22 p. 16], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=117")[Sofia Gregorio p. 117]):
$ macron(A) = dot(V) dot(I)^* = V e^(j phi_V) dot I e^(-j phi_I) = V I e^(j phi) = P + j Q, quad S = |macron(A)| = V I = sqrt(P^2 + Q^2) ["VA"], quad cos phi = P / S $

#figure(
  image("../figures/01_potenza_rifasamento/fig01_triangoli_potenze.png", width: 58%),
  caption: [Passaggio dal triangolo delle impedenze a quello delle tensioni (×I) e delle potenze (×I) per carico RL (teoria-23 p. 2).]
)

== Teorema del Massimo Trasferimento di Potenza Attiva

Consideriamo un generatore reale di tensione alternata di f.e.m. efficace $dot(E)$ e impedenza interna $macron(Z)_i = R_i + j X_i$ che alimenta un carico variabile $macron(Z)_c = R_c + j X_c$ (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=17")[teoria-22 pp. 17–18]). La corrente efficace nella maglia e la potenza attiva dissipata sul carico valgono:
$ I = E / abs(macron(Z)_i + macron(Z)_c) = E / sqrt((R_i + R_c)^2 + (X_i + X_c)^2) quad ==> quad P_c = R_c I^2 = R_c dot E^2 / ((R_i + R_c)^2 + (X_i + X_c)^2) $

1. Annullamento della reattanza totale: poiché $(X_i + X_c)^2 >= 0$ compare solo al denominatore, per massimizzare $P_c$ si impone $X_i + X_c = 0 ==> X_c = -X_i$ (risonanza della maglia).
2. Ottimizzazione della resistenza $R_c$: con $X_c = -X_i$ si ottiene $P_c (R_c) = E^2 R_c / (R_i + R_c)^2$. Derivando rispetto a $R_c$:
   $ (d P_c) / (d R_c) = E^2 dot ((R_i + R_c)^2 - 2 R_c (R_i + R_c)) / (R_i + R_c)^4 = E^2 dot (R_i - R_c) / (R_i + R_c)^3 = 0 quad ==> quad R_c = R_i $
   Poiché $(R_i + R_c)^3 > 0$, la derivata è positiva per $R_c < R_i$ e negativa per $R_c > R_i$: il punto $R_c = R_i$ è un massimo assoluto.
3. Condizione di adattamento coniugato e potenza massima:
   $ macron(Z)_c = macron(Z)_i^* quad (R_c = R_i, quad X_c = -X_i) quad ==> quad P_(c, max) = E^2 / (4 R_i) ["W"] $

Attenzione al rendimento (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=17")[teoria-22 p. 17]): in condizione di massimo trasferimento metà della potenza attiva è dissipata internamente su $R_i$, quindi $eta = P_c / (P_c + P_i) = 50\%$. Massima potenza non equivale a massimo rendimento: negli impianti si opera con $R_i << R_c$ per ottenere $eta -> 100\%$.

= 2. Il Teorema di Boucherot (Conservazione delle Potenze)

In qualunque rete elettrica lineare in regime permanente sinusoidale isofrequenziale composta da $n$ bipoli (connessi in serie, parallelo o topologia arbitraria), la potenza attiva e la potenza reattiva si conservano separatamente (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=2")[teoria-23 p. 2], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=117")[Sofia Gregorio p. 117]):
$ P_"tot" = sum_(k=1)^n P_k ["W"], quad Q_"tot" = sum_(k=1)^n plus.minus Q_k ["var"], quad macron(A)_"tot" = sum_(k=1)^n macron(A)_k = P_"tot" + j Q_"tot", quad S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2) ["VA"] $
Vale dunque la somma aritmetica per $P$ ($P_k >= 0$ per bipoli passivi), la somma algebrica per $Q$ ($+Q_L > 0$, $-Q_C < 0$) e la disuguaglianza triangolare per $S$: $S_"tot" <= sum_(k=1)^n S_k$.

== I Tre Casi Canonici del Prof. Azzerboni (`teoria-23` pp. 3–6)

1. Caso 1 — Carichi tutti R-L (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=3")[teoria-23 p. 3]): tutti i cateti $Q_k > 0$ sono concordi verso l'alto; con angoli $phi_k$ diversi vale $S_"tot" < S_1 + S_2 + S_3$.
2. Caso 2 — Carichi misti R-L e R-C (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=4")[teoria-23 p. 4]): un carico capacitivo ($Q_3 < 0$) compensa parzialmente la potenza reattiva induttiva: $Q_"tot" = Q_1 + Q_2 - |Q_3|$.
3. Caso 3 — Carichi con lo stesso angolo $phi$ (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=5")[teoria-23 pp. 5–6]): se tutti i bipoli hanno stesso modulo e stesso segno di $phi$, i vettori $macron(A)_k$ sono collineari e solo qui vale $S_"tot" = sum_(k=1)^n S_k$.

#figure(
  image("../figures/01_potenza_rifasamento/fig02_boucherot_rl_rc.png", width: 45%),
  caption: [Composizione grafica di Boucherot per due carichi RL e un carico RC (teoria-23 p. 4).]
)

= 3. Rifasamento Monofase: Principio, Formule e Criteri di Progetto

La maggior parte dei carichi industriali (motori, trasformatori, reattori) è di natura ohmico-induttiva ($macron(Z) = R + j omega L$, $cos phi < 1$). A parità di potenza attiva utile $P$ e tensione $V$, un basso fattore di potenza $cos phi$ impone una corrente di linea elevata $I = P / (V cos phi)$, causando maggiori perdite Joule $P_l = R_l I^2 prop 1 / (cos^2 phi)$, maggiori cadute $Delta V$ e sovradimensionamento delle linee (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=2")[teoria-24 pp. 2, 5]).

#grid(
  columns: (1.05fr, 1.0fr),
  gutter: 10pt,
  [
    == Circuito di Rifasamento in Parallelo
    Si inserisce ai morsetti del carico (tensione efficace $dot(V)_("CA")$) un condensatore $C$ in parallelo (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=2")[teoria-24 p. 2], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=125")[Sofia Gregorio pp. 125–128]):
    - $dot(I)_C = j omega C dot(V)_("CA")$ è in quadratura in anticipo ($+90 degree$) rispetto a $dot(V)_("CA")$.
    - Corrente a monte: $dot(I) = dot(I)_L + dot(I)_C = dot(V)_("CA") / (R + j omega L) + j omega C dot(V)_("CA")$.
    - Il condensatore fornisce in loco la potenza reattiva $Q_C = omega C V_("CA")^2$, scaricando linea e generatore.
  ],
  [
    #figure(
      image("../figures/01_potenza_rifasamento/fig03_circuito_rifasamento.png", width: 88%),
      caption: [Circuito di rifasamento monofase con linea $macron(Z)_l$ e condensatore $C$ (teoria-24 p. 2).]
    )
  ]
)

== Derivazione Analitica della Capacità $C$ (Metodo Correnti e Metodo Potenze)

1. Rifasamento Totale ($cos phi_r = 1 ==> tan phi_r = 0$) (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=3")[teoria-24 pp. 3, 6]):
   Si impone che $I_C = omega C V_("CA")$ annulli la componente reattiva $I_("Lr") = I_L sin phi = V_("CA") X / Z^2$ (ovvero $Q_C = Q_"carico"$):
   $ omega C V_("CA") = V_("CA") X / Z^2 quad ==> quad C_"tot" = X / (omega Z^2) = (omega L) / (omega (R^2 + omega^2 L^2)) = L / Z^2 = Q / (omega V_("CA")^2) ["F"] $
   In questa condizione il parallelo carico–condensatore è in risonanza e la corrente di linea è minima ($I_"min" = P / V_("CA")$).

2. Rifasamento Parziale ($phi_r < phi$, $cos phi_r > cos phi$) (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=3")[teoria-24 pp. 3–4, 6]):
   Dal triangolo delle correnti (o dal bilancio $Q_"dopo" = Q - Q_C = P tan phi_r$):
   $ tan phi_r = (I_L sin phi - I_C) / (I_L cos phi) = X / R - (omega C Z^2) / R quad <==> quad Q_C = Q - Q_"dopo" = P (tan phi - tan phi_r) $
   $ C = Q_C / (omega V^2) = (P (tan phi - tan phi_r)) / (omega V^2) = (X - R tan phi_r) / (omega Z^2) ["F"] $

== Effetto dell'Impedenza di Linea e Criteri Pratici/ENEL (`teoria-24` pp. 7–8)

- Invarianza del fattore di potenza al variare di $V_("CA")$ (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=7")[teoria-24 p. 7]): riducendo $I$, cala la caduta su $macron(Z)_S + macron(Z)_l$ e $V_("CA")^*$ sale. Poiché sia $Q^* = X (I_L^*)^2$ sia $Q_C^* = omega C (V_("CA")^*)^2$ scalano come $(V_("CA")^*)^2$, il rapporto rimane identico e $cos phi_r$ non varia.
- Perché in pratica si preferisce il rifasamento parziale ($cos phi_r approx 0.90 - 0.95$) (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=8")[teoria-24 p. 8]): (1) passare da $0.95$ a $1.00$ quasi raddoppia $C$ e costi; (2) a carico ridotto un $C$ dimensionato per $cos phi = 1$ rende la rete capacitiva (sovratensioni / effetto Ferranti); (3) tolleranze dei banchi commerciali.

#table(
  columns: (1.5fr, 0.9fr, 2.9fr),
  align: (center, center, left),
  hrule-top,
  table.header(
    [Energia Reattiva $E_Q$],
    [$cos phi$ medio],
    [Regime Tariffario Ente Elettrico (`teoria-24` p. 8, BT $> 10$ kW)],
  ),
  hrule-mid,
  [$E_Q <= 0.5 E$], [$approx 0.90$], [Nessun addebito per energia reattiva (fascia ottimale)],
  [$0.5 E < E_Q <= 0.75 E$], [$approx 0.80$], [Addebito a tariffa $c_1$ sull'eccedenza $E_("add") = E_Q - 0.5 E$],
  [$0.75 E < E_Q <= E$], [$approx 0.70$], [Addebito a tariffa maggiorata $c_2 > c_1$ sull'eccedenza $E_("add") = E_Q - 0.5 E$],
  [$E_Q > E$], [$< 0.70$], [Rifasamento obbligatorio imposto dall'Ente distributore],
  hrule-bot,
)

= 4. Esempio Numerico d'Esame Verificato (`solve_circuit.py`)

Traccia: una linea monofase di resistenza complessiva $R_l = 0.25 Omega$ alimenta, alla tensione efficace costante ai morsetti del carico $V = 230 "V"$ e frequenza $f = 50 "Hz"$ ($omega = 2 pi f = 100 pi approx 314.159 "rad/s"$), tre carichi collegati in parallelo alla sezione A–B:
- Carico 1 (Motore RL): $P_1 = 6000 "W"$, $cos phi_1 = 0.60$ (induttivo);
- Carico 2 (Utenza RL): $P_2 = 4000 "W"$, $cos phi_2 = 0.80$ (induttivo);
- Carico 3 (Utenza RC): $P_3 = 2000 "W"$, $Q_3 = -2000 "var"$ (capacitivo).

Determinare: (a) $P_"tot", Q_"tot", S_"tot", cos phi_"prima"$, corrente $I_"prima"$ e perdite $P_(l,"prima")$; (b) $C_"parz", I_"parz", P_(l,"parz")$ per $cos phi_r = 0.95$; (c) $C_"tot"$ per $cos phi_r = 1.00$ e confronto energetico.

== Passo 1 — Bilancio di Boucherot Prima del Rifasamento

Calcoliamo le potenze reattive dei carichi RL usando $Q_k = P_k tan(arccos(cos phi_k))$ (segno $+$ perché induttivi):
1. Carico 1: $cos phi_1 = 0.60 ==> tan phi_1 = 4/3 ==> Q_1 = 6000 dot 4/3 = +8000.00 "var"$.
2. Carico 2: $cos phi_2 = 0.80 ==> tan phi_2 = 3/4 ==> Q_2 = 4000 dot 3/4 = +3000.00 "var"$.
3. Carico 3: $Q_3 = -2000.00 "var"$ (capacitivo, quindi sottrae potenza reattiva al bilancio totale).

Applicando il Teorema di Boucherot alla sezione A–B:
$ P_"tot" = P_1 + P_2 + P_3 = 6000 + 4000 + 2000 = 12000.00 "W" = 12.00 "kW" $
$ Q_"tot" = Q_1 + Q_2 + Q_3 = 8000 + 3000 - 2000 = +9000.00 "var" = 9.00 "kvar" quad ("induttivo") $
$ S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2) = sqrt(12000^2 + 9000^2) = 15000.00 "VA" = 15.00 "kVA" $
$ cos phi_"prima" = P_"tot" / S_"tot" = 12000 / 15000 = 0.8000 quad (phi_"prima" = 36.87 degree, quad tan phi_"prima" = 0.7500) $
$ I_"prima" = S_"tot" / V = 15000 / 230 = 65.22 "A" quad (65.2174 "A") $
$ P_(l,"prima") = R_l I_"prima"^2 = 0.25 dot (65.2174)^2 = 1063.33 "W" $

== Passo 2 — Rifasamento Parziale a $cos phi_r = 0.95$

Imponiamo $cos phi_r = 0.95 ==> phi_r = arccos(0.95) = 18.195 degree ==> tan phi_r = 0.328684$:
$ Q_"dopo" = P_"tot" tan phi_r = 12000 dot 0.328684 = 3944.21 "var" $
$ Q_(C,"parz") = Q_"tot" - Q_"dopo" = 9000.00 - 3944.21 = 5055.79 "var" $
$ C_"parz" = Q_(C,"parz") / (omega V^2) = 5055.79 / (314.1593 dot 230^2) = 3.0422 dot 10^(-4) "F" = 304.22 mu"F" $
$ S_"parz" = P_"tot" / (cos phi_r) = 12631.58 "VA", quad I_"parz" = S_"parz" / V = 54.92 "A" quad (-15.79\%) $
$ P_(l,"parz") = R_l I_"parz"^2 = 0.25 dot (54.9199)^2 = 754.05 "W" $
$ Delta P_(l,"parz") = 1063.33 - 754.05 = 309.28 "W" quad (-29.09\%) $

== Passo 3 — Rifasamento Totale a $cos phi_r = 1.00$ e Confronto Ingegneristico

Per $cos phi_r = 1.00$ ($tan phi_r = 0$, $Q_"dopo" = 0 "var"$):
$ Q_(C,"tot") = Q_"tot" = 9000.00 "var" quad ==> quad C_"tot" = 9000.00 / (314.1593 dot 230^2) = 5.4155 dot 10^(-4) "F" = 541.55 mu"F" $
$ S_"tot,rif" = P_"tot" = 12000.00 "VA", quad I_"tot" = 12000 / 230 = 52.17 "A" quad (-20.00\%) $
$ P_(l,"tot") = R_l I_"tot"^2 = 680.53 "W" quad (-36.00\%) $

#table(
  columns: (1.55fr, 0.85fr, 1.05fr, 1.05fr, 1.0fr, 1.15fr, 1.15fr),
  align: (left, center, right, right, right, right, right),
  hrule-top,
  table.header(
    [Configurazione],
    [$cos phi$],
    [$Q_C$ [var]],
    [$C$ [$mu$F]],
    [$I$ [A]],
    [$P_l$ [W]],
    [Risparmio $P_l$],
  ),
  hrule-mid,
  [Prima del rifasamento], [$0.800$], [$0.00$], [$0.00$], [$65.22$], [$1063.33$], [—],
  [*Parziale ($0.95$)*], [*$0.950$*], [*$5055.79$*], [*$304.22$*], [*$54.92$*], [*$754.05$*], [*$-29.09\%$*],
  [Totale ($1.00$)], [$1.000$], [$9000.00$], [$541.55$], [$52.17$], [$680.53$], [$-36.00\%$],
  hrule-bot,
)

Lettura fisica: passando da $0.95$ a $1.00$ la capacità aumenta del $+78\%$ ($304.22 -> 541.55 mu"F"$), ma le perdite calano solo di un ulteriore $6.9\%$. Il rifasamento a $0.95$ cattura oltre l'$80\%$ del risparmio massimo evitando penali ENEL. (Valori verificati con `solve_circuit.py rifasamento`, tolleranza $< 10^(-6)$.)

= 5. Riscontro sulle Prove d'Esame Reali (2021–2026) & Errata

Nelle prove scritte del Prof. Bruno Azzerboni, il rifasamento monofase costituisce quasi sempre la domanda conclusiva dell'Esercizio 2 (AC con mutui accoppiamenti o nucleo magnetico). Schema ricorrente: (1) calcolare $macron(Z)_("AB")$ o $(P, Q)$ e la tensione efficace $V_("AB")$; (2) applicare $C = Q / (omega V_("AB")^2)$ oppure $C = P(tan phi - tan phi_r)/(omega V_("AB")^2)$; (3) ricavare $i(t)$ o $i_C (t)$ post-rifasamento.

Appelli rappresentativi (mappa completa in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/RELAZIONI.md")[RELAZIONI.md]):
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2026-07-09.pdf#page=1")[soluzione-2026-07-09.pdf (Es. 2)]: rifasamento totale alla sezione A–B + calcolo di $i_C (t)$.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-07-02.pdf#page=1")[soluzione-2025-07-02.pdf (Es. 2)]: rifasamento parziale a $cos phi = 0.95$.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-11-27.pdf#page=1")[soluzione-2024-11-27.pdf (Es. 2)]: nucleo magnetico + rifasamento parziale ($cos phi = 0.92$) + corrente $i(t)$.
- #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2023-07-04.pdf#page=1")[soluzione-2023-07-04.pdf (Es. 2)]: rifasamento totale con impedenza di linea a monte.

Controllo errata (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[errata-compiti.pdf, p. 1]): negli appelli #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2022-07-06.pdf#page=1")[2022-07-06] ($dot(V)_("CD") = dot(I)_C macron(Z)_C$) e #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2022-11-22.pdf#page=1")[2022-11-22] ($dot(E) = sqrt(2)/2 + j sqrt(2)/2$) sono presenti refusi corretti dal docente.

#attenzione-box("Regola d'Oro del Rifasamento Monofase")[
  $ Q_C = P (tan phi - tan phi_r) ["var"] quad ==> quad C = Q_C / (omega V_("eff")^2) = (P (tan phi - tan phi_r)) / (omega V_("eff")^2) ["F"] $
  Usare sempre il valore efficace $V_("eff") = V_M / sqrt(2)$ ai morsetti del condensatore (mai $V_M$) e $Q_k > 0$ per RL, $Q_k < 0$ per RC.
]

== Quadro Sinottico Globale (Modulo 08 — Solo Monofase)

#table(
  columns: (1.35fr, 2.25fr, 0.75fr, 2.15fr),
  align: (left, left, center, left),
  hrule-top,
  table.header(
    [Grandezza / Teorema],
    [Relazione Analitica],
    [Unità SI],
    [Errore Tipico d'Esame],
  ),
  hrule-mid,
  [Potenza attiva $P$], [$V I cos phi = R I^2 = G V^2 = "Re"{dot(V) dot(I)^*}$], [$["W"]$], [Usare $V_M, I_M$ senza dividere per $2$],
  [Potenza reattiva $Q$], [$V I sin phi = X I^2 = -B V^2 = "Im"{dot(V) dot(I)^*}$], [$["var"]$], [Dimenticare il segno $-$ per carichi RC ($Q_C < 0$)],
  [Potenza apparente $S$], [$V I = sqrt(P^2 + Q^2) = |macron(A)|$], [$["VA"]$], [Sommare scalarmente $S_1 + S_2$ con $phi_1 eq.not phi_2$],
  [Max potenza attiva], [$macron(Z)_c = macron(Z)_i^*$, $P_max = E^2 / (4 R_i)$], [$["W"]$], [Confondere max potenza ($eta = 50\%$) con max $eta$],
  [Boucherot], [$P_"tot" = sum P_k$, $Q_"tot" = sum plus.minus Q_k$], [$["W", "var"]$], [Applicare il PSE alle potenze (quadratiche!)],
  [Rifasamento $C$], [$C = P (tan phi - tan phi_r) / (omega V^2)$], [$["F"]$], [Scambiare $f$ con $omega = 2 pi f$ o $V$ di monte],
  hrule-bot,
)

== Domande Trabocchetto Orale (Prof. Bruno Azzerboni)

1. "Posso applicare il PSE alle potenze oppure sommare $S_1 + S_2$?" — No: $P = R I^2$ è quadratica (si sommano i fasori prima); per Boucherot $S_"tot" = sum S_k$ vale solo a uguale angolo $phi$ (modulo e segno).
2. "Con una linea $macron(Z)_l$ a monte, inserendo $C$ la tensione $V_("CA")$ sale: cambia $cos phi_r$?" — No (`teoria-24` p. 7): sia $Q^*$ sia $Q_C^*$ crescono come $(V_("CA")^*)^2$, quindi $cos phi_r$ è invariante.
3. "Nel massimo trasferimento di potenza ($macron(Z)_c = macron(Z)_i^*$) si massimizza il rendimento?" — No (`teoria-22` p. 17): $eta = 50\%$; per $eta -> 100\%$ serve $R_c >> R_i$.
4. "Il suo piano di studi include i sistemi trifase?" — No: programma esclusivamente monofase (esclusi `Trifase_Cap-*`, Sistemi Elettrici e Antincendio).
