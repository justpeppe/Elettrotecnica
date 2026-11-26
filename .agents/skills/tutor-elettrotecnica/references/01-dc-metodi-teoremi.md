# 01 — Reti DC, Bipoli, Metodi Sistematici e Teoremi delle Reti

Copre le sezioni 1–4 di [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2) (Introduzione, Resistori e Generatori, Grafi e Metodi Sistematici, Teoremi delle Reti).

---

## 1. Bipoli, Convenzioni, Serie/Parallelo e Generatori Indipendenti
- **Convenzioni**:
  - *Utilizzatore*: corrente entrante dal morsetto `+` di tensione ($p = v \cdot i > 0$ assorbita; $v = R i$ per resistore lineare).
  - *Generatore*: corrente uscente dal morsetto `+` ($p = v \cdot i > 0$ erogata). Vedi [Elettrotecnica - Sofia Gregorio.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=11) (pp. 11–14).
- **Serie e Parallelo di resistori**:
  - Serie: $R_{\text{eq}} = \sum R_k$, partitore di tensione $v_k = V \frac{R_k}{\sum R_i}$ ([Bipoli in Serie ed in Parallelo](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Bipoli-in-Serie-ed-in-Parallelo-10-Ottobre-2024.pdf#page=3), pp. 3–4).
  - Parallelo: $G_{\text{eq}} = \sum G_k$, partitore di corrente $i_k = I \frac{G_k}{\sum G_i}$ ([Bipoli in Serie ed in Parallelo](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Bipoli-in-Serie-ed-in-Parallelo-10-Ottobre-2024.pdf#page=5), pp. 5–6).
  - Trasformazioni Stella-Triangolo ($Y \leftrightarrow \Delta$): [Sofia Gregorio](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=25) (pp. 25–26).
- **Generatori indipendenti (ideali e reali)**:
  - Generatore reale di tensione ($E$ in serie a $R_i$) e di corrente ($J$ in parallelo a $R_i$), legge di Ohm generalizzata, collegamenti serie/parallelo e generatori prevalenti ([Generatori Indipendenti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Generatori-Indipendenti-di-Tensione-e-di-Corrente-03-Ottobre-2025.pdf#page=2), pp. 2–5, 17–23).
  - **Spostamento dei generatori**: un generatore ideale di tensione si sposta "a cavallo" di un nodo in rami adiacenti; un generatore ideale di corrente si sposta lungo una maglia chiusa ([Spostamento dei Generatori](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Spostamento-dei-generatori-19-Giugno-2023.pdf#page=2), pp. 2–6).

---

## 2. Kirchhoff, Regola del Taglio e Metodi Sistematici
- **Leggi di Kirchhoff e regola del taglio**: KCL ai nodi ($n-1$ indipendenti), KVL alle maglie ($l - n + 1$ indipendenti) e regola del taglio su superfici chiuse ([Metodi Risolutivi](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Metodi-Risolutivi-per-lAnalisi-delle-Reti-29-Giugno-2025.pdf#page=2), pp. 2–5).
- **Analisi Nodale (potenziali ai nodi)**:
  - Senza generatori di tensione (pp. 6–7) e con generatori di tensione / supernodo (pp. 8–12); scrittura diretta della matrice delle conduttanze $\mathbf{G}\mathbf{v} = \mathbf{i}$ ([Metodi Risolutivi](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Metodi-Risolutivi-per-lAnalisi-delle-Reti-29-Giugno-2025.pdf#page=19), p. 19).
- **Analisi agli Anelli (correnti di maglia)**:
  - Senza generatori di corrente (pp. 13–14) e con generatori di corrente / supermaglia (pp. 15–18); scrittura diretta $\mathbf{R}\mathbf{i}_m = \mathbf{e}$ ([Metodi Risolutivi](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Metodi-Risolutivi-per-lAnalisi-delle-Reti-29-Giugno-2025.pdf#page=20), p. 20).

---

## 3. Teoremi delle Reti Lineari
- **Principio di Sovrapposizione degli Effetti (PSE)**: valido per tensioni e correnti in reti lineari (MAI direttamente per le potenze!). Spegnimento: generatore indipendente di tensione $\to$ cortocircuito, generatore indipendente di corrente $\to$ circuito aperto ([Sistemi Lineari e PSE](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Sistemi-Lineari-e-Principio-di-Sovrapposizione-degli-Effetti-02-Luglio-2023.pdf#page=4), pp. 4–5).
- **Thévenin, Norton e Trasformazione Generatori**:
  - Thévenin: $V_{th} = V_{AB,0}$ (a vuoto), $R_{th}$ vista da $A$-$B$ a generatori indipendenti spenti ([Thévenin e Norton](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Principi-e-Teoremi-di-Thevenin-e-di-Norton-02-Luglio-2026.pdf#page=2), pp. 2–4).
  - Norton: $I_N = I_{cc}$ (cortocircuito tra $A$ e $B$), $R_N = R_{th}$, $V_{th} = R_{th} I_N$ ([Thévenin e Norton](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Principi-e-Teoremi-di-Thevenin-e-di-Norton-02-Luglio-2026.pdf#page=5), pp. 5–7).
  - Massimo trasferimento di potenza attiva in DC: $R_L = R_{th} \implies P_{L,\max} = \frac{V_{th}^2}{4 R_{th}}$.
- **Teorema di Millman** (rete binodale $A$-$B$):
  $$V_{AB} = \frac{\sum_k \frac{E_k}{R_k} + \sum_m J_m}{\sum_k \frac{1}{R_k}}$$
  - **Trappola classica d'esame**: eventuali resistori/impedenze **in serie a un generatore di corrente** NON entrano al denominatore e NON dividono $J_m$ al numeratore ([Generatori Indipendenti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Generatori-Indipendenti-di-Tensione-e-di-Corrente-03-Ottobre-2025.pdf#page=16), p. 16; confermato in [Elenco-Errori-Compiti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Elenco-Errori-Compiti_20231121.pdf#page=1), p. 1).
- **Teorema di Reciprocità**: per reti lineari passive reciproche (anche con accoppiamenti induttivi mutui), $M_{12} = M_{21}$ ([Teorema di Reciprocità](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Teorema-di-Reciprocita-26-Giugno-2023.pdf#page=2), pp. 2–4).

---

## 4. Verifica Rapida (`solve_circuit.py`)
- Analisi nodale DC completa: `python3 "03) Tools/solve_circuit.py" dc ...`
- Equivalenti e Millman: `python3 "03) Tools/solve_circuit.py" thevenin|norton|millman ...`
