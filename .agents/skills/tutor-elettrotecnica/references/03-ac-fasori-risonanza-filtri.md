# 03 — Regime Sinusoidale AC, Fasori, Risonanza e Filtri

Copre le sezioni 6–7 di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2) (Regime Sinusoidale e Fasori, Analisi in Regime Sinusoidale, Risonanza e Filtri).

---

## 1. Grandezze Sinusoidali, Numeri Complessi e Fasori
- **Grandezze periodiche, alternate e sinusoidali**: periodo $T$, frequenza $f = 1/T$, pulsazione $\omega = 2\pi f$, valore medio nel semiperiodo, valore efficace $V = V_M / \sqrt{2}$ per sinusoide pura ([Calcolo Grandezze Sinusoidali — Parte 1](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Il-Calcolo-delle-Grandezze-Sinusoidali-Parte-Prima-04-Dicembre-2023.pdf#page=2), pp. 2–13).
- **Numeri complessi**: forma cartesiana $a + jb$, polare $\rho e^{j\theta}$, coniugato, somma, prodotto, rapporto ([Operazioni tra Numeri Complessi](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Operazioni-elementari-tra-numeri-complessi.pdf#page=1), pp. 1–3).
- **Rappresentazione simbolica (fasori)**:
  - Alla grandezza $v(t) = \sqrt{2} V \sin(\omega t + \varphi)$ (o $\cos$, verificare sempre la convenzione della traccia!) si associa il fasore in valore efficace $\dot{V} = V e^{j\varphi}$ ([Calcolo Grandezze Sinusoidali — Parte 2](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Il-Calcolo-delle-Grandezze-Sinusoidali-Parte-Seconda-04-Dicembre-2023.pdf#page=11), pp. 11–18).
  - Derivazione nel tempo $\leftrightarrow$ moltiplicazione per $j\omega$; integrazione $\leftrightarrow$ divisione per $j\omega$.
  - **Trappola frequente**: verificare sempre se il testo fornisce il **valore massimo** $E_M$ (es. $e(t) = 100\sqrt{2}\sin(\omega t)$ $\implies E = 100\ \text{V}$) oppure direttamente il **valore efficace** $E$.

---

## 2. Impedenza, Ammettenza e Analisi AC Monofase
- **Legge di Ohm simbolica**: $\dot{V} = \bar{Z} \dot{I}$, dove $\bar{Z} = R + jX = Z e^{j\varphi}$ e $\bar{Y} = \frac{1}{\bar{Z}} = G + jB$ ([Circuito in Regime Sinusoidale](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Il-Circuito-Elettrico-in-Regime-Sinusoidale-20-Novembre-2025.pdf#page=5), pp. 5–9):
  - Resistore: $\bar{Z}_R = R$ ($\varphi = 0$).
  - Induttore: $\bar{Z}_L = j\omega L = j X_L$ (tensione in anticipo di $90^\circ$ sulla corrente).
  - Condensatore: $\bar{Z}_C = \frac{1}{j\omega C} = -j \frac{1}{\omega C} = -j X_C$ (corrente in anticipo di $90^\circ$ sulla tensione).
  - Attenzione: $G = \frac{R}{R^2 + X^2} \ne \frac{1}{R}$ e $B = \frac{-X}{R^2 + X^2} \ne \frac{1}{X}$ quando $R, X \ne 0$!
- **Circuiti elementari e cadute di tensione AC**: [Circuito in Regime Sinusoidale](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Il-Circuito-Elettrico-in-Regime-Sinusoidale-20-Novembre-2025.pdf#page=10) (pp. 10–13).
- **Teoremi in AC**: Kirchhoff, nodi, anelli, PSE (solo stessa pulsazione; se pulsazioni diverse si somma nel dominio del tempo!), Millman, Thévenin ($\dot{V}_{th}, \bar{Z}_{th}$) e Norton ($\dot{I}_N, \bar{Z}_N$) si applicano identicamente sui numeri complessi ([Thévenin e Norton](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Principi-e-Teoremi-di-Thevenin-e-di-Norton-02-Luglio-2026.pdf#page=4), p. 4).
- **Parallelo fra stelle di impedenze**: calcolo della tensione fra i centri stella e dei casi particolari ([Parallelo fra Stelle di Impedenze](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Parallelo-fra-Stelle-di-Impedenze-22-Giugno-2023.pdf#page=2), pp. 2–6).

---

## 3. Risonanza Serie, Parallelo e Filtri
- **Risonanza Serie (RLC serie)** ([Risonanza](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Risonanza-02-Dicembre-2024.pdf#page=2), pp. 2–9):
  - Condizione: $\text{Im}(\bar{Z}) = \omega_0 L - \frac{1}{\omega_0 C} = 0 \implies \omega_0 = \frac{1}{\sqrt{LC}}$, $f_0 = \frac{1}{2\pi\sqrt{LC}}$.
  - Alla risonanza $\bar{Z}(\omega_0) = R$ (minimo modulo), corrente massima $I_0 = V/R$ in fase con $V$, sovratensioni su $L$ e $C$ pari a $V_L = V_C = Q \cdot V$ con fattore di merito $Q = \frac{\omega_0 L}{R} = \frac{1}{\omega_0 C R} = \frac{1}{R}\sqrt{\frac{L}{C}}$.
  - Frequenze di taglio a $-3\ \text{dB}$ ($I = I_0/\sqrt{2}$): banda passante $B = \omega_2 - \omega_1 = \frac{R}{L} = \frac{\omega_0}{Q}$ e $\omega_0 = \sqrt{\omega_1 \omega_2}$.
- **Risonanza Parallelo (RLC parallelo)** ([Risonanza](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Risonanza-02-Dicembre-2024.pdf#page=10), pp. 10–11):
  - Condizione: $\text{Im}(\bar{Y}) = \omega_0 C - \frac{1}{\omega_0 L} = 0 \implies \omega_0 = \frac{1}{\sqrt{LC}}$ (per RLC ideale parallelo; se $R_L$ è in serie a $L$, imporre $\text{Im}(\bar{Y}) = 0$ esplicitamente!).
  - Alla risonanza ammettenza minima ($\bar{Y} = 1/R$), impedenza massima, fattore di merito $Q = R \sqrt{\frac{C}{L}}$.
- **Filtri ideali e del secondo ordine**: passa-basso (LPF), passa-alto (HPF), passa-banda (BPF), taglia-banda (BSF/notch) ricavati dalla risposta in frequenza $|H(j\omega)|$ ([Risonanza](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Risonanza-02-Dicembre-2024.pdf#page=12), pp. 12–14).

---

## 4. Verifica Rapida (`solve_circuit.py`)
- Circuiti AC fasoriali e risonanza: `python3 "03) Tools/solve_circuit.py" ac ...`
- Equivalenti AC: `python3 "03) Tools/solve_circuit.py" thevenin|norton|millman ...`
