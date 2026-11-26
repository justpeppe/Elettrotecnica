# 02 — Generatori Controllati, Condensatori, Induttori, Mutui e Magnetismo

Copre la parte finale della sezione 4 e l'intera sezione 5 di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2), più i richiami di elettromagnetismo.

---

## 1. Generatori Controllati (Dipendenti / Pilotati)
- **4 tipologie**: VCVS ($v = \mu v_x$), VCCS ($i = g_m v_x$), CCVS ($v = r_m i_x$), CCCS ($i = \beta i_x$) ([Generatori Controllati](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/I-Generatori-Controllati-nella-Risoluzione-dei-Circuiti-22-Giugno-2023.pdf#page=2), p. 2).
- **Regola d'oro**: i generatori controllati **NON si spengono MAI** né nel PSE né nel calcolo di $R_{th}$!
  - Risoluzione con Kirchhoff (pp. 3–7), Millman (pp. 8–11) e Thévenin/Norton (pp. 12–20) in [Generatori Controllati](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/I-Generatori-Controllati-nella-Risoluzione-dei-Circuiti-22-Giugno-2023.pdf#page=12).
  - **Calcolo $R_{th}$ con controllati**: due vie equivalenti:
    1. Generatore di prova $V_p$ (o $I_p$) ai morsetti $A$-$B$ a generatori indipendenti spenti $\implies R_{th} = V_p / I_p$.
    2. Rapporto $R_{th} = V_{AB,0} / I_{cc}$ (attento ai segni coerenti con la convenzione).
  - **Caso speciale**: un generatore dipendente da una grandezza del **proprio ramo** equivale a un resistore (positivo o negativo!) ([Generatori Controllati](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/I-Generatori-Controllati-nella-Risoluzione-dei-Circuiti-22-Giugno-2023.pdf#page=21), p. 21).

---

## 2. Condensatori e Induttori
- **Condensatore**: $i(t) = C \frac{dv}{dt}$, $v_C(t)$ continua (bipolo inerziale in tensione); in DC a regime è un **circuito aperto**.
  - Serie: $\frac{1}{C_{\text{eq}}} = \sum \frac{1}{C_k}$; Parallelo: $C_{\text{eq}} = \sum C_k$; Energia: $W_C = \frac{1}{2} C v^2$ ([Campo Elettrico e Condensatori](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Campo-Elettrico-e-Condensatori-25-Ottobre-2023.pdf#page=5), pp. 5–7; vedi anche [Bipoli in Serie ed in Parallelo](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Bipoli-in-Serie-ed-in-Parallelo-10-Ottobre-2024.pdf#page=9), pp. 9–10).
- **Induttore non accoppiato**: $v(t) = L \frac{di}{dt}$, $i_L(t)$ continua (bipolo inerziale in corrente); in DC a regime è un **cortocircuito**.
  - Serie: $L_{\text{eq}} = \sum L_k$; Parallelo: $\frac{1}{L_{\text{eq}}} = \sum \frac{1}{L_k}$ ([Bipoli in Serie ed in Parallelo](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Bipoli-in-Serie-ed-in-Parallelo-10-Ottobre-2024.pdf#page=7), pp. 7–8); Energia: $W_L = \frac{1}{2} L i^2$.

---

## 3. Circuiti Magnetici, Coefficienti $L$/$M$ e Accoppiamenti Mutui
- **Circuito magnetico (legge di Hopkinson)**: $\mathcal{F} = N I = \mathcal{R} \Phi$ con riluttanza $\mathcal{R} = \frac{\ell}{\mu S}$ ([Circuito Magnetico e L ed M](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Circuito-Magnetico-e-Coefficienti-L-ed-M-di-Auto-e-Mutua-Induzione-04-Luglio-2026.pdf#page=2), pp. 2–4).
- **Autoinduzione e Mutua Induzione**:
  - $L = \frac{\Phi_c}{i} = \frac{N^2}{\mathcal{R}_{\text{eq}}}$, $M = \frac{\Phi_{c,21}}{i_1} = k \sqrt{L_1 L_2}$ con $0 \le k \le 1$; ripartizione di flusso $\alpha_{ij}$ su nuclei a più colonne ([Circuito Magnetico e L ed M](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Circuito-Magnetico-e-Coefficienti-L-ed-M-di-Auto-e-Mutua-Induzione-04-Luglio-2026.pdf#page=5), pp. 5–10).
  - Forze elettromotrici indotte (mozionale pp. 11–12, trasformatorica pp. 13–15) ed energia immagazzinata in $L$ ed $M$: $W_m = \frac{1}{2}L_1 i_1^2 + \frac{1}{2}L_2 i_2^2 \pm M i_1 i_2 \ge 0$ ([Circuito Magnetico e L ed M](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Circuito-Magnetico-e-Coefficienti-L-ed-M-di-Auto-e-Mutua-Induzione-04-Luglio-2026.pdf#page=16), pp. 16–18).
- **Regola dei pallini (trappola principale d'esame)**:
  - Se $i_1$ e $i_2$ entrano (o escono) entrambe nei morsetti contrassegnati dal pallino, il termine mutuo è **concorde ($+M$)**; se una entra e l'altra esce è **discorde ($-M$)**:
    $$\begin{cases} v_1 = L_1 \frac{di_1}{dt} \pm M \frac{di_2}{dt} \\ v_2 = \pm M \frac{di_1}{dt} + L_2 \frac{di_2}{dt} \end{cases} \quad \xrightarrow{\text{fasori}} \quad \begin{cases} \dot{V}_1 = j\omega L_1 \dot{I}_1 \pm j\omega M \dot{I}_2 \\ \dot{V}_2 = \pm j\omega M \dot{I}_1 + j\omega L_2 \dot{I}_2 \end{cases}$$
  - Induttori accoppiati in serie ($L_{\text{eq}} = L_1 + L_2 \pm 2M$) e in parallelo ($L_{\text{eq}} = \frac{L_1 L_2 - M^2}{L_1 + L_2 \mp 2M}$) ([Bipoli in Serie ed in Parallelo](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Bipoli-in-Serie-ed-in-Parallelo-10-Ottobre-2024.pdf#page=11), pp. 11–13).
- **Circuiti equivalenti a T e a $\Pi$**:
  - Circuito a T: induttanze serie $L_1 \mp M$, $L_2 \mp M$ e ramo trasversale $\pm M$ ([Accoppiamenti Mutui](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Circuiti-Equivalenti-di-Accoppiamenti-Mutui-21-Giugno-2023.pdf#page=2), pp. 2–4); circuito a $\Pi$ (pp. 5–8).
- **Trasformatore ideale**: $v_1 / v_2 = n = N_1 / N_2$, $i_1 / i_2 = -1/n$ (o $+1/n$ a seconda dei pallini), trasporto di impedenza $\bar{Z}' = n^2 \bar{Z}_2$ ([Sofia Gregorio](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=134), pp. 134–140).

---

## 4. Elettromagnetismo di Base (Orale)
- Teorema di Gauss elettrico e magnetico ([Teorema di Gauss](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Teorema-di-Gauss-26-Luglio-2021.pdf#page=2), pp. 2–6).
- Teorema di Ampère ([Teorema di Ampère](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Teorema-di-Ampere-18-Dicembre-2021-1.pdf#page=2), pp. 2–4).
- Equazioni di Maxwell statiche e variabili nel tempo ([Equazioni di Maxwell](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Equazioni-di-Maxwell-13-Novembre-2023.pdf#page=2), pp. 2–8).
- Correnti vorticose ed effetto pelle nei conduttori cilindrici ([Correnti Vorticose](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Correnti-Vorticose-23-Novembre-2023.pdf#page=2), pp. 2–9).

---

## 5. Verifica Rapida (`solve_circuit.py`)
- Controllati DC/AC, mutui accoppiamenti `M` e trasformatori ideali: `python3 "03) Tools/solve_circuit.py" dc|ac ...`
