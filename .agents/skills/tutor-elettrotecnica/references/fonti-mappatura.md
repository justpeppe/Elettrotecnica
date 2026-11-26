# Mappatura delle Fonti Canoniche, Errata e Strumenti CLI

Guida operativa per consultare, citare e verificare le fonti ufficiali di `[1945] ELETTROTECNICA` (UniME, Prof. Bruno Azzerboni).

> **Nota di Programma (SOLO MONOFASE / NO TRIFASE)**: Il programma d'esame dello studente copre esclusivamente sistemi **monofase**. I 7 fascicoli `Trifase_Cap-*`, Sistemi Elettrici e Antincendio del portale docente sono esclusi (all'esame il Prof. Azzerboni chiede esplicitamente se il trifase rientra nel proprio piano di studi).

---

## 1. Le 4 Categorie di Fonti in `01) Materiale/`

1. **`01) Materiale/Teoria/` (30 PDF monofase ufficiali del Prof. Azzerboni)**:
   - Fonte primaria per definizioni, convenzioni, dimostrazioni e formule. Ogni dispensa include un `Sommario` dettagliato nell'ultima pagina.
   - Esempio citazione discorsiva: *"Come dimostrato a [pagina 4 di Principi e Teoremi di Thévenin e di Norton](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/Principi-e-Teoremi-di-Thevenin-e-di-Norton-02-Luglio-2026.pdf#page=4)..."*
2. **`01) Materiale/Appunti/` (3 PDF)**:
   - [Elettrotecnica - Sofia Gregorio.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=1) (172 pp): appunti completi di lezioni ed esercitazioni; indice analitico in [Argomenti.md](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/Argomenti.md).
   - [Elettrotecnica - Docsity.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Docsity.pdf#page=1) (91 pp) e [Impianti elettrici.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Impianti%20elettrici.pdf#page=1) (2 pp): integrazioni secondarie.
3. **`01) Materiale/Riferimenti/`**:
   - [report ELETTROTECNICA.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=1) (3 pp): scheda ufficiale 9 CFU, 10 sezioni di `Contenuti` (p. 2) e modalità scritto+orale (p. 3).
   - [Argomenti.md](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/Argomenti.md) e [appelli_2025_2026.md](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/appelli_2025_2026.md).
4. **`01) Materiale/Tracce/` (45 PDF, appelli 2021–2026 + errata)**:
   - Tracce e soluzioni ufficiali da `compiti_update/` (`--since 2021`). Usare sempre [Elenco-Errori-Compiti_20231121.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Elenco-Errori-Compiti_20231121.pdf#page=1) prima di confrontare soluzioni storiche.

---

## 2. Riepilogo Ufficiale `Elenco-Errori-Compiti_20231121.pdf`

Errori noti nelle soluzioni ufficiali del portale ([Elenco-Errori-Compiti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Elenco-Errori-Compiti_20231121.pdf#page=1), p. 1):

| Appello | Es. | Correzione ufficiale del docente |
|---|---:|---|
| 18/01/2018 | 2 | $\dot{E}_1 = 2\ \text{V}$; $\dot{I}_1 = (\frac{\sqrt{2}}{2} + j\frac{\sqrt{2}}{2})\ \text{A}$ |
| 22/11/2018 | 2 | A p. 4, $R_2$ e $\bar{Z}_C$ in serie al generatore di corrente $\dot{I}$ vanno trascurate in Millman ($\dot{E}_M$): non compaiono al denominatore come $\frac{1}{R_2 + \bar{Z}_C}$ né dividono $\dot{I}$ al numeratore |
| 08/01/2019 | 1 | A p. 3, $R_4$ e $R_{S2}$ sono in parallelo, non in serie |
| 21/01/2019 | 2 | A p. 3 la formula tagliata al bordo è $\dot{E}_{M21} = -j\omega M_{21}\dot{I}_2$ |
| 20/02/2019 | 1 | Invertite le condizioni per il calcolo di $v_C(0)$ e $v_C(\infty)$ |
| 21/05/2019 | 2 | Coefficiente di ripartizione del flusso: $\alpha_{31} = \frac{\mathcal{R}_\ell}{\mathcal{R}_\ell + 2\mathcal{R}_{2\ell} + \mathcal{R}_\ell} = \frac{1}{6}$ |
| 30/06/2021 | 1 | $\bar{Z}_{R_3 C_1} = \frac{R_3}{1 + j\omega C R_3}$ (vedi [1-Compito-30062021.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/1-Compito-30062021.pdf#page=1)) |
| 15/11/2021 | 1 | $E_4 = E_1$ (vedi [4-Compito-15112021.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/4-Compito-15112021.pdf#page=1)) |
| 06/07/2022 | 2 | $\dot{V}_{CD} = \dot{I}_C \bar{Z}_C$ (vedi [Compito20220706-1.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Compito20220706-1.pdf#page=1)) |
| 22/11/2022 | 2 | $\dot{E} = \frac{\sqrt{2}}{2} + j\frac{\sqrt{2}}{2}$ (vedi [Compito-22112022.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Compito-22112022.pdf#page=1)) |
| 01/02/2023 | 1 | Nel circuito #2 è scritta $R_2$ invece di $R_5$: quindi $R_p = R_5 \parallel R$ (vedi [Compito01022023.pdf](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Tracce/Compito01022023.pdf#page=1)) |
| 11/05/2023 | 1 | Costante di tempo $\tau = L/R_L$ (nella soluzione era scritto erroneamente $R/L$) |

---

## 3. Regole Link e Strumenti CLI (`03) Tools/`)

- **Codifica obbligatoria**: ogni URL `file://` punta a `/Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/...` con `%28` e `%29` codificati e `#page=N` con `1 <= N <= N_max`.
- **Ricerca testuale**: `python3 "03) Tools/search_materiale.py" "<query>"` o `--read "<pdf>" <pag>` o `--inventory`.
- **Ispezione visiva (`crop-first`)**: `python3 "03) Tools/render_page.py" "<pdf>" <pag> --grid`, poi `--crop x0,y0,x1,y1 --pad 0.05` + `read_file`.
- **Verifica matematica (`verify-math`)**: `python3 "03) Tools/solve_circuit.py" {dc,ac,thevenin,norton,millman,rifasamento,transient} ...`.
- **Controllo link/HTML/Typst**: `python3 "03) Tools/check_links.py"` (`--dispensa` / `--master`).
