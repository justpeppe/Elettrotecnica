# Esame Orale — `[1945]` Elettrotecnica (Prof. Bruno Azzerboni & Anna Giordano)

> **Valutazione**: Scritto `0–27/30` (soglia `15/30`) + Orale `-4 / +4` sommato allo scritto (lode `>= 30/30`). **Programma esclusivo monofase** (esclusi `Trifase_Cap-*`, Sistemi Elettrici, Antincendio).
> **Strategia 2 appelli**: **Appello 1 = Scritto** (**Millman + Thévenin + Kirchhoff + Potenze/Rifasamento**), **Appello 2 = Orale** (parte da 1 argomento a scelta + domande sullo scritto + 2–3 domande/trabocchetti su tutta la teoria; timer tipico scritto `1h30–2h`, orale `5–20 min`).

---

## 1. Struttura Canonica a 5 Passi (~5–7 min a domanda, vietati "temi" vaghi)

1. **Enunciato & Convenzioni**: utilizzatore/generatore, versi, pallini dei mutui accoppiamenti, fasori a **valori efficaci**.
2. **Ipotesi di Validità**: linearità/tempo-invarianza, regime isofrequenziale, assenza saturazione, continuità $v_C, i_L$.
3. **Derivazione Essenziale**: LKC/LKT ed equazioni costitutive senza salti fino alla formula finale.
4. **Significato Fisico & Unità SI**: flussi energetici, perdite di linea, unità ($[\text{V}], [\text{A}], [\Omega], [\text{W}], [\text{var}], [\text{VA}], [\text{H}], [\text{F}], [\text{Wb}], [\text{s}]$).
5. **Controdomande / Casi Limite**: controllati in Thévenin, $S_{\text{tot}} \ne \sum S_k$, rami invarianti in Millman, $\omega \to 0 / \infty$.

*(In simulazione orale usa *effortful retrieval*: poni domanda + controdomanda e attendi lo studente prima di mostrare i 5 passi.)*

---

## 2. Gli 8 Trabocchetti Secchi di Azzerboni

| # | Domanda trabocchetto del prof | Risposta secca attesa | Fonte ufficiale |
|---:|---|---|---|
| 1 | *Come identifico qualunque componente elettrico?* | Da **tensione e corrente** (caratteristica $v\text{--}i$ ai morsetti). | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) |
| 2 | *Differenza tra serie e parallelo?* | **L'uno è il duale dell'altro** (stessa $i$/somma $v$ vs stessa $v$/somma $i$). | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) |
| 3 | *Che potenza dissipa questo resistore isolato?* | **Nulla, perché non passa corrente** ($p = R i^2 = 0$). | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) |
| 4 | *Quando un sistema risuona?* | **"Da quali punti?"** — dipende dalla porta considerata. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=2) |
| 5 | *Qual è la $f_0$ di risonanza?* | **"La devo calcolare."** $\frac{1}{2\pi\sqrt{LC}}$ vale solo per RLC serie/parallelo puro. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=2) |
| 6 | *$I_0/\sqrt{2}$ è efficace perché $I_0$ è massimo?* | **No!** $I_0$ è già il massimo valore efficace alla risonanza. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=5) |
| 7 | *Quali sono le f.e.m. interne?* | Quelle dovute a **auto e mutua induzione** ($-L\,di/dt \mp M\,di_2/dt$). | [teoria-12](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-12-circuito-magnetico-auto-mutua-induzione.pdf#page=2) |
| 8 | *Angolo $\bar{V}\text{--}\bar{I}$ alle frequenze $f_1, f_2$?* | **$\pm \frac{\pi}{4}$ ($\pm 45^\circ$)**, perché ai tagli si ha $|X| = R$. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=5) |

---

## 3. Top Domande Reali & 10 Moduli Monofase

*(Top 3 garantite: 1. Potenze/Boucherot/Rifasamento, 2. Millman, 3. Carica/scarica RC e RL.)*

| # | Mod. | Domanda Orale | Punti Chiave | Fonte (`01) Materiale/Teoria/`) |
|---:|:---:|---|---|---|
| 1 | 01 | Convenzioni, bipoli e $\Delta \leftrightarrow Y$ | Segno $p=vi$; caso simmetrico $Z_\Delta = 3 Z_Y$. | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) |
| 2 | 02 | Generatori reali e spostamento | Equivalenza esterna; spostamento $E$ con polarità opposta al nodo. | [teoria-02](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=2), [teoria-03](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=2) |
| 3 | 03 | Kirchhoff, nodi e anelli (anello vs maglia) | Supernodi e supermaglie; anello = maglia minimale. | [teoria-04](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=6) |
| 4 | 04 | PSE e linearità | Non vale per $P, Q$; controllati non si spengono. | [teoria-05](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=4) |
| 5 | 04 | Thévenin & Norton + controllati | Differenze duali; prova $V_p/I_p$; $Z_{th}$ anche negativa. | [teoria-06](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=2), [teoria-07](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=12) |
| 6 | 04 | Millman esteso e Reciprocità | $R$ in serie a $J$ ignorata; $M_{12}=M_{21}$ in [teoria-08](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-08-teorema-di-reciprocita.pdf#page=2). | [teoria-07](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=8) |
| 7 | 05 | Maxwell, Gauss, Ampère, correnti vorticose | Forma integrale; corrente di spostamento; laminazione nuclei. | [teoria-14](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-14-equazioni-di-maxwell.pdf#page=2), [teoria-15](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-15-correnti-vorticose.pdf#page=2) |
| 8 | 05 | Circuiti magnetici, $L/M$, pallini, T/$\Pi$ | Traferro $\mathcal{R}_\delta=\delta/(\mu_0 S)$; energia $\frac{1}{2}L_1 i_1^2+\frac{1}{2}L_2 i_2^2\pm M i_1 i_2$. | [teoria-12](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-12-circuito-magnetico-auto-mutua-induzione.pdf#page=2), [teoria-13](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-13-accoppiamenti-mutui.pdf#page=2) |
| 9 | 06 | Fasori, vettori rotanti, Ohm simbolica | Valori efficaci; derivata $\leftrightarrow j\omega$. | [teoria-17](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-17-grandezze-sinusoidali-parte-1.pdf#page=6), [teoria-19](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-19-circuito-regime-sinusoidale.pdf#page=2) |
| 10 | 07 | Risonanza serie/parallelo e filtri | Sovratensione $Q_0 V$, $f_1, f_2$ a $-3\text{ dB}$, banda $f_0/Q_0$. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=4) |
| 11 | 08 | Potenze AC ($p, P, Q, S, \bar{A}$), triangoli, max $P$ | $\bar{A}=\bar{V}\bar{I}^*$, $\sin\varphi=Q/S$, $\bar{Z}_L=\bar{Z}_{th}^*$. | [teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=11) |
| 12 | 08 | Boucherot, Rifasamento vs Risonanza | Riduzione $I$ e perdite $R_l I^2$; $C=P(\tan\varphi_1-\tan\varphi_2)/(\omega V^2)$. | [teoria-23](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=2), [teoria-24](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=2) |
| 13 | 09 | Fourier e potenze non sinusoidali | $V=\sqrt{V_0^2+\sum V_n^2}$; potenza deformante $D$. | [teoria-25](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-25-regime-periodico-non-sinusoidale.pdf#page=2) |
| 14 | 10 | Transitori RC/RL/RLC e Linee | $\tau=L/R_{th}$; 3 regimi RLC; linee aeree/coassiali. | [teoria-27](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-27-transitori.pdf#page=8), [teoria-28](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-28-linee-carichi-distribuiti.pdf#page=2) |
