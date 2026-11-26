# 04 — Potenza in Regime Sinusoidale Monofase, Boucherot e Rifasamento

Copre la sezione 8 di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2) (solo sistemi **monofase**, nessun contenuto trifase).

---

## 1. Energia e Potenze nel Circuito Monofase
- **Potenza istantanea e bilancio energetico** ([Energia e Potenza Monofase](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Energia-e-Potenza-nei-Circuiti-Monofase-in-Regime-Sinusoidale-21-Giugno-2023.pdf#page=2), pp. 2–10):
  - Con $v(t) = \sqrt{2}V\sin(\omega t + \varphi_v)$ e $i(t) = \sqrt{2}I\sin(\omega t + \varphi_i)$, posto $\varphi = \varphi_v - \varphi_i$:
    $$p(t) = v(t)i(t) = P(1 - \cos 2\omega t) + Q \sin 2\omega t$$
  - Si decompone in potenza attiva istantanea (valor medio $P$) e potenza reattiva istantanea (valor medio nullo, ampiezza $|Q|$).
- **Grandezze di potenza** ([Energia e Potenza Monofase](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Energia-e-Potenza-nei-Circuiti-Monofase-in-Regime-Sinusoidale-21-Giugno-2023.pdf#page=11), pp. 11–16):
  - **Potenza attiva**: $P = V I \cos\varphi = R I^2 = G V^2\ [\text{W}]$ (sempre $\ge 0$ su bipoli passivi).
  - **Potenza reattiva**: $Q = V I \sin\varphi = X I^2 = -B V^2\ [\text{var}]$ ($Q > 0$ induttiva, $Q < 0$ capacitiva).
  - **Potenza apparente**: $S = V I = \sqrt{P^2 + Q^2} = Z I^2\ [\text{VA}]$.
  - **Potenza complessa**: $\dot{A} = \dot{V}\dot{I}^* = P + jQ\ [\text{VA}]$ (con fasori in **valore efficace**; se usi valori massimi c'è il fattore $\frac{1}{2}$!).
  - **Fattore di potenza**: $\text{FP} = \cos\varphi = P / S$.
- **Massimo trasferimento di potenza attiva in AC** ([Energia e Potenza Monofase](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Energia-e-Potenza-nei-Circuiti-Monofase-in-Regime-Sinusoidale-21-Giugno-2023.pdf#page=17), pp. 17–18):
  - Con rete equivalente $(\dot{V}_{th}, \bar{Z}_{th} = R_{th} + jX_{th})$, il carico che assorbe la massima potenza attiva è l'impedenza **coniugata**:
    $$\bar{Z}_L = \bar{Z}_{th}^* = R_{th} - jX_{th} \implies P_{L,\max} = \frac{V_{th}^2}{4 R_{th}}$$
  - Se il carico è vincolato a essere puramente resistivo ($R_L$ variabile, $X_L = 0$): $R_L = |\bar{Z}_{th}| = \sqrt{R_{th}^2 + X_{th}^2}$.
- **Energia negli accoppiamenti mutui**: [Energia e Potenza Monofase](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Energia-e-Potenza-nei-Circuiti-Monofase-in-Regime-Sinusoidale-21-Giugno-2023.pdf#page=19) (pp. 19–21).

---

## 2. Teorema di Boucherot (Edizione Dicembre 2025)
- **Enunciato** ([Teorema di Boucherot](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Teorema-di-Boucherot-12-Dicembre-2025.pdf#page=2), pp. 2–6):
  - In una rete lineare in regime sinusoidale alla stessa frequenza, le potenze attive e reattive si sommano **separatamente** (algebricamente per $Q$):
    $$P_{\text{tot}} = \sum_k P_k, \qquad Q_{\text{tot}} = \sum_k Q_k, \qquad S_{\text{tot}} = \sqrt{P_{\text{tot}}^2 + Q_{\text{tot}}^2} \le \sum_k S_k$$
  - **Casi trattati dal docente**: Caso 1) carichi R-L (p. 3), Caso 2) carichi R-L e R-C con compensazione parziale di $Q$ (p. 4), Caso 3) carichi con lo stesso angolo caratteristico $\varphi_k = \varphi$ in cui eccezionalmente $S_{\text{tot}} = \sum S_k$ (p. 5).
  - **Trappola d'esame**: non sommare mai le potenze apparenti $S_k$ (salvo Caso 3); attenzione al segno negativo di $Q_C = -\frac{V^2}{X_C} = -\omega C V^2$ per i condensatori!

---

## 3. Rifasamento Monofase (Edizione Ottobre 2025)
- **Obiettivo**: ridurre la corrente di linea $I = \frac{P}{V\cos\varphi}$ (e quindi le perdite $R_{\text{linea}} I^2$ e la caduta di tensione) ponendo in **parallelo** al carico induttivo ($P, Q_1 = P\tan\varphi_1$) un condensatore $C$ che eroga potenza reattiva $Q_C = -\omega C V^2$ ([Rifasamento Monofase](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Rifasamento-Monofase-01-Ottobre-2025.pdf#page=2), pp. 2–7; vedi anche [Sofia Gregorio](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=121), pp. 121–128).
- **Formule operative (tensione $V$ ai morsetti del carico costante)**:
  - Rifasamento **parziale** da $\cos\varphi_1$ a $\cos\varphi_2$ ($\varphi_2 < \varphi_1$):
    $$Q_C = P(\tan\varphi_1 - \tan\varphi_2) \implies C = \frac{P(\tan\varphi_1 - \tan\varphi_2)}{\omega V^2}$$
  - Rifasamento **totale** ($\cos\varphi_2 = 1 \implies \tan\varphi_2 = 0$): $C = \frac{P\tan\varphi_1}{\omega V^2} = \frac{Q_1}{\omega V^2}$.
  - **Criteri pratici e vincoli tariffari**: evitare sovrarifasamento (sfasamento in anticipo); soglie dell'Ente elettrico italiano $\cos\varphi \ge 0.90\text{–}0.95$ ([Rifasamento Monofase](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Rifasamento-Monofase-01-Ottobre-2025.pdf#page=8), p. 8).
  - **Attenzione se c'è un'impedenza di linea a monte**: se la tensione fissata è quella del generatore $E$ a monte della linea $\bar{Z}_{\ell}$ (e non $V$ sul carico), dopo aver inserito $C$ cambia la corrente di linea e quindi anche la tensione $V$ sul carico!

---

## 4. Verifica Rapida (`solve_circuit.py`)
- Boucherot e dimensionamento condensatore di rifasamento monofase: `python3 "03) Tools/solve_circuit.py" rifasamento ...`
