#import "_stile.typ": *

#show: formulario-doc.with(
  title: [Formulario Monofase],
  subtitle: [[1945] Elettrotecnica · Solo Monofase (No Trifase)],
  footer-left: "Prof. B. Azzerboni & A. Giordano · Scritto 0–27/30 (min 15/30) · Orale -4/+4",
)

== I. Convenzioni, Kirchhoff, Partitori & $Delta arrow.l.r Y$
- *Utilizzatore*: $i$ entra nel morsetto $+$; $p = v i > 0$ (assorbita).
- *Generatore*: $i$ esce dal morsetto $+$; $p = e i > 0$ (erogata).
- *Kirchhoff*: LKC $sum_k i_k = 0$ ai nodi; LKT $sum_k v_k = 0$ alle maglie.
- *Partitore di tensione*: $v_k = V dot Z_k / (sum_j Z_j)$.
- *Partitore di corrente*: $i_k = I dot Y_k / (sum_j Y_j)$, $i_1 = I dot Z_2 / (Z_1 + Z_2)$.

#table(
  columns: (auto, 1fr),
  table.header([Trasf.], [Relazioni $Delta arrow.l.r Y$]),
  [*$Delta arrow.r Y$*], [$Z_a = (Z_"ab" Z_"ca") / (Z_"ab" + Z_"bc" + Z_"ca")$ (adiacenti / somma)],
  [*$Y arrow.r Delta$*], [$Z_"ab" = (Z_a Z_b + Z_b Z_c + Z_c Z_a) / Z_c$ (prod. a 2 / opp.)],
  [*Equil.*], [$Z_Delta = 3 Z_Y$, #h(4pt) $Z_Y = Z_Delta / 3$],
)

== II. Teoremi DC/AC & Generatori Controllati
- *PSE (Sovrapposizione)*: solo reti *lineari*; spegni gli *indipendenti* ($E arrow.r$ c.c., $J arrow.r$ c.a.), *mai* i controllati. Non applicabile a $P, Q$.
- *Thévenin*: $macron(E)_"th" = macron(V)_("AB,c.a.")$ a vuoto; *Norton*: $macron(J)_N = macron(I)_"cc" = macron(E)_"th" / macron(Z)_"th"$.
- *Millman esteso* (rami $E_k$–$Z_k$ e rami di corrente $J_m$ fra A e B):
  $ macron(V)_"AB" = (sum_k macron(E)_k / macron(Z)_k + sum_m macron(J)_m) / (sum_k 1 / macron(Z)_k) $
  Un ramo con generatore ideale $J_m$ ha $Y = 0$: *ignora sempre* $R$ o $Z$ in serie a $J_m$! Segno $+$ se $E_k, J_m$ puntano verso A.
- *Reciprocità*: in reti passive reciproche, $I_2 / E_1 = I_1 / E_2$ ($M_(12) = M_(21)$).

#table(
  columns: (auto, 1fr, auto, 1fr),
  table.header([Sigla], [Legge], [Sigla], [Legge]),
  [VCVS], [$v = mu v_x$], [VCCS], [$i = g v_x$ (`[S]`)],
  [CCVS], [$v = r i_x$ (`[Ω]`)], [CCCS], [$i = beta i_x$],
)

#fbox("Trappola Z_th con Controllati", accent: navy)[
  Spegni *solo* gli indipendenti, lascia attivi i controllati, applica $V_p$ (o $I_p$) ad A–B e calcola $macron(Z)_"th" = macron(V)_p / macron(I)_p$.
]

#colbreak()

== III. C, L, Mutuo Accoppiamento & Trasformatore
#table(
  columns: (auto, 1.05fr, 0.95fr, 0.7fr),
  table.header([Bip.], [Eq. costitutiva], [Energia], [In DC]),
  [$C$], [$i_C = C (d v_C) / (d t)$], [$W_C = 1/2 C v_C^2$], [c.a. ($i=0$)],
  [$L$], [$v_L = L (d i_L) / (d t)$], [$W_L = 1/2 L i_L^2$], [c.c. ($v=0$)],
)

- *Circuito magnetico*: riluttanza $cal(R) = l / (mu_0 mu_r S)$, traferro $cal(R)_delta = delta / (mu_0 S)$ ($mu_0 = 4 pi dot 10^(-7)" H/m"$); Hopkinson $N I = cal(R)_"tot" Phi$; $L = N^2 / cal(R)_"tot"$; $M = k sqrt(L_1 L_2)$ ($0 <= k <= 1$).
- *Mutuo accoppiamento (regola dei pallini)*:
  $ macron(V)_1 = j omega L_1 macron(I)_1 plus.minus j omega M macron(I)_2, #h(6pt) macron(V)_2 = plus.minus j omega M macron(I)_1 + j omega L_2 macron(I)_2 $
  Segno $+$ se entrambe le correnti entrano (o escono) dai pallini; $-$ se una entra e l'altra esce.
- *Equivalente a T* (morsetto inferiore comune): concordi $L_a = L_1 - M$, $L_b = L_2 - M$, $L_c = +M$; discordi $L_a = L_1 + M$, $L_b = L_2 + M$, $L_c = -M$.
- *Trasformatore ideale* ($n = N_1 / N_2$, $I_1$ entrante e $I_2$ uscente dai pallini): $macron(V)_1 = n macron(V)_2$, $macron(I)_1 = macron(I)_2 / n$, $macron(Z)'_L = n^2 macron(Z)_L$.

== IV. Regime Sinusoidale, Fasori & Risonanza
- *Fasore*: $v(t) = sqrt(2) V sin(omega t + phi) arrow.l.r macron(V) = V e^(j phi)$ ($V = V_M / sqrt(2)$), $omega = 2 pi f$; $cos(omega t + alpha) = sin(omega t + alpha + pi/2)$.
- *Impedenze*: $macron(Z)_R = R$, $macron(Z)_L = j omega L$ ($+90 degree$), $macron(Z)_C = 1 / (j omega C) = -j / (omega C)$ ($-90 degree$); $macron(Y) = 1 / macron(Z) = G + j B$.

#table(
  columns: (auto, 1fr, 1fr),
  table.header([Grandezza], [Risonanza Serie], [Risonanza Parallelo]),
  [$omega_0, f_0$], [$1 / sqrt(L C)$, $1 / (2 pi sqrt(L C))$], [$1 / sqrt(L C)$, $1 / (2 pi sqrt(L C))$],
  [Condizione], [$X_L = X_C arrow.r macron(Z)(omega_0) = R$], [$B_C = B_L arrow.r macron(Y)(omega_0) = G$],
  [Fattore $Q_0$], [$(omega_0 L) / R = 1 / (omega_0 R C)$], [$omega_0 R C = R / (omega_0 L)$],
  [Banda $-3" dB"$], [$B = f_2 - f_1 = f_0 / Q_0$], [$B = f_2 - f_1 = f_0 / Q_0$],
  [Effetto], [$V_L = V_C = Q_0 V$], [$I_L = I_C = Q_0 I$],
)

#colbreak()

== V. Potenza AC Monofase, Boucherot & Rifasamento
- *Potenza complessa* (valori efficaci, utilizzatore, $phi = phi_V - phi_I$):
  $ macron(A) = macron(V) dot macron(I)^* = P + j Q = S e^(j phi) $

#table(
  columns: (auto, 1.35fr, auto),
  table.header([Potenza], [Formule], [SI]),
  [*Attiva $P$*], [$V I cos phi = R I^2 = G V^2$], [`W`],
  [*Reattiva $Q$*], [$V I sin phi = X I^2 = -B V^2$ ($Q_L > 0, Q_C < 0$)], [`var`],
  [*Apparente $S$*], [$V I = sqrt(P^2 + Q^2)$ #h(4pt) ($cos phi = P / S$)], [`VA`],
)

- *Boucherot*: $P_"tot" = sum_k P_k$, $Q_"tot" = sum_k Q_k$ (algebrica!), $S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2)$. $S_"tot" = sum S_k$ *solo* a uguale angolo $phi$ (stesso modulo e stesso segno).
- *Max potenza attiva*: $macron(Z)_L = macron(Z)_"th"^*$ ($P_max = E_"th"^2 / (4 R_"th")$, $eta = 50\%$).

#fbox("Rifasamento Monofase Parallelo (V efficace ai morsetti)", accent: navy)[
  $ Q_C = P (tan phi_1 - tan phi_2), #h(6pt) C = Q_C / (omega V^2) = (P (tan phi_1 - tan phi_2)) / (omega V^2) $
  *Totale* ($cos phi_2 = 1 arrow.r tan phi_2 = 0$): $Q_C = Q_"carico"$, $I_2 = I_1 (cos phi_1 \/ cos phi_2)$.
]

== VI. Transitori del 1° Ordine (RC / RL)
- *Continuità* (senza impulsi): $v_C (0^+) = v_C (0^-)$, $i_L (0^+) = i_L (0^-)$.
- *Risposta generale* (sorgenti costanti per $t >= 0$):
  $ x(t) = x(infinity) + [x(0^+) - x(infinity)] e^(-t / tau) $
  con *$tau_"RC" = R_"th" C$* e *$tau_"RL" = L / R_"th"$* ($R_"th"$ su rete per $t > 0$ a indipendenti spenti).
- *4 Passi*: (1) $t = 0^-$ DC ($C$ aperto, $L$ corto) $arrow.r$ $v_C (0^-), i_L (0^-)$; (2) continuità $x(0^+)$; (3) $t arrow.r infinity$ DC $arrow.r$ $x(infinity)$; (4) $R_"th"$ per $t > 0$ $arrow.r$ $tau$ e grandezze derivate ($i_C = C (d v_C)/(d t)$, $v_L = L (d i_L)/(d t)$).

#colbreak()

== VII. Transitori 2° Ordine (RLC) & Laplace
*Eq. caratteristica*: $s^2 + 2 alpha s + omega_0^2 = 0 arrow.r s_(1,2) = -alpha plus.minus sqrt(alpha^2 - omega_0^2)$, con $omega_0 = 1 / sqrt(L C)$, $alpha_"serie" = R / (2 L)$, $alpha_"par" = 1 / (2 R C)$.

#table(
  columns: (auto, auto, 1fr),
  table.header([Regime], [Condiz.], [Risposta naturale $x_n (t)$]),
  [Sovrasm.], [$alpha > omega_0$], [$A_1 e^(s_1 t) + A_2 e^(s_2 t)$ ($s_1, s_2 in RR^-$)],
  [Critico], [$alpha = omega_0$], [$(A_1 + A_2 t) e^(-alpha t)$],
  [Sottosm.], [$alpha < omega_0$], [$e^(-alpha t) (A_1 cos omega_d t + A_2 sin omega_d t)$, $omega_d = sqrt(omega_0^2 - alpha^2)$],
)

#table(
  columns: (0.9fr, 0.9fr, 1.05fr, 0.95fr),
  table.header([$f(t)$ ($t >= 0$)], [$F(s)$], [$f(t)$ ($t >= 0$)], [$F(s)$]),
  [$delta(t)$], [$1$], [$e^(-a t) u(t)$], [$1 / (s + a)$],
  [$u(t)$], [$1 / s$], [$t e^(-a t) u(t)$], [$1 / (s + a)^2$],
  [$t u(t)$], [$1 / s^2$], [$sin(omega t) u(t)$], [$omega / (s^2 + omega^2)$],
  [$f'(t)$], [$s F(s) - f(0^-)$], [$cos(omega t) u(t)$], [$s / (s^2 + omega^2)$],
)

*Modelli Laplace con c.i.*: $C arrow.r 1 / (s C)$ in serie a $(v_C (0^-)) / s$; $L arrow.r s L$ in serie a $-L i_L (0^-)$.

== VIII. Trappole d'Esame & Promemoria Monofase
#fbox("[!] SOLO MONOFASE — NO TRIFASE (A.A. 2026/2027)", accent: warn-accent)[
  All'esame il Prof. Azzerboni chiede se il trifase rientra nel piano di studi: *esclusi* `Trifase_Cap-*`, Sistemi Elettrici e Antincendio.
]
- *`sin` vs `cos` e valori efficaci*: porta le sorgenti sulla stessa funzione; usa $V = V_M / sqrt(2)$ per $P, Q, S$ e rifasamento.
- *Risonanza orale*: *"Quando risuona?"* $arrow.r$ *"Da quali punti?"*; $f_0 = 1/(2 pi sqrt(L C))$ vale solo per RLC serie/parallelo puro; $I_0$ è *già* efficace; in $f_1, f_2$ sfasamento $plus.minus pi/4$ ($plus.minus 45 degree$).
- *Millman & Controllati*: ignora $Z$ in serie a $J_m$; mai spegnere controllati per $Z_"th"$.
- *Transitori & Errata*: $tau_"RL" = L / R_"th"$ (non $R slash L$); verifica `errata-compiti.pdf` prima di confrontare soluzioni storiche.
