# 05 — Regime Periodico Non Sinusoidale (Fourier), Transitori, Laplace e Linee

Copre le sezioni 9–10 di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2) e i fascicoli sulle linee elettriche monofase.

---

## 1. Regime Periodico Non Sinusoidale (Serie di Fourier)
- **Sviluppo in serie di Fourier**: ogni grandezza periodica deformata di periodo $T = 2\pi/\omega_1$ si scompone in componente continua $A_0$ + armoniche sinusoidali di pulsazione $k\omega_1$ ([Regime Periodico non Sinusoidale](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Regime-Periodico-non-Sinusoidale-19-Marzo-2025.pdf#page=2), pp. 2–4):
  $$v(t) = V_0 + \sum_{k=1}^{\infty} \sqrt{2} V_k \sin(k\omega_1 t + \alpha_k), \qquad V_{\text{eff}} = \sqrt{V_0^2 + \sum_{k=1}^{\infty} V_k^2}$$
- **Risoluzione di reti lineari**: si applica il **PSE armonica per armonica**; per la $k$-esima armonica le reattanze valgono $X_{Lk} = k\omega_1 L$ e $X_{Ck} = \frac{1}{k\omega_1 C}$ (per $k=0$ DC: $L \to$ cortocircuito, $C \to$ circuito aperto) ([Regime Periodico non Sinusoidale](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Regime-Periodico-non-Sinusoidale-19-Marzo-2025.pdf#page=5), pp. 5–8).
- **Potenze in regime deformato**: $P = V_0 I_0 + \sum_{k=1}^\infty V_k I_k \cos\varphi_k$, potenza reattiva $Q = \sum_{k=1}^\infty V_k I_k \sin\varphi_k$, potenza apparente $S = V_{\text{eff}} I_{\text{eff}} = \sqrt{P^2 + Q^2 + D^2}$ con potenza deformante $D$ e coefficiente di deformazione ([Regime Periodico non Sinusoidale](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Regime-Periodico-non-Sinusoidale-19-Marzo-2025.pdf#page=9), pp. 9–10).

---

## 2. Transitori del 1° e 2° Ordine e Trasformata di Laplace
- **Richiami matematici**: equazioni differenziali lineari a coefficienti costanti di 1° e 2° ordine, omogenee e non omogenee ([Equazioni Differenziali](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Equazioni-Differenziali-Lineari-a-Coefficienti-Costanti-16-Gennaio-2023.pdf#page=1), pp. 1–5).
- **Funzioni singolari elementari**: gradino $u(t)$, impulso $\delta(t)$, rampa ([Transitori](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Transitori-27-Giugno-2023.pdf#page=2), pp. 2–7).
- **Circuiti del 1° ordine (RC e RL)** ([Transitori](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Transitori-27-Giugno-2023.pdf#page=8), pp. 8–23; [Sofia Gregorio](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=68), pp. 68–85):
  - **Condizioni di continuità**: $v_C(0^+) = v_C(0^-)$ e $i_L(0^+) = i_L(0^-)$ (calcolate dal regime per $t < 0$!).
  - **Formula universale del 1° ordine** (per ingresso costante per $t > 0$):
    $$x(t) = x(\infty) + \big[x(0^+) - x(\infty)\big] e^{-t/\tau}, \qquad \tau_{RC} = R_{th} C, \quad \tau_{RL} = \frac{L}{R_{th}}$$
  - **Trappole d'esame**: (1) $R_{th}$ è la resistenza vista dal condensatore/induttore nella configurazione per **$t > 0$**; (2) attenzione a $\tau_{RL} = L/R_{th}$ (non $R/L$, errore segnalato in [Elenco-Errori-Compiti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Elenco-Errori-Compiti_20231121.pdf#page=1), p. 1); (3) non invertire $v_C(0)$ e $v_C(\infty)$.
- **Circuiti del 2° ordine (RLC serie e parallelo)** ([Transitori](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Transitori-27-Giugno-2023.pdf#page=24), pp. 24–44):
  - Pulsazione naturale $\omega_0 = \frac{1}{\sqrt{LC}}$; smorzamento $\alpha_{\text{serie}} = \frac{R}{2L}$, $\alpha_{\text{parallelo}} = \frac{1}{2RC}$.
  - Equazione caratteristica $s^2 + 2\alpha s + \omega_0^2 = 0$:
    - $\alpha > \omega_0$: **sovrasmorzato** ($s_{1,2}$ reali distinti);
    - $\alpha = \omega_0$: **smorzamento critico** ($s_1 = s_2 = -\alpha$, termine $t e^{-\alpha t}$);
    - $\alpha < \omega_0$: **sottosmorzato** ($s_{1,2} = -\alpha \pm j\omega_d$, $\omega_d = \sqrt{\omega_0^2 - \alpha^2}$).
- **Analisi nel dominio di Laplace ($s$)** ([Transitori](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Transitori-27-Giugno-2023.pdf#page=45), pp. 45–53):
  - Impedenze operatoriali e generatori di condizioni iniziali:
    - Induttore: $sL$ in serie a generatore di tensione $L i_L(0^-)$ (oppure in parallelo a $i_L(0^-)/s$).
    - Condensatore: $\frac{1}{sC}$ in serie a generatore di tensione $\frac{v_C(0^-)}{s}$ (oppure in parallelo a $C v_C(0^-)$).
  - Funzione di trasferimento $H(s)$ (p. 48), evoluzione libera (pp. 49–52), $\mathcal{L}$-trasformata di un accoppiamento mutuo (p. 53).

---

## 3. Linee Elettriche (Carichi Distribuiti, Linee Aeree, Cavo Coassiale)
- **Linee con carichi distribuiti e diramati**: caduta di tensione industriale $\Delta V \approx R I \cos\varphi + X I \sin\varphi$, linea aperta con carichi distribuiti, linea diramata, linea alimentata alle due estremità ([Linee Carichi Distribuiti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Calcolo-Elettrico-di-Linee-con-Carichi-Distribuiti-e-Diramati-13-Ottobre-2024.pdf#page=2), pp. 2–13).
- **Linee aeree parallele**: autoinduzione di linea bifilare e mutua induzione tra due linee bifilari ([Linee Aeree Parallele](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Linee-Aeree-Parallele-22-Giugno-2023.pdf#page=2), pp. 2–14).
- **Linee con cavo coassiale**: autoinduzione del cavo coassiale e calcolo linee ([Linee con Cavo Coassiale](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Linee-con-Cavo-Coassiale-22-Giugno-2023.pdf#page=2), pp. 2–8).

---

## 4. Verifica Rapida (`solve_circuit.py`)
- Transitori RC, RL, RLC serie e RLC parallelo (risposta nel tempo e poli): `python3 "03) Tools/solve_circuit.py" transient ...`
