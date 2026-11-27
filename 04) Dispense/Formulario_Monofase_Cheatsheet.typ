#set page(
  paper: "a4",
  flipped: false,
  margin: (x: 9.5mm, y: 9mm),
)
#set text(font: ("Helvetica Neue", "Arial"), size: 8.5pt, fill: rgb("#1e293b"))
#set par(leading: 0.52em, spacing: 0.5em)

#let bw-dark = rgb("#111827")
#let bw-border = rgb("#374151")
#let bw-muted = rgb("#4b5563")
#let bw-thead = rgb("#e5e7eb")
#let bw-callout = rgb("#f3f4f6")
#let bw-warn = rgb("#fef3c7")
#let bw-warn-border = rgb("#92400e")

#let section-box(title, color: bw-dark, body) = {
  block(
    width: 100%,
    stroke: 0.7pt + bw-border,
    radius: 3.5pt,
    clip: true,
    below: 6.5pt,
    [
      #block(
        width: 100%,
        fill: color,
        inset: (x: 7pt, y: 4pt),
        text(fill: white, weight: "bold", size: 9.1pt, title)
      )
      #block(
        width: 100%,
        fill: white,
        inset: (x: 7pt, y: 5pt),
        body
      )
    ]
  )
}

// Header compatto Pagina 1
#block(
  width: 100%,
  fill: bw-dark,
  radius: 3.5pt,
  inset: (x: 9pt, y: 5.5pt),
  below: 6.5pt,
)[
  #grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    text(fill: white, weight: "bold", size: 10.5pt)[Formulario Rapido — \[1945\] Elettrotecnica (Prof. B. Azzerboni)],
    text(fill: rgb("#e5e7eb"), weight: "bold", size: 8.2pt)[SOLO MONOFASE · NO TRIFASE],
  )
]

#columns(2, gutter: 9pt)[
  // ================= PAGINA 1 - COLONNA 1 =================
  #section-box("1. Convenzioni, Kirchhoff, Partitori & Stella–Triangolo")[
    - *Utilizzatore:* $i$ entra nel morsetto $+$; $p = v i > 0$ (assorbita).
    - *Generatore:* $i$ esce dal morsetto $+$; $p = e i > 0$ (erogata).
    - *LKC (nodi):* $sum_k i_k = 0$ #h(8pt) *LKT (maglie):* $sum_k v_k = 0$
    #v(2pt)
    #grid(
      columns: (1fr, 1.12fr),
      gutter: 4.5pt,
      box(fill: bw-callout, stroke: 0.5pt + rgb("#cbd5e1"), radius: 2.5pt, inset: 4pt, width: 100%)[
        *Partitore Tensione:* \
        $v_k = V dot Z_k / (sum_j Z_j)$
      ],
      box(fill: bw-callout, stroke: 0.5pt + rgb("#cbd5e1"), radius: 2.5pt, inset: 4pt, width: 100%)[
        *Partitore Corrente:* \
        $i_k = I dot Y_k / (sum_j Y_j)$, #h(2pt) $i_1 = I dot Z_2 / (Z_1 + Z_2)$
      ],
    )
    #v(3pt)
    *Trasformazioni Triangolo $arrow.l.r$ Stella ($Delta arrow.l.r Y$):*
    #table(
      columns: (auto, 1fr),
      inset: (x: 4pt, y: 4pt),
      stroke: 0.45pt + rgb("#94a3b8"),
      fill: (_, row) => if row == 0 { bw-thead } else { white },
      [*$Delta arrow.r Y$*], [$Z_a = (Z_"ab" Z_"ca") / (Z_"ab" + Z_"bc" + Z_"ca")$ (prod. adiacenti / somma)],
      [*$Y arrow.r Delta$*], [$Z_"ab" = (Z_a Z_b + Z_b Z_c + Z_c Z_a) / Z_c$ (somma prod. a 2 / opp.)],
      [*Equilibr.*], [$Z_a = Z_b = Z_c = Z_Y arrow.r Z_Delta = 3 Z_Y$, #h(4pt) $Z_Y = Z_Delta / 3$],
    )
  ]

  #section-box("2. Teoremi DC/AC & Generatori Controllati")[
    - *Sovrapposizione (PSE):* solo reti *lineari*; spegni gli *indipendenti* ($E arrow.r$ c.c., $J arrow.r$ c.a.), *mai* i controllati. Non applicabile a $P, Q$!
    - *Thévenin:* $overline(E)_"th" = overline(V)_("AB,c.a.")$ (tensione a vuoto), $overline(Z)_"th"$ vista da A–B.
    - *Norton:* $overline(J)_N = overline(I)_"cc" = overline(E)_"th" / overline(Z)_"th"$, #h(4pt) $overline(Z)_N = overline(Z)_"th"$ ($overline(E)_"th" = overline(Z)_"th" overline(J)_N$).
    - *Millman esteso* (nodi A–B con rami $E_k$-$Z_k$ e rami di corrente $J_m$):
      $ overline(V)_"AB" = (sum_k overline(E)_k / overline(Z)_k + sum_m overline(J)_m) / (sum_k 1 / overline(Z)_k) $
      #text(size: 7.7pt, fill: bw-muted)[*Nota:* un ramo con generatore ideale di corrente $J_m$ ha $Y = 0$ (ignora eventuali $R$ o $Z$ in serie a $J_m$!). Segno $+$ se $E_k, J_m$ puntano verso A.]
    - *Reciprocità:* in reti lineari passive reciproche, $I_2 / E_1 = I_1 / E_2$ ($M_(12) = M_(21) = M$).
    #v(3pt)
    *Generatori Controllati (4 tipi):*
    #table(
      columns: (auto, 1fr, auto, 1fr),
      inset: (x: 3.5pt, y: 3.2pt),
      stroke: 0.45pt + rgb("#94a3b8"),
      fill: (_, row) => if row == 0 { bw-thead } else { white },
      [*Sigla*], [*Legge*], [*Sigla*], [*Legge*],
      [VCVS], [$v = mu v_x$ ($mu$ adim.)], [VCCS], [$i = g v_x$ ($g$ $["S"]$)],
      [CCVS], [$v = r i_x$ ($r$ $[Omega]$)], [CCCS], [$i = beta i_x$ ($beta$ adim.)],
    )
    #v(2.5pt)
    #box(fill: bw-callout, stroke: 0.6pt + bw-border, radius: 2.5pt, inset: 4.5pt, width: 100%)[
      *Trappola $Z_"th"$ con controllati:* spegni *solo* gli indipendenti, lascia attivi i controllati, applica un generatore di prova $V_p$ (o $I_p$) ai morsetti A–B e calcola $overline(Z)_"th" = overline(V)_p / overline(I)_p$.
    ]
  ]

  #colbreak()

  // ================= PAGINA 1 - COLONNA 2 =================
  #section-box("3. C, L, Mutuo Accoppiamento & Trasformatore Ideale")[
    #table(
      columns: (auto, 1.05fr, 0.95fr, 0.72fr),
      inset: (x: 3.5pt, y: 3.8pt),
      stroke: 0.45pt + rgb("#94a3b8"),
      fill: (_, row) => if row == 0 { bw-thead } else { white },
      [*Bip.*], [*Eq. costitutiva*], [*Energia*], [*In DC*],
      [$C$], [$i_C = C (d v_C) / (d t)$], [$W_C = 1/2 C v_C^2$], [c.a. ($i=0$)],
      [$L$], [$v_L = L (d i_L) / (d t)$], [$W_L = 1/2 L i_L^2$], [c.c. ($v=0$)],
    )
    #v(2.5pt)
    - *Circuito magnetico:* riluttanza $cal(R) = l / (mu_0 mu_r S)$, traferro $cal(R)_delta = delta / (mu_0 S)$ ($mu_0 = 4 pi dot 10^(-7)" H/m"$); Hopkinson $N I = cal(R)_"tot" Phi$; $L = N^2 / cal(R)_"tot"$; $M = k sqrt(L_1 L_2)$ ($0 <= k <= 1$).
    - *Mutuo accoppiamento (regola dei pallini):*
      $ overline(V)_1 = j omega L_1 overline(I)_1 plus.minus j omega M overline(I)_2, #h(5pt) overline(V)_2 = plus.minus j omega M overline(I)_1 + j omega L_2 overline(I)_2 $
      Segno $+$ se entrambe le correnti entrano (o escono) dai pallini; $-$ se una entra e l'altra esce.
    - *Circuito equivalente a T* (con morsetto inferiore comune):
      - Pallini concordi: $L_a = L_1 - M$, #h(3pt) $L_b = L_2 - M$, #h(3pt) $L_c = +M$.
      - Pallini discordi: $L_a = L_1 + M$, #h(3pt) $L_b = L_2 + M$, #h(3pt) $L_c = -M$.
    - *Trasformatore ideale* (rapporto spire $n = N_1 / N_2$):
      $ overline(V)_1 = n overline(V)_2, #h(4pt) overline(I)_1 = overline(I)_2 / n #text(size: 7.4pt)[(con $I_1$ entr. e $I_2$ usc. dai pallini)], #h(4pt) overline(Z)'_L = n^2 overline(Z)_L $
  ]

  #section-box("4. Regime Sinusoidale, Fasori & Risonanza")[
    - *Sinusoide e Fasore:* $v(t) = V_M sin(omega t + phi) = sqrt(2) V sin(omega t + phi) arrow.l.r overline(V) = V e^(j phi)$ con $V = V_M / sqrt(2)$ (valore efficace), $omega = 2 pi f = 2 pi / T$.
    - *Conversione fase:* $cos(omega t + alpha) = sin(omega t + alpha + pi/2)$.
    - *Impedenze & Ammettenze* ($overline(Z) = R + j X = Z e^(j phi)$, $overline(Y) = 1 / overline(Z) = G + j B$):
      #table(
        columns: (auto, 0.7fr, 1.05fr, 1.45fr),
        inset: (x: 3.5pt, y: 3.5pt),
        stroke: 0.45pt + rgb("#94a3b8"),
        fill: (_, row) => if row == 0 { bw-thead } else { white },
        [*Elem.*], [*$R$*], [*$L$*], [*$C$*],
        [*$overline(Z)$*], [$R$], [$j omega L$ ($+90 degree$)], [$1 / (j omega C) = -j / (omega C)$ ($-90 degree$)],
      )
    #v(2.5pt)
    *Risonanza Serie vs Parallelo (RLC):*
    #table(
      columns: (auto, 1fr, 1fr),
      inset: (x: 3.5pt, y: 3.6pt),
      stroke: 0.45pt + rgb("#94a3b8"),
      fill: (_, row) => if row == 0 { bw-thead } else { white },
      [*Grandezza*], [*Risonanza Serie*], [*Risonanza Parallelo*],
      [Pulsaz. $omega_0, f_0$], [$omega_0 = 1 / sqrt(L C)$, $f_0 = 1 / (2 pi sqrt(L C))$], [$omega_0 = 1 / sqrt(L C)$, $f_0 = 1 / (2 pi sqrt(L C))$],
      [Condizione], [$X_L = X_C arrow.r overline(Z)(omega_0) = R$ (min)], [$B_C = B_L arrow.r overline(Y)(omega_0) = G$ ($Z$ max)],
      [Fattore $Q_0$], [$Q_0 = (omega_0 L) / R = 1 / (omega_0 R C)$], [$Q_0 = omega_0 R C = R / (omega_0 L)$],
      [Banda $-3" dB"$], [$B = f_2 - f_1 = f_0 / Q_0$], [$B = f_2 - f_1 = f_0 / Q_0$],
      [Effetto rison.], [$V_L = V_C = Q_0 V$ (sovratens.)], [$I_L = I_C = Q_0 I$ (sovracorr.)],
    )
  ]
]

#pagebreak()

#columns(2, gutter: 9pt)[
  // ================= PAGINA 2 - COLONNA 1 =================
  #section-box("5. Potenza AC Monofase, Boucherot & Rifasamento")[
    - *Potenza complessa* (valori efficaci, conv. utilizzatore, $phi = phi_V - phi_I$):
      $ overline(A) = overline(V) dot overline(I)^* = P + j Q = S e^(j phi) $
    #table(
      columns: (auto, 1.35fr, auto),
      inset: (x: 3.5pt, y: 3.4pt),
      stroke: 0.45pt + rgb("#94a3b8"),
      fill: (_, row) => if row == 0 { bw-thead } else { white },
      [*Tipo*], [*Formule*], [*Unità*],
      [*Attiva $P$*], [$V I cos phi = R I^2 = G V^2$], [$["W"]$],
      [*Reattiva $Q$*], [$V I sin phi = X I^2 = -B V^2$ ($Q_L > 0, Q_C < 0$)], [$["var"]$],
      [*Apparente $S$*], [$V I = sqrt(P^2 + Q^2)$ #h(4pt) ($cos phi = P / S$)], [$["VA"]$],
    )
    #v(2.5pt)
    - *Teorema di Boucherot:*
      $ P_"tot" = sum_k P_k, #h(5pt) Q_"tot" = sum_k Q_k #text(size: 7.6pt)[(algebrica!)], #h(5pt) S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2) $
      #text(size: 7.7pt, fill: bw-muted)[$S_"tot" = sum S_k$ *solo* se tutti i carichi hanno lo stesso *angolo* $phi$ (non basta stesso $cos phi$: $+phi$ RL $eq.not -phi$ RC!).]
    - *Massimo trasferimento di potenza:* $overline(Z)_L = overline(Z)_"th"^*$ ($R_L = R_"th"$, $X_L = -X_"th"$), con $P_max = E_"th"^2 / (4 R_"th")$.
    #v(3pt)
    #box(fill: bw-callout, stroke: 0.6pt + bw-border, radius: 2.5pt, inset: 4.5pt, width: 100%)[
      *Rifasamento Monofase* ($C$ in parallelo al carico a tensione efficace $V$):
      $ Q_C = P (tan phi_1 - tan phi_2), #h(6pt) C = Q_C / (omega V^2) = (P (tan phi_1 - tan phi_2)) / (omega V^2) $
      *Rifasamento totale* ($cos phi_2 = 1 arrow.r tan phi_2 = 0$): $Q_C = Q_"carico"$, $C = Q_"carico" / (omega V^2)$.
    ]
  ]

  #section-box("6. Transitori del 1° Ordine (RC / RL)")[
    - *Continuità delle variabili di stato* (in assenza di impulsi):
      $ v_C (0^+) = v_C (0^-), #h(10pt) i_L (0^+) = i_L (0^-) $
    - *Formula risolutiva generale* (sorgenti costanti per $t >= 0$):
      $ x(t) = x(infinity) + [x(0^+) - x(infinity)] e^(-t / tau) $
    - *Costante di tempo $tau$* (calcolata sulla rete per $t > 0$ con indipendenti spenti):
      #v(1.5pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 4.5pt,
        box(fill: bw-callout, stroke: 0.5pt + rgb("#cbd5e1"), radius: 2.5pt, inset: 4pt, width: 100%)[
          *Circuito RC:* $tau = R_"th" C$ $["s"]$
        ],
        box(fill: bw-callout, stroke: 0.5pt + rgb("#cbd5e1"), radius: 2.5pt, inset: 4pt, width: 100%)[
          *Circuito RL:* $tau = L / R_"th"$ $["s"]$
        ],
      )
    #v(3pt)
    *Procedura canonica in 4 passi:*
    + *$t = 0^-$* (regime DC pre-commutazione: $C arrow.r$ c.a., $L arrow.r$ c.c.): calcola $v_C (0^-)$ o $i_L (0^-)$.
    + *$t = 0^+$*: imponi continuità $x(0^+) = x(0^-)$.
    + *$t arrow.r infinity$* (regime DC post-commutazione): calcola $x(infinity)$.
    + *$R_"th"$ per $t > 0$* vista dai morsetti di $C$ o $L$: ricava $tau$, scrivi $x(t)$ e poi ogni altra grandezza via LKC/LKT (es. $i_C = C (d v_C) / (d t)$, $v_L = L (d i_L) / (d t)$).
  ]

  #colbreak()

  // ================= PAGINA 2 - COLONNA 2 =================
  #section-box("7. Transitori 2° Ordine (RLC) & Mini-Tabella Laplace")[
    *Equazione caratteristica:* $s^2 + 2 alpha s + omega_0^2 = 0 arrow.r s_(1,2) = -alpha plus.minus sqrt(alpha^2 - omega_0^2)$
    - *RLC serie:* $alpha = R / (2 L)$, $omega_0 = 1 / sqrt(L C)$ #h(4pt) | #h(4pt) *RLC parallelo:* $alpha = 1 / (2 R C)$, $omega_0 = 1 / sqrt(L C)$
    #v(2pt)
    #table(
      columns: (auto, auto, 1fr),
      inset: (x: 3.5pt, y: 3.2pt),
      stroke: 0.45pt + rgb("#94a3b8"),
      fill: (_, row) => if row == 0 { bw-thead } else { white },
      [*Regime*], [*Condiz.*], [*Risposta naturale $x_n (t)$*],
      [Sovrasm.], [$alpha > omega_0$], [$A_1 e^(s_1 t) + A_2 e^(s_2 t)$ ($s_1, s_2 in RR^-$)],
      [Critico], [$alpha = omega_0$], [$(A_1 + A_2 t) e^(-alpha t)$],
      [Sottosm.], [$alpha < omega_0$], [$e^(-alpha t) (A_1 cos omega_d t + A_2 sin omega_d t)$, $omega_d = sqrt(omega_0^2 - alpha^2)$],
    )
    #v(3pt)
    *Mini-Tabella Trasformate di Laplace ($cal(L){f(t)} = F(s)$):*
    #table(
      columns: (0.9fr, 0.9fr, 1.05fr, 0.95fr),
      inset: (x: 3pt, y: 4pt),
      stroke: 0.45pt + rgb("#94a3b8"),
      fill: (_, row) => if row == 0 { bw-thead } else { white },
      [*$f(t)$ ($t >= 0$)*], [*$F(s)$*], [*$f(t)$ ($t >= 0$)*], [*$F(s)$*],
      [$delta(t)$], [$1$], [$e^(-a t) u(t)$], [$1 / (s + a)$],
      [$u(t)$], [$1 / s$], [$t e^(-a t) u(t)$], [$1 / (s + a)^2$],
      [$t u(t)$], [$1 / s^2$], [$sin(omega t) u(t)$], [$omega / (s^2 + omega^2)$],
      [$f'(t)$], [$s F(s) - f(0^-)$], [$cos(omega t) u(t)$], [$s / (s^2 + omega^2)$],
    )
    #v(2.5pt)
    #text(size: 7.7pt, fill: bw-muted)[*Modelli Laplace con c.i.:* $C arrow.r 1 / (s C)$ in serie a $(v_C (0^-)) / s$; #h(3pt) $L arrow.r s L$ in serie a $-L i_L (0^-)$ (o $(i_L (0^-)) / s$ in parallelo).]
  ]

  #section-box("8. Trappole d'Esame & Promemoria SOLO MONOFASE", color: rgb("#78350f"))[
    #box(fill: bw-warn, stroke: 0.65pt + bw-warn-border, radius: 2.5pt, inset: 4.5pt, width: 100%)[
      *SOLO MONOFASE — NO TRIFASE:* All'esame il Prof. Azzerboni chiede se il trifase è nel piano di studi: *esclusi* `Trifase_Cap-*`, Sistemi Elettrici e Antincendio.
    ]
    #v(3pt)
    - *`sin` vs `cos` e valori efficaci:* porta tutte le sorgenti sulla stessa funzione ($cos alpha = sin(alpha + pi/2)$); usa $V = V_M / sqrt(2)$ per $P, Q, S$ e rifasamento!
    - *Generatori controllati:* *mai* spegnerli per $R_"th"$ o $Z_"th"$ (usa $V_p / I_p$); verifica unità di misura del parametro ($mu, g, r, beta$).
    - *Millman:* ignora sempre le impedenze in serie ai generatori ideali di corrente; rispetta i segni verso il nodo $A$.
    - *Mutui & nuclei:* controlla pallini/simboli ($bullet, triangle.stroked.t, square.stroked, *$) prima del segno di $plus.minus j omega M$; non dimenticare il traferro $cal(R)_delta = delta / (mu_0 S)$.
    - *Transitori:* $R_"th"$ sempre sul circuito per $t > 0$; $tau_"RL" = L / R_"th"$ (non $R slash L$!); non scambiare $x(0^+)$ con $x(infinity)$.
    - *Errata ufficiali:* prima di confrontare un appello storico, controlla `errata-compiti.pdf`!
  ]
]
