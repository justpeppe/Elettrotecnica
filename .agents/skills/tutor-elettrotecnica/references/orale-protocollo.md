# Protocollo Esame Orale — `[1945]` Elettrotecnica (Prof. Bruno Azzerboni & Anna Giordano)

Guida operativa per preparare e simulare la prova orale obbligatoria del corso `[1945]` Elettrotecnica (UniME, A.A. 2026/2027).

> **Regola di Valutazione 2026/2027**: Scritto valutato su `0–30` con **massimo `27/30`** e **soglia di ammissione `15/30`**. L'orale assegna un punteggio da **`-4` a `+4`** che si **somma** al voto dello scritto (non fa media; lode riservata a `>= 30/30`).

> **Promemoria Programma (SOLO MONOFASE / NO TRIFASE)**: All'esame il Prof. Azzerboni chiede esplicitamente se i sistemi trifase rientrano nel piano di studi. Il programma corrente è **esclusivamente monofase**: sono **esclusi** `Trifase_Cap-*`, Sistemi Elettrici e Antincendio.

> **Strategia in 2 Appelli & Top 3 Domande "Garantite"**:
> - **Scritto prima, Orale dopo**: lo scoglio principale è lo **scritto** (una volta superato, Azzerboni tende a far passare l'orale salvo scena muta). Se disponibile, sfrutta 2 appelli separati: **Appello 1 = 100% Scritto** (drill intensivo su **Millman + Thévenin + Kirchhoff + Potenze/Rifasamento**), **Appello 2 = 100% Orale** (iniziando comunque a sfogliare la teoria prima).
> - **Perimetro orale**: il docente chiede *solo ed esclusivamente* ciò che è negli appunti/teoria del corso, ma potenzialmente tutto ciò che vi compare.
> - **Top 3 domande ad altissima probabilità**: (1) **Potenze in regime sinusoidale / Boucherot / Rifasamento** (*domanda garantita* — righe 11–12 sotto), (2) **Teorema di Millman** (anche in DC — riga 6), (3) **Carica e scarica del condensatore (RC) e dell'induttore (RL)** (riga 14).
> - **Banca domande reali & trabocchetti**: vedi [orale-domande-reali.md](orale-domande-reali.md) (25 voci reali d'esame + 8 trabocchetti secchi di Azzerboni + timer `1h30–2h`).

---

## 1. Struttura Canonica a 5 Passi (per ogni domanda orale)

Ogni risposta orale va impostata come una dimostrazione tecnica sintetica e completa, articolata in **5 passi fissi** (~5–7 minuti a domanda):

1. **Enunciato & Convenzioni**:
   - Formula l'enunciato esatto del teorema/legge e dichiara subito le convenzioni adottate (utilizzatore o generatore, versi di correnti e tensioni, pallini dei mutui accoppiamenti, notazione fasoriale $\bar{V}, \bar{I}$ con valori efficaci).
2. **Ipotesi di Validità**:
   - Esplicita le condizioni necessarie (es. rete lineare e tempo-invariante, regime sinusoidale isofrequenziale, assenza di saturazione magnetica, continuità delle variabili di stato in assenza di impulsi).
3. **Derivazione / Dimostrazione Essenziale**:
   - Scrivi le equazioni di partenza (LKC/LKT, equazioni costitutive, leggi di Maxwell/Ampère/Gauss) e svolgi i passaggi algebrici/differenziali chiave **senza salti logici** fino alla formula conclusiva.
4. **Significato Fisico & Unità di Misura**:
   - Interpreta fisicamente il risultato (scambio energetico, verso dei flussi, riduzione della corrente di linea, dissipazione Joule) ed esplicita sempre le unità SI ($[\text{V}], [\text{A}], [\Omega], [\text{S}], [\text{W}], [\text{var}], [\text{VA}], [\text{H}], [\text{F}], [\text{Wb}], [\text{s}]$).
5. **Controdomande Tipiche / Casi Limite**:
   - Anticipa le varianti che il docente pone per testare la comprensione reale (es. presenza di generatori controllati in Thévenin, $S_{\text{tot}} \ne \sum S_k$ in Boucherot, rami con generatori ideali di corrente in Millman, carico con stesso $\cos\varphi$ ma segno opposto di $\varphi$, comportamento per $\omega \to 0$ e $\omega \to \infty$).

---

## 2. Regola Anti-Tema & Fedeltà alle Fonti

- **Divieto di discorsi generici ("temi")**: Il docente valuta rigore formale, padronanza delle ipotesi e capacità di scrivere equazioni coerenti con lo schema. Evita preamboli qualitativi privi di simboli e convenzioni.
- **Notazione ufficiale**: Usa esclusivamente definizioni, simboli e convenzioni di `01) Materiale/Teoria/teoria-01..30` (es. $\bar{A} = \bar{V}\bar{I}^* = P + jQ$, fasori a valore efficace, $Q_L > 0$ e $Q_C < 0$, $\tau_{RL} = L/R_{th}$).
- **Simulazione attiva (`effortful retrieval`)**: Durante il ripasso orale in chat, il tutor pone la domanda + una controdomanda mirata e attende lo schema di risposta dello studente prima di mostrare la traccia completa a 5 passi, aggiornando poi `02) Esercizi svolti/lacune.md`.

---

## 3. Domande Orali ad Alta Frequenza (10 Moduli Monofase)

| # | Mod. | Domanda Orale Canonica | Punti Chiave & Controdomanda Tipica | Fonte Ufficiale (`01) Materiale/Teoria/`) |
|---:|:---:|---|---|---|
| 1 | 01 | Convenzione utilizzatore/generatore, bipoli lineari e trasformazioni $\Delta \leftrightarrow Y$ | Segno di $p=vi$; equivalenza esterna; caso equilibrato $Z_\Delta = 3 Z_Y$. | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) (p. 2) |
| 2 | 02 | Generatori ideali/reali, trasformazione $E\text{–}R \leftrightarrow J\text{–}R$ e spostamento generatori | Condizione di equivalenza esterna; perché non si pongono due $E$ diversi in parallelo. | [teoria-02](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=2) (p. 2), [teoria-03](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=2) (p. 2) |
| 3 | 03 | Leggi di Kirchhoff, analisi nodale e analisi agli anelli (con/senza generatori duali) | Supernodi e supermaglie; scelta del metodo con meno equazioni. | [teoria-04](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=6) (pp. 6–13) |
| 4 | 04 | Principio di Sovrapposizione degli Effetti (PSE) e linearità | Perché non vale per $P$ e $Q$; i generatori controllati non si spengono. | [teoria-05](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=4) (p. 4) |
| 5 | 04 | Teoremi di Thévenin e Norton (DC/AC) e calcolo di $Z_{th}$ con generatori controllati | Dimostrazione via PSE; generatore di prova $V_p/I_p$; $Z_{th}$ anche negativa con controllati. | [teoria-06](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=2) (pp. 2–6), [teoria-07](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=12) (p. 12) |
| 6 | 04 | Teorema di Millman (esteso) e Teorema di Reciprocità | $R$ in serie a $J$ ignorata in Millman; reciprocità per accoppiamenti induttivi ($M_{12}=M_{21}$). | [teoria-07](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=8) (p. 8), [teoria-08](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-08-teorema-di-reciprocita.pdf#page=2) (p. 2) |
| 7 | 05 | Equazioni di Maxwell, Teoremi di Gauss e Ampère, correnti vorticose | Forma integrale/differenziale; corrente di spostamento; laminazione dei nuclei. | [teoria-09](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-09-teorema-di-gauss.pdf#page=2) (p. 2), [teoria-11](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-11-teorema-di-ampere.pdf#page=2) (p. 2), [teoria-14](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-14-equazioni-di-maxwell.pdf#page=2) (p. 2), [teoria-15](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-15-correnti-vorticose.pdf#page=2) (p. 2) |
| 8 | 05 | Circuito magnetico, auto/mutua induzione ($L, M$), regola dei pallini e circuito equivalente a T/$\Pi$ | Traferro $\mathcal{R}_\delta=\delta/(\mu_0 S)$; energia $W_M = \frac{1}{2}L_1 i_1^2 + \frac{1}{2}L_2 i_2^2 \pm M i_1 i_2$; $k \le 1$. | [teoria-12](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-12-circuito-magnetico-auto-mutua-induzione.pdf#page=2) (pp. 2–16), [teoria-13](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-13-accoppiamenti-mutui.pdf#page=2) (pp. 2–5) |
| 9 | 06 | Metodo simbolico (fasori), valore efficace e leggi di Ohm/Kirchhoff in AC | Corrispondenza biunivoca a $\omega$ fissa; derivata $\leftrightarrow j\omega$; fasori non applicabili a frequenze diverse. | [teoria-17](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-17-grandezze-sinusoidali-parte-1.pdf#page=2) (p. 2), [teoria-18](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-18-grandezze-sinusoidali-parte-2.pdf#page=11) (p. 11), [teoria-19](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-19-circuito-regime-sinusoidale.pdf#page=2) (p. 2) |
| 10 | 07 | Risonanza serie e parallelo ($f_0, Q_0, B$) e filtri del secondo ordine | Sovratensione serie vs sovracorrente parallelo; dualità $Z \leftrightarrow Y$; selettività. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=2) (pp. 2–12) |
| 11 | 08 | Potenza istantanea, attiva $P$, reattiva $Q$, apparente $S$, potenza complessa $\bar{A}$ e massimo trasferimento | Perché compare $\bar{I}^*$; adattamento coniugato $\bar{Z}_L = \bar{Z}_{th}^*$ e rendimento $50\%$. | [teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=11) (pp. 11–20) |
| 12 | 08 | Teorema di Boucherot e Rifasamento monofase (totale/parziale) | $S_{\text{tot}} = \sum S_k$ solo a uguale angolo $\varphi$; vantaggi in linea (riduzione $I$ e perdite $R_{\text{linea}}I^2$); $C = P(\tan\varphi_1 - \tan\varphi_2)/(\omega V^2)$. | [teoria-23](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=2) (pp. 2–6), [teoria-24](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=2) (pp. 2–8) |
| 13 | 09 | Regime periodico non sinusoidale: serie di Fourier, valore efficace e potenze | PSE armonica per armonica; $V = \sqrt{V_0^2 + \sum V_n^2}$; potenza deformante $D$ e $\lambda = P/S$. | [teoria-25](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-25-regime-periodico-non-sinusoidale.pdf#page=2) (pp. 2–9) |
| 14 | 10 | Transitori del 1° (RC/RL) e 2° ordine (RLC), continuità di $v_C, i_L$ e linee elettriche | Risposta naturale + forzata; $\tau$ su rete per $t>0$; 3 regimi RLC ($\alpha$ vs $\omega_0$); c.d.t. in linea e parametri $L, C$ bifilare/coassiale. | [teoria-27](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-27-transitori.pdf#page=8) (pp. 8–24), [teoria-28](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-28-linee-carichi-distribuiti.pdf#page=2) (p. 2) |
