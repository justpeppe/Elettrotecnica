# Quiz & Flashcard TheaStudy — Weekend 0 (Moduli 01–04 DC Core)

> **Uso su [thea.study](https://www.thea.study/)**: copia o importa questo blocco come materiale di studio per generare test a risposta multipla/flashcard, oppure usalo direttamente come auto-verifica in `20–30 min` nelle sere leggere Lun–Ven. Tutti i valori numerici e le regole sono verificati su `01) Materiale/` e `02) Tools/solve_circuit.py`.

---

## Parte A — Scelta Multipla (Principi, Ordine Risolutivo & Falsi Amici)

**D1.** Su un resistore lineare $R$ viene adottata la convenzione dell'utilizzatore con $v = -10\ \text{V}$ e $R = 5\ \Omega$. Quanto vale la corrente $i$ entrante nel morsetto $+$ e cosa fa il resistore?
- A) $i = +2\ \text{A}$, eroga $20\ \text{W}$
- B) $i = -2\ \text{A}$, assorbe $20\ \text{W}$
- C) $i = -2\ \text{A}$, eroga $20\ \text{W}$
- D) $i = +2\ \text{A}$, assorbe $20\ \text{W}$
- **Risposta corretta: B** — Per `teoria-01` p. 2 in convenzione dell'utilizzatore $v = R i \implies i = -10/5 = -2\ \text{A}$; la potenza assorbita è $p = v i = (-10)(-2) = +20\ \text{W} > 0$ (un resistore passivo non eroga mai potenza).

**D2.** In un circuito in corrente continua a regime permanente compare una resistenza $R_3 = 10\ \Omega$ in serie a un generatore ideale di corrente $J = 3\ \text{A}$ collegato tra i nodi A e B. Applicando il teorema di Millman tra A e B, come entra $R_3$ nella formula di $V_{AB}$?
- A) Entra sia al numeratore come $J/R_3$ sia al denominatore come $1/R_3$
- B) Entra solo al denominatore come $1/R_3$
- C) Non entra né al numeratore né al denominatore (va completamente ignorata in Millman)
- D) Viene sostituita da un cortocircuito anche nel calcolo della potenza su $R_3$
- **Risposta corretta: C** — Per `teoria-02` p. 16 e `errata-compiti.pdf` p. 1 la corrente del ramo è fissata da $J$, quindi $R_3$ non influenza $V_{AB}$ (entra però poi per calcolare la tensione a monte di $R_3$ o la potenza $R_3 J^2$).

**D3.** Qual è l'errore tipico nel calcolo della resistenza equivalente di Thévenin $R_{th}$ quando nella rete è presente un generatore controllato VCCS ($i = g_m v_x$)?
- A) Lasciare accesi i generatori indipendenti di tensione
- B) Spegnere anche il generatore controllato trasformandolo in circuito aperto
- C) Sostituire il carico esterno con un generatore di prova $V_p$
- D) Calcolare $R_{th}$ come rapporto $V_{AB,0} / I_{cc}$
- **Risposta corretta: B** — Per `teoria-07` p. 12 i generatori controllati **non si spengono mai**: vanno spenti solo gli indipendenti e si usa il generatore di prova $V_p/I_p$ oppure $V_{AB,0}/I_{cc}$.

**D4.** In una rete lineare DC hai 2 generatori indipendenti. Dopo aver calcolato separatamente $I' = +3\ \text{A}$ e $I'' = -1\ \text{A}$ su un resistore $R = 4\ \Omega$ con il Principio di Sovrapposizione degli Effetti (PSE), quanto vale la potenza $P_R$ dissipata su $R$?
- A) $P_R = R(I')^2 + R(I'')^2 = 36 + 4 = 40\ \text{W}$
- B) $P_R = R(I')^2 - R(I'')^2 = 32\ \text{W}$
- C) $P_R = R(I' + I'')^2 = 4 \cdot 2^2 = 16\ \text{W}$
- D) Il PSE non consente nemmeno di sommare $I'$ e $I''$
- **Risposta corretta: C** — Per `teoria-05` pp. 4–5 il PSE si applica alle grandezze lineari ($I = I' + I'' = 2\ \text{A}$), **mai** direttamente alle potenze ($P_R = R I^2 = 16\ \text{W}$).

**D5.** In una rete DC a regime permanente, cosa rappresentano un condensatore $C$ e un induttore $L$ (non accoppiato) visti dal circuito esterno?
- A) $C$ cortocircuito, $L$ circuito aperto
- B) $C$ circuito aperto, $L$ cortocircuito
- C) Entrambi circuiti aperti
- D) Entrambi cortocircuiti
- **Risposta corretta: B** — In DC a regime ($dv/dt = 0$, $di/dt = 0$) $i_C = 0$ (aperto) e $v_L = 0$ (cortocircuito).

**D6.** Un generatore ideale di tensione $E = 10\ \text{V}$ è collegato in parallelo a un resistore $R_1 = 5\ \Omega$ e a un generatore ideale di corrente $J = 2\ \text{A}$ tra i nodi A e B. Quanto vale la tensione $V_{AB}$?
- A) $10\ \text{V}$ (il generatore ideale di tensione è prevalente)
- B) $20\ \text{V}$
- C) $0\ \text{V}$
- D) Indeterminata senza conoscere il carico
- **Risposta corretta: A** — Per `teoria-02` pp. 6–17 il generatore ideale di tensione fissa $V_{AB} = E = 10\ \text{V}$ a prescindere dai rami in parallelo (generatore prevalente).

---

## Parte B — Calcoli Rapidi e Controllo Numerico (`solve_circuit.py`)

**D7.** Nella rete binodale dell'Esempio A (`E1 = 24 V` in serie a `R1 = 4 Ohm`, `E2 = -12 V` in serie a `R2 = 6 Ohm`, `J1 = 3 A` entrante in A in serie a `R3 = 10 Ohm`, `R4 = 12 Ohm`), quanto vale la tensione $V_A$?
- A) $10.00\ \text{V}$
- B) $14.00\ \text{V}$
- C) $11.67\ \text{V}$
- D) $20.00\ \text{V}$
- **Risposta corretta: B** — Millman: $(24/4 - 12/6 + 3)/(1/4 + 1/6 + 1/12) = 7 / 0.5 = 14.00\ \text{V}$ (verificato con `solve_circuit.py millman`).

**D8.** Nell'Esempio B con VCCS ($V_1 = 12\ \text{V}$, $R_1 = 4\ \Omega$, $R_2 = 4\ \Omega$, $R_3 = 2\ \Omega$, $G_1 = 0.25\,v_x$ verso A), quanto vale la resistenza equivalente $R_{th}$ vista da A–0?
- A) $4.00\ \Omega$
- B) $2.00\ \Omega$
- C) $8.00\ \Omega$
- D) $10.00\ \Omega$
- **Risposta corretta: C** — Con generatore controllato attivo si ha $V_{th} = 18.00\ \text{V}$ e $I_{cc} = 2.25\ \text{A} \implies R_{th} = 8.00\ \Omega$ (verificato con `solve_circuit.py thevenin`). Il valore $4.00\ \Omega$ è l'errore di chi spegne $G_1$.

**D9.** Un generatore reale di tensione ha $E = 24\ \text{V}$ e $R_i = 6\ \Omega$. Qual è il suo equivalente di Norton?
- A) $J_N = 4\ \text{A}$, $R_N = 6\ \Omega$ in serie
- B) $J_N = 4\ \text{A}$, $R_N = 6\ \Omega$ in parallelo
- C) $J_N = 144\ \text{A}$, $R_N = 6\ \Omega$ in parallelo
- D) $J_N = 0.25\ \text{A}$, $R_N = 6\ \Omega$ in parallelo
- **Risposta corretta: B** — Per `teoria-06` p. 7: $J_N = E / R_i = 24 / 6 = 4\ \text{A}$ in parallelo a $R_N = R_i = 6\ \Omega$.

**D10.** Una stella simmetrica in DC ha tre resistori uguali $R_Y = 6\ \Omega$. Quanto vale ciascun resistore $R_\Delta$ del triangolo equivalente?
- A) $2\ \Omega$
- B) $6\ \Omega$
- C) $12\ \Omega$
- D) $18\ \Omega$
- **Risposta corretta: D** — Per `Sofia Gregorio` pp. 25–26: nel caso simmetrico $R_\Delta = 3 R_Y = 18\ \Omega$ (e $R_Y = R_\Delta / 3$).

---

## Parte C — Flashcard Rapide (Domanda Secca → Risposta Orale Azzerboni)

**F1.** *Come identifico qualunque componente elettrico?*
→ Dalla relazione tra tensione e corrente ai suoi morsetti (caratteristica $v\text{--}i$, `teoria-01` p. 2).

**F2.** *Che potenza dissipa un resistore collegato a un ramo aperto (isolato)?*
→ Nulla ($0\ \text{W}$), perché in un ramo aperto la corrente è zero ($p = R i^2 = 0$).

**F3.** *Quali ipotesi servono per dimostrare il teorema di Thévenin?*
→ Rete lineare vista da due morsetti A–B, unicità della soluzione e indipendenza del carico dalla rete interna (dimostrazione tramite PSE in `teoria-06` p. 2).
