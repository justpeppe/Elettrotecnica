// Micro-dispensa 02b — [1945] Elettrotecnica (Prof. Bruno Azzerboni, UniME)
// Stile classico 12pt: 12pt, margini 2.5cm, analogia umana, passaggi granulari, zero grassetti nel testo

#import "_stile.typ": *

#show: dispensa-doc.with(
  title: "Teoremi delle Reti DC e Generatori Controllati",
  short-title: "Elettrotecnica",
  subtitle: "Prof. Bruno Azzerboni · Appunti di Studio (Solo Monofase)",
)

#analogia-box("Analogia: La Scatola Nera della Presa Elettrica")[
  Pensa alla presa elettrica sul muro di casa tua. Dietro la presa ci sono chilometri di cavi, trasformatori, cabine e altre utenze, ma quando colleghi un caricabatterie non ti interessa conoscere tutta quella rete complessa: ti basta sapere due soli numeri ai due fori della presa, cioè la tensione a vuoto e quanta tensione "cala" quando assorbi corrente (la resistenza interna equivalente). I teoremi di Thévenin e Norton fanno esattamente questo: sostituiscono un'intera rete lineare complicata con un singolo generatore reale equivalente.
]

= 1. Linearità e Principio di Sovrapposizione degli Effetti (PSE)

Una rete è lineare se tutti i suoi componenti hanno una relazione lineare tra tensione e corrente (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=2")[teoria-05 pp. 2–5]).

1. Principio di Sovrapposizione degli Effetti (PSE): la risposta (una tensione o una corrente) in un qualsiasi ramo della rete è uguale alla somma algebrica delle risposte prodotte da ciascun generatore indipendente preso da solo, dopo aver spento tutti gli altri generatori indipendenti.
2. Come si spengono i generatori indipendenti:
   - Un generatore ideale di tensione spento ($E = 0$) diventa un cortocircuito (filo continuo).
   - Un generatore ideale di corrente spento ($J = 0$) diventa un circuito aperto (ramo interrotto).
3. Attenzione alla potenza: il PSE non si applica mai direttamente alle potenze, perché la potenza è una funzione quadratica della corrente o della tensione ($p = R i^2$). Bisogna prima sommare algebricamente le correnti (o le tensioni) e solo alla fine calcolare la potenza.

= 2. Teorema di Thévenin e Teorema di Norton

#grid(
  columns: (1.05fr, 0.95fr),
  gutter: 14pt,
  [
    1. Teorema di Thévenin (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=2")[teoria-06 pp. 2–4]): ogni rete lineare vista da una coppia di morsetti A–B equivale a un singolo generatore reale di tensione formato da una forza elettromotrice $E_0$ in serie a una resistenza equivalente $R_"th"$.
    2. Calcolo di $E_0$: si scollega il carico dai morsetti A–B e si calcola la tensione a vuoto tra A e B:
       $ E_0 = V_"AB,0" $
    3. Calcolo di $R_"th"$ (quando ci sono solo generatori indipendenti): si spengono tutti i generatori indipendenti e si calcola la resistenza equivalente vista dai morsetti A–B.
  ],
  figure(
    image("../figures/02_dc_teoremi/fig01_thevenin_equivalente.png", width: 100%),
    caption: [Equivalenza ai morsetti A–B (`teoria-06` p. 2).],
  ),
)

4. Teorema di Norton (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=5")[teoria-06 pp. 5–7]): in modo del tutto duale, la stessa rete vista da A–B equivale a un generatore ideale di corrente $J_N$ in parallelo alla medesima resistenza $R_N = R_"th"$.
5. Calcolo di $J_N$: si chiudono in cortocircuito i morsetti A–B e si calcola la corrente di cortocircuito $I_"cc"$ che scorre da A verso B:
   $ J_N = I_"cc", quad quad E_0 = R_"th" J_N $

= 3. Teorema di Millman Esteso e Rami che Non Influenzano

Quando la rete è composta da soli due nodi principali A e B collegati da più rami in parallelo tra loro, il Teorema di Millman fornisce la tensione $V_"AB"$ in un solo passaggio (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=16")[teoria-02 p. 16], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=8")[teoria-07 p. 8]).

1. Formula di Millman estesa: al numeratore sommiamo i contributi di corrente dei rami con generatori reali di tensione ($E_k / R_k$) e dei rami con generatori ideali di corrente ($J_m$); al denominatore sommiamo le conduttanze dei rami trasformabili e dei rami puramente resistivi ($E_k = 0$):
   $ V_"AB" = (sum_k E_k / R_k + sum_m J_m) / (sum_k 1 / R_k) $
   I termini $E_k$ e $J_m$ hanno segno $+$ se puntano verso il nodo A, e segno $-$ se puntano verso il nodo B.

#grid(
  columns: (1.05fr, 0.95fr),
  gutter: 12pt,
  [
    2. Rami che non entrano nella formula (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=16")[teoria-02 p. 16]):
       - Qualunque resistore in serie a un generatore ideale di corrente $J_m$ non entra né al numeratore né al denominatore di Millman, perché la corrente del ramo è già fissata rigidamente dal generatore $J_m$.
       - Qualunque resistore in parallelo a un generatore ideale di tensione (o collegato tra due rami con generatori ideali di tensione verso il nodo comune) non altera la tensione ai nodi A–B e si ignora nella formula.
  ],
  figure(
    image("../figures/02_dc_teoremi/fig03_millman_componenti_invarianti.png", width: 92%),
    caption: [Componenti con X che non entrano in Millman (`teoria-02` p. 16).],
  ),
)

= 4. Generatori Controllati e Calcolo di $R_"th"$

Un generatore controllato (o dipendente) fornisce una tensione o una corrente proporzionale a una tensione $v_x$ o a una corrente $i_x$ presente in un altro ramo del circuito (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=2")[teoria-07 pp. 2–21]).

#figure(
  image("../figures/02_dc_teoremi/fig02_generatori_controllati.png", width: 85%),
  caption: [Le quattro tipologie ufficiali: GTDT, GTDC, GCDT e GCDC (`teoria-07` p. 2).],
)

1. Regola fondamentale sui generatori controllati: a differenza dei generatori indipendenti, i generatori controllati non si spengono mai quando si cerca $R_"th"$ o quando si applica il PSE, perché dipendono dalle variabili della rete stessa.
2. Come si calcola $R_"th"$ in presenza di generatori controllati:
   - Si spengono solo i generatori indipendenti (tensione in cortocircuito, corrente a circuito aperto).
   - Si collegano ai morsetti A–B un generatore di prova ideale di tensione $V_p$ (oppure di corrente $I_p$).
   - Si risolve la rete passivata per trovare la corrente $I_p$ erogata (oppure la tensione $V_p$) e si calcola il rapporto:
     $ R_"th" = V_p / I_p $
   - Verifica alternativa equivalente: $R_"th" = V_"AB,0" / I_"cc"$ (se $V_"AB,0"$ e $I_"cc"$ non sono entrambi nulli).

= 5. Due Esercizi Svolti Passo-Passo

== Esempio A — Rete a due nodi con trappola di Millman

Tra i nodi A e B (con B preso a potenziale zero, $V_B = 0$) sono collegati in parallelo quattro rami:
- Ramo 1: generatore di tensione $E_1 = 24\ "V"$ (polo $+$ verso A) in serie a $R_1 = 6\ Omega$.
- Ramo 2: generatore ideale di corrente $J_2 = 3\ "A"$ (diretto verso A) con un resistore $R_s = 10\ Omega$ in serie sullo stesso ramo.
- Ramo 3: solo un resistore $R_3 = 6\ Omega$.
- Ramo 4: solo un resistore $R_4 = 6\ Omega$ ($E_4 = 0$).

1. Eliminiamo subito $R_s = 10\ Omega$ dal calcolo di Millman perché è in serie al generatore ideale di corrente $J_2$.
2. Applichiamo la formula di Millman estesa:
   $ V_"AB" = (24 / 6 + 3) / (1 / 6 + 1 / 6 + 1 / 6) = (4 + 3) / (3 / 6) = 7 / 0.5 = 14\ "V" $
3. Calcoliamo la resistenza equivalente vista dai nodi A–B (spenti i generatori indipendenti; il ramo con $J_2$ diventa aperto):
   $ R_"eq" = 1 / (1 / 6 + 1 / 6 + 1 / 6) = 2\ Omega $
4. Calcoliamo la tensione $V_x$ a monte di $R_s = 10\ Omega$ sul ramo 2: la corrente $J_2 = 3\ "A"$ attraversa $R_s$ entrando nel nodo A, quindi il morsetto superiore di $J_2$ si trova a potenziale più alto di $V_"AB"$:
   $ V_x = V_"AB" + R_s dot J_2 = 14 + 10 dot 3 = 44\ "V" $

== Esempio B — Equivalente di Thévenin con Generatore Controllato (VCCS)

Consideriamo tra i morsetti A e B (con B a potenziale zero, $V_B = 0$) una rete formata da:
- Ramo 1: generatore indipendente $E_1 = 12\ "V"$ (polo $+$ collegato al nodo 1) in serie a $R_1 = 4\ Omega$ fino al nodo A, con tensione pilota $v_x = V_1 - V_A$ presa ai capi di $R_1$.
- Ramo 2: generatore di corrente controllato in tensione diretto verso A di valore $J_c = 0.25\, v_x$.
- Ramo 3: resistore $R_2 = 6\ Omega$ tra A e B.

1. Tensione a vuoto $E_0 = V_"AB,0"$ (morsetti A–B aperti): scriviamo la LKC al nodo A ricordando che $v_x = E_1 - V_A$:
   $ (E_1 - V_A) / R_1 + 0.25 (E_1 - V_A) = V_A / R_2 $
2. Sostituiamo i valori numerici ($E_1 = 12\ "V"$, $R_1 = 4\ Omega$, $R_2 = 6\ Omega$):
   $ (12 - V_A) / 4 + 0.25 (12 - V_A) = V_A / 6 $
   $ 0.5 (12 - V_A) = V_A / 6 arrow.r 36 - 3 V_A = V_A arrow.r 4 V_A = 36 $
   $ E_0 = V_"AB,0" = 9\ "V" $
3. Calcolo di $R_"th"$ con il generatore di prova: spegniamo $E_1$ (cortocircuito verso B, quindi $V_1 = 0$), lasciamo attivo $J_c = 0.25\, v_x$ e applichiamo ai morsetti A–B una tensione di prova $V_p = V_A$. Ora risulta $v_x = 0 - V_p = -V_p$, e la LKC al nodo A dà la corrente erogata dal generatore di prova:
   $ I_p + 0.25 (-V_p) = V_p / R_1 + V_p / R_2 $
   $ I_p = V_p (1 / 4 + 1 / 6 + 1 / 4) = (2 / 3) V_p arrow.r R_"th" = V_p / I_p = 1.5\ Omega $
4. Verifica rapida tramite corrente di cortocircuito ($V_A = 0$): con A collegato a B risulta $v_x = 12\ "V"$, quindi $I_"cc" = 12 / 4 + 0.25 dot 12 = 6\ "A"$, e infatti $E_0 / I_"cc" = 9 / 6 = 1.5\ Omega$.
5. Se colleghiamo infine un carico $R_L = 4.5\ Omega$ tra A e B, per il partitore di tensione sull'equivalente di Thévenin otteniamo:
   $ V_A = E_0 dot R_L / (R_"th" + R_L) = 9 dot 4.5 / (1.5 + 4.5) = 6.75\ "V" $
