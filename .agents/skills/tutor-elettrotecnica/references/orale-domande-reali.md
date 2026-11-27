# Banca Domande Reali & Trabocchetti Orale — `[1945]` Elettrotecnica

Raccolta delle **25 domande reali** d'esame, degli **8 trabocchetti secchi** del Prof. Bruno Azzerboni e delle tempistiche operative (fonti: testimonianze dirette colleghi + appelli ufficiali 2021–2026).

> **Promemoria Programma (SOLO MONOFASE / NO TRIFASE)**: Tutto l'elenco seguente riguarda esclusivamente circuiti monofase.

---

## 1. Durata & Modalità Pratiche (Verifica vs Fonti Ufficiali)

- **Durata scritta (`1h30 – 2h`)**: Né [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=3) né le intestazioni dei 44 PDF in `01) Materiale/Soluzioni/` fissano un minutaggio scritto; dall'esperienza diretta dei colleghi la prova dura **`1h30 – 2h`** (mai meno di 90 min). **Timer consigliato per le simulazioni**: **`90 min`** (margine prudenziale).
- **Durata orale (`5 – 20 min`)**: Parte spesso con un **argomento a scelta** (es. *Thévenin*), poi domande sui punti del tuo stesso compito scritto e 2–3 domande/trabocchetti rapidi su tutto il programma degli appunti.
- **Regole pratiche da intestazioni ufficiali**:
  - Consegnare il foglio con nome, cognome, matricola e corso di laurea; in caso di ritiro scrivere in alto `"RITIRATO"` ([soluzione-2024-02-01.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-02-01.pdf#page=1)).
  - Confermare se la prova orale si svolge il giorno successivo come indicato sul testo/avviso ([soluzione-2025-01-09.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-09.pdf#page=1)).
- **Orizzonte di studio**: `1 – 1.5 mesi` con esercizi quotidiani (**Millman + Thévenin + Kirchhoff + Potenze/Rifasamento**): dopo i primi esercizi lo schema risolutivo si ripete in modo sistematico.

---

## 2. Gli 8 Trabocchetti Secchi di Azzerboni

Domande brevi usate per distinguere chi ha capito i concetti fisici da chi ripete formule a memoria:

| # | Domanda trabocchetto del prof | Risposta secca attesa | Fonte ufficiale |
|---:|---|---|---|
| 1 | *Come identifico qualunque componente elettrico?* | Da **tensione e corrente** (la sua caratteristica $v\text{--}i$ ai morsetti). | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) |
| 2 | *Differenza tra circuito in serie e in parallelo?* | **L'uno è il duale dell'altro** (stessa $i$/somma $v$ vs stessa $v$/somma $i$). | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) |
| 3 | *Che potenza dissipa questo resistore?* *(isolato / circuito aperto)* | **Nulla, perché non passa corrente!** ($p = R i^2 = 0$). | [teoria-01](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2) |
| 4 | *Quando un sistema risuona?* | **"Da quali punti?"** — la risonanza dipende dalla coppia di morsetti (porta) considerata. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=2) |
| 5 | *A che frequenza risuona un sistema? / Qual è la $f_0$?* | **"La devo calcolare."** $f_0 = \frac{1}{2\pi\sqrt{LC}}$ vale **solo** per RLC serie (e parallelo puro), non in generale! | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=2) |
| 6 | *$I_0/\sqrt{2}$ è un valore efficace perché $I_0$ è un valore massimo?* | **No!** $I_0$ è *già* un valore efficace (il massimo valore efficace alla risonanza); diviso $\sqrt{2}$ resta un valore efficace. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=5) |
| 7 | *Quali sono le f.e.m. interne?* | Quelle ai morsetti dell'induttore/conduttore dovute a **auto e mutua induzione** ($-L\,di/dt \mp M\,di_2/dt$). | [teoria-12](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-12-circuito-magnetico-auto-mutua-induzione.pdf#page=2), [teoria-13](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-13-accoppiamenti-mutui.pdf#page=2) |
| 8 | *Angolo caratteristico dell'impedenza / sfasamento $\bar{V}\text{--}\bar{I}$ in $f_1, f_2$?* | **$\pm \frac{\pi}{4}$ ($\pm 45^\circ$)**, perché alle frequenze di taglio si ha $\|X\| = R$. | [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=5) |

---

## 3. Banca delle 25 Voci Reali all'Orale (21 Temi Distinti, Appunti Collega)

*(Nella lista originale di 25 righe alcune domande si ripetono come Potenza attiva, Thévenin e Rifasamento: qui sono raggruppate per area senza doppioni, con l'aggiunta della carica/scarica RC/RL dai vocali.)*

### Area A — Potenze AC, Boucherot & Rifasamento (10 domande su 25)
1. **Potenza attiva** ($P = VI\cos\varphi$): cos'è fisicamente e unità $[\text{W}]$ ([teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=11)).
2. **Potenza istantanea** ($p(t) = p_a(t) + p_r(t)$) e componente fluttuante ([teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=11)).
3. **Potenza reattiva** ($Q = VI\sin\varphi$, $[\text{var}]$): scambio energetico con $L$ e $C$ ([teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=12)).
4. **Potenza apparente** ($S = VI = \sqrt{P^2 + Q^2}$, $[\text{VA}]$) ([teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=14)).
5. **Potenza complessa fisicamente** ($\bar{A} = \bar{V}\bar{I}^* = P + jQ$): cosa rappresenta e perché il coniugato ([teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=15)).
6. **Fattore di potenza reattivo** ($\sin\varphi = Q/S$, vs $\cos\varphi$) ([teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=14)).
7. **Triangoli** (delle potenze, delle impedenze, delle tensioni) ([teoria-22](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=14)).
8. **Teorema di Boucherot** ($P_{\text{tot}} = \sum P_k$, $Q_{\text{tot}} = \sum Q_k$, quando vale $S_{\text{tot}} = \sum S_k$) ([teoria-23](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=2)).
9. **Cos'è il rifasamento? Cosa significa rifasare e a chi conviene rifasare?** (riduzione di $I$, perdite di linea $R_l I^2$, penali $\cos\varphi < 0.90$ — [teoria-24](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=2)).
10. **Differenza tra risonanza e rifasamento** + **domanda sul perché delle potenze del tuo scritto** (risonanza è condizione di $X_{\text{eq}}=0$ a una data $f_0$, rifasamento impone $Q_{\text{tot}}$ o $\cos\varphi_r$ ai morsetti del carico — [teoria-24](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=2), [teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=2)).

### Area B — Teoremi, Topologia & Bipoli (9 domande)
11. **Thévenin** (*ottimo argomento a scelta iniziale*) ([teoria-06](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=2)).
12. **Norton** ([teoria-06](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=5)).
13. **Differenze tra Thévenin e Norton** (equivalenza esterna, dualità serie/parallelo, generatori ideali) ([teoria-06](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=6)).
14. **Teorema di Millman** (anche esteso con generatori di corrente) ([teoria-07](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=8)).
15. **Leggi di Kirchhoff** (LKC e LKT) ([teoria-04](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=2)).
16. **Differenza fra anello e maglia** (anello = maglia che non racchiude altre maglie al suo interno) ([teoria-04](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=4)).
17. **Quando un bipolo è lineare** (principio di omogeneità e additività sulla caratteristica $v\text{--}i$) ([teoria-05](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=2)).
18. **Capacità del condensatore** ($C = q/v$, dipendenza geometrica $\varepsilon S/d$, energia $\frac{1}{2}Cv^2$) ([teoria-10](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-10-campo-elettrico-condensatori.pdf#page=2)).

### Area C — Risonanza, Filtri & Vettori Rotanti (3 domande + varianti transitori)
19. **Filtro passa-banda → frequenze di taglio** ($f_1, f_2$ a $-3\text{ dB}$ / $I_0/\sqrt{2}$, banda $B = f_2 - f_1 = f_0 / Q_0$) ([teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=5)).
20. **Sovratensione nella risonanza in serie** ($V_L = V_C = Q_0 V$ a $\omega_0$, fattore di merito $Q_0$) ([teoria-21](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=4)).
21. **Vettori rotanti** (rappresentazione di sinusoidi e passaggio ai fasori) ([teoria-17](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-17-grandezze-sinusoidali-parte-1.pdf#page=6)).
22. *(Da vocale collega, ricorrenti)* **Carica e scarica di condensatore (RC) e induttore (RL)** ([teoria-27](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-27-transitori.pdf#page=8)).
