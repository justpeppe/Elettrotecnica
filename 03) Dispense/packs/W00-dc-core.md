# Pack Studio W00 — DC Core (`U01–U04`)

## 1. NotebookLM Audio Overview (Pre-training)

**Fonti da caricare (solo Monofase):**
1. `01) Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf`
2. `01) Materiale/Teoria/teoria-02-generatori-indipendenti.pdf`
3. `01) Materiale/Teoria/teoria-06-thevenin-norton.pdf`
4. `01) Materiale/Teoria/teoria-07-generatori-controllati.pdf`
5. `03) Dispense/02a - Convenzioni, Bipoli e Kirchhoff.pdf`
6. `03) Dispense/02b - Teoremi DC e Generatori Controllati.pdf`

*(Impostazioni: **Studio -> Audio Overview -> Customize**, Formato **Deep Dive**, Lingua **Italiano**.)*

**Prompt da incollare nella casella "Customize":**
```text
Parlate in italiano con tono chiaro, concreto e da studenti brillanti di Ingegneria che ripassano insieme per l'esame di Elettrotecnica del Prof. Azzerboni (programma solo monofase). Usate principalmente le dispense "02a - Convenzioni, Bipoli e Kirchhoff" e "02b - Teoremi DC e Generatori Controllati", verificando il rigore sui PDF di teoria.

Organizzate il dialogo per il solo pre-training concettuale (niente lunghi conti a voce):
1. Gancio pratico e ponte con Fisica 2: perché in Elettrotecnica servono metodi rapidi e chiarite i falsi amici (convenzione utilizzatore/generatore, generatori reali vs ideali, condensatori aperti e induttori in cortocircuito in DC).
2. Strumenti rapidi DC: intuizione fisica prima delle formule per sovrapposizione degli effetti, Thévenin, Norton e Millman esteso.
3. Trappole d'esame: resistenza in serie a un generatore ideale di corrente (che sparisce in Millman) e regola d'oro sui generatori controllati (mai spegnerli, generatore di prova per R_th).
4. Domande secche orali: come esporre Thévenin all'orale citando linearità, ipotesi e caso limite.

Non leggete mai simboli matematici in modo meccanico (niente "fratto", "pedice", "alla seconda"): raccontate le relazioni fisiche a voce naturale.
```

---

## 2. Quiz & Flashcard TheaStudy (`10–15 min` Richiamo Attivo)

**D1.** Su un resistore lineare $R$ viene adottata la convenzione dell'utilizzatore con $v = -10\ \text{V}$ e $R = 5\ \Omega$. Quanto vale la corrente $i$ entrante nel morsetto $+$ e cosa fa il resistore?
- A) $i = +2\ \text{A}$, eroga $20\ \text{W}$
- B) $i = -2\ \text{A}$, assorbe $20\ \text{W}$
- C) $i = -2\ \text{A}$, eroga $20\ \text{W}$
- D) $i = +2\ \text{A}$, assorbe $20\ \text{W}$
- **Risposta corretta: B** — Per `teoria-01` p. 2 in convenzione dell'utilizzatore $v = R i \implies i = -10/5 = -2\ \text{A}$; $p = v i = +20\ \text{W} > 0$.

**D2.** In un circuito DC a regime permanente compare $R_3 = 10\ \Omega$ in serie a un generatore ideale di corrente $J = 3\ \text{A}$ collegato tra i nodi A e B. Come entra $R_3$ in Millman?
- A) Sia al numeratore come $J/R_3$ sia al denominatore come $1/R_3$
- B) Solo al denominatore come $1/R_3$
- C) Non entra né al numeratore né al denominatore (va ignorata in $V_{AB}$)
- D) Viene sostituita da un cortocircuito anche nel calcolo di potenza su $R_3$
- **Risposta corretta: C** — Per `teoria-02` p. 16 e `errata-compiti.pdf` p. 1 la corrente del ramo è fissata da $J$.

**D3.** Errore tipico nel calcolo di $R_{th}$ con un generatore controllato VCCS ($i = g_m v_x$):
- A) Lasciare accesi i generatori indipendenti di tensione
- B) Spegnere anche il generatore controllato trasformandolo in circuito aperto
- C) Sostituire il carico esterno con un generatore di prova $V_p$
- D) Calcolare $R_{th}$ come $V_{AB,0} / I_{cc}$
- **Risposta corretta: B** — Per `teoria-07` p. 12 i generatori controllati **non si spengono mai**.

**D4.** Con il PSE in DC calcoli $I' = +3\ \text{A}$ e $I'' = -1\ \text{A}$ su $R = 4\ \Omega$. Quanto vale la potenza $P_R$?
- A) $40\ \text{W}$
- B) $32\ \text{W}$
- C) $16\ \text{W}$
- D) Non si possono sommare $I'$ e $I''$
- **Risposta corretta: C** — Per `teoria-05` pp. 4–5 il PSE vale per $I = I' + I'' = 2\ \text{A}$, non per $p = R I^2 = 16\ \text{W}$.

**D5.** In DC a regime permanente, condensatore $C$ e induttore $L$ (non accoppiato) visti dall'esterno sono:
- A) $C$ cortocircuito, $L$ circuito aperto
- B) $C$ circuito aperto, $L$ cortocircuito
- C) Entrambi circuiti aperti
- D) Entrambi cortocircuiti
- **Risposta corretta: B** — $i_C = 0$ (aperto) e $v_L = 0$ (cortocircuito).

**D6.** Una stella simmetrica in DC ha tre resistori uguali $R_Y = 6\ \Omega$. Quanto vale ciascun resistore $R_\Delta$ del triangolo equivalente?
- A) $2\ \Omega$
- B) $6\ \Omega$
- C) $12\ \Omega$
- D) $18\ \Omega$
- **Risposta corretta: D** — Per `Sofia Gregorio` pp. 25–26 nel caso simmetrico $R_\Delta = 3 R_Y = 18\ \Omega$.

**Flashcard orali rapide:**
- **F1:** *Come identifico qualunque componente elettrico?* → Dalla caratteristica $v\text{--}i$ ai morsetti (`teoria-01` p. 2).
- **F2:** *Che potenza dissipa un resistore su un ramo aperto?* → $0\ \text{W}$ (`i = 0`, `teoria-01` p. 2).
- **F3:** *Ipotesi di Thévenin?* → Rete lineare ai morsetti A–B, unicità della soluzione, indipendenza dal carico (`teoria-06` p. 2).
