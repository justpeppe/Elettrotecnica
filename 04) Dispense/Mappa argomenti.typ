#import "_stile.typ": *

#show: dispensa-doc.with(
  title: "Mappa Argomenti — [1945] Elettrotecnica",
  short-title: "[1945] Elettrotecnica — Mappa Argomenti",
  subtitle: "Ing. Elettronica e Informatica (9 CFU, ING-IND/31) · Prof. B. Azzerboni & A. Giordano",
)

#attention(name: "Solo Monofase (No Trifase)")[
  I *sistemi trifase* (`Trifase_Cap-*`), *Sistemi Elettrici* e *Antincendio* *non* facevano parte del programma svolto nell'anno di corso dello studente e sono esclusi da questo repository. *All'esame il Prof. Azzerboni chiede esplicitamente se i sistemi trifase rientrano nel proprio piano di studi*: rispondere chiaramente che il proprio programma copre esclusivamente i circuiti *monofase* (cfr. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2")[report ELETTROTECNICA.pdf, p. 2]).
]

= 1. Analisi Empirica Pareto 80/20 delle Prove d'Esame (2021–2026)

L'analisi è stata eseguita programmaticamente su `.scratch/pdf_index.json` filtrando tutti i *44 PDF di prove scritte* presenti in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/")[01) Materiale/Soluzioni/] per il periodo *2021–2026* (escluso `errata-compiti.pdf` in `Riferimenti/`: 5 del 2021, 10 del 2022, 10 del 2023, 9 del 2024, 9 del 2025 e 1 del 2026; mappa completa in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/RELAZIONI.md")[RELAZIONI.md]). Di questi 44 file, *37 PDF* contengono testo estraibile e *7 PDF* sono scansioni solo-immagine (`soluzione-2021-06-30.pdf`, `soluzione-2023-06-20.pdf`, `soluzione-2023-07-04.pdf`, `soluzione-2024-01-17.pdf`, `soluzione-2023-01-17.pdf`, `soluzione-2023-05-11.pdf`, `soluzione-2025-06-18.pdf`).

#table(
  columns: (2.65fr, 0.95fr, 0.85fr, 0.85fr, 2.2fr),
  align: (left, center, center, center, left),
  hrule-top,
  table.header(
    [Archetipo d'Esame (2021–2026)],
    [Su 37 testo],
    [Su 44 tot.],
    [Fascia],
    [Focus Operativo & Strumenti],
  ),
  hrule-mid,
  [*Potenza AC / Boucherot / Rifasamento*], [*28/37* (75,7%)], [28/44 (63,6%)], [*Core 80%*], [Bilancio $P, Q, S$, $cos phi$, $C_"rif"$, max potenza (`solve_circuit.py rifasamento`)],
  [*Regime sinusoidale / Fasori (AC)*], [*27/37* (73,0%)], [27/44 (61,4%)], [*Core 80%*], [Impedenze $macron(Z)$, fasori, Millman/Thévenin AC (`solve_circuit.py ac`)],
  [*DC & Teoremi Reti* (Thévenin, Norton, Millman)], [*19/37* (51,4%)], [19/44 (43,2%)], [*Core 80%*], [Equivalente ai morsetti, $R_"eq"$, partitori (`dc`, `thevenin`, `norton`, `millman`)],
  [*Transitori 1°/2° ordine* (RC/RL/RLC)], [*17/37* (45,9%)], [17/44 (38,6%)], [*Core 80%*], [Condizioni $t = 0^- \/ 0^+$, $tau$, regime $t -> infinity$, Laplace (`transient`)],
  [*Mutui accoppiamenti / Trasformatore*], [*11/37* (29,7%)], [11/44 (25,0%)], [*Core 80%*], [Pallini mutui, equivalenti a T/$Pi$, riluttanze, trasformatore ideale],
  [Generatori controllati (VCVS/VCCS/CCVS/CCCS)], [3/37 (8,1%)], [3/44 (6,8%)], [Rifinitura], [Appelli 2025 (2025-01-23, 2025-11-25, 2025-09-09)],
  [Risonanza / Risposta in frequenza / Filtri], [1/37 (2,7%)], [1/44 (2,3%)], [Rifinitura], [Appello 2025-02-06; frequente all'orale (RLC, $Q$, banda)],
  [Regime periodico non sinusoidale / Fourier], [0/37 (0,0%)], [0/44 (0,0%)], [Orale], [Serie di Fourier, armoniche, potenza deformante (modulo 09)],
  [Linee elettriche / Carichi distribuiti], [0/37 (0,0%)], [0/44 (0,0%)], [Orale], [Linee aeree, cavo coassiale, carichi distribuiti (modulo 10)],
  hrule-bot,
)

#note(name: "Lettura Strategica 80/20 & Modalità d'Appello (2026/2027)")[
  I primi *5 archetipi* coprono quasi integralmente le prove scritte del 2021–2026 (con i *generatori controllati* ricomparsi in 3 appelli del 2025): padroneggiare nucleo 80% + controllati mette in sicurezza lo scritto (`>= 22/27`, soglia `15/30`), mentre Fourier e Linee completano l'orale (`-4/+4` sommato allo scritto). Strumenti rapidi in `04) Dispense/`: #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/Formulario%20monofase.pdf#page=1")[Formulario Monofase] e #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/01%20-%20Potenza%20AC%2C%20Boucherot%20e%20Rifasamento.pdf#page=1")[Dispensa 01: Potenza AC, Boucherot e Rifasamento].
  - *Strategia 2 Appelli*: *Appello 1 = 100% Scritto* (triade operativa *Millman + Thévenin + Kirchhoff* + *Potenze/Rifasamento*), *Appello 2 = 100% Orale*.
  - *Top 3 Domande Orali "Garantite"* (perimetro stretto sugli appunti): *(1) Potenze AC / Boucherot / Rifasamento*, *(2) Teorema di Millman*, *(3) Carica/scarica RC e RL* (vedi `orale-domande-reali.md` per i 25 quesiti e gli 8 trabocchetti secchi).
]

= 2. Checklist Programma Orale (10 Sezioni `report ELETTROTECNICA.pdf`)

Mappatura delle 10 sezioni ufficiali dei `Contenuti` (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2")[report ELETTROTECNICA.pdf, p. 2]) sui *30 PDF monofase* in `01) Materiale/Teoria/` (in ordine didattico `teoria-01..30`) e sui *3 PDF* in `01) Materiale/Appunti/`. Barrare `[x]` dopo l'esposizione orale senza appunti.

#table(
  columns: (0.45fr, 1.55fr, 3.0fr, 1.95fr, 0.55fr),
  align: (center, left, left, left, center),
  hrule-top,
  table.header(
    [Mod.],
    [Sezione Syllabus],
    [Fonti Canoniche (`01) Materiale/Teoria/`)],
    [Appunti & Esercizi],
    [Stato],
  ),
  hrule-mid,
  [*01*],
  [*Introduzione & Bipoli*\ Carica, $i$, $v$, $p$, convenzioni, serie/parallelo],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=1")[teoria-01: Bipoli in Serie e Parallelo (2024, 15 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=1")[Sofia Gregorio pp. 1–18]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/01_Concetti_Base_Bipoli/")[Esercizi 01: Concetti Base]
  ],
  [`[ ]`],

  [*02*],
  [*Resistori & Generatori*\ Ohm, Kirchhoff, taglio, partitori, $"Y" arrow.l.r Delta$, strumenti],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=1")[teoria-02: Generatori Indipendenti (2025, 24 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=1")[teoria-03: Spostamento Generatori (2023, 8 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=6")[Sofia Gregorio pp. 6–31]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/02_Circuiti_Resistivi_DC/")[Esercizi 02: Resistivi DC]
  ],
  [`[ ]`],

  [*03*],
  [*Grafi & Metodi Sistematici*\ Grafi, anelli/maglie (modificati), insiemi di taglio],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=1")[teoria-04: Metodi Risolutivi Analisi Reti (2025, 21 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=23")[Sofia Gregorio pp. 23–27]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/03_Analisi_Reti_Grafi/")[Esercizi 03: Reti & Grafi]
  ],
  [`[ ]`],

  [*04*],
  [*Teoremi delle Reti & Controllati*\ PSE, Thévenin, Norton, Millman, Reciprocità, VCVS/VCCS/CCVS/CCCS],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=1")[teoria-05: Sistemi Lineari & PSE (2023, 7 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=1")[teoria-06: Thévenin e Norton (2026, 8 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=1")[teoria-07: Generatori Controllati (2023, 23 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-08-teorema-di-reciprocita.pdf#page=1")[teoria-08: Reciprocità (2023, 5 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=28")[Sofia Gregorio pp. 28–49]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/04_Teoremi_Reti_Controllati/")[Esercizi 04: Teoremi & Controllati]
  ],
  [`[ ]`],

  [*05*],
  [*Condensatori, Induttori & Mutui*\ $C, L$, circuiti magnetici, $L\/M$, mutui T/$Pi$, Maxwell, Gauss, Ampère, correnti vorticose],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-09-teorema-di-gauss.pdf#page=1")[teoria-09: Gauss (6 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-10-campo-elettrico-condensatori.pdf#page=1")[teoria-10: Condensatori (12 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-11-teorema-di-ampere.pdf#page=1")[teoria-11: Ampère (5 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-12-circuito-magnetico-auto-mutua-induzione.pdf#page=1")[teoria-12: Magnetico & L/M (2026, 22 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-13-accoppiamenti-mutui.pdf#page=1")[teoria-13: Accoppiamenti Mutui (8 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-14-equazioni-di-maxwell.pdf#page=1")[teoria-14: Maxwell (9 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-15-correnti-vorticose.pdf#page=1")[teoria-15: Correnti Vorticose (10 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=50")[Sofia Gregorio pp. 50–67, 129–142]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/05_Condensatori_Induttori_Mutui/")[Esercizi 05: C, L & Mutui]
  ],
  [`[ ]`],

  [*06*],
  [*Regime Sinusoidale & Fasori*\ Complessi, fasori, $macron(Z)$, $macron(Y)$, legge di Ohm simbolica],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-16-numeri-complessi.pdf#page=1")[teoria-16: Numeri Complessi (3 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-17-grandezze-sinusoidali-parte-1.pdf#page=1")[teoria-17: Sinusoidali Pt. 1 (14 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-18-grandezze-sinusoidali-parte-2.pdf#page=1")[teoria-18: Sinusoidali Pt. 2 (19 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-19-circuito-regime-sinusoidale.pdf#page=1")[teoria-19: Regime Sinusoidale (2025, 14 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=86")[Sofia Gregorio pp. 86–109]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/06_Regime_Sinusoidale_Fasori/")[Esercizi 06: Fasori AC]
  ],
  [`[ ]`],

  [*07*],
  [*Analisi AC, Risonanza & Filtri*\ Stelle di impedenze, risonanza serie/parallelo, risposta in frequenza, filtri],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-20-parallelo-stelle-impedenze.pdf#page=1")[teoria-20: Parallelo Stelle Impedenze (2023, 7 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=1")[teoria-21: Risonanza (2024, 15 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Docsity.pdf#page=1")[Docsity (91 pp, integrazione)]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/07_Risposta_Frequenza_Risonanza_Filtri/")[Esercizi 07: Risonanza & Filtri]
  ],
  [`[ ]`],

  [*08*],
  [*Potenza AC, Boucherot & Rifasamento*\ $P, Q, S, dot(A)$, max potenza attiva, Boucherot, rifasamento monofase],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=1")[teoria-22: Energia e Potenza Monofase (2023, 22 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=1")[teoria-23: Boucherot (2025, 7 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=1")[teoria-24: Rifasamento Monofase (2025, 9 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=111")[Sofia Gregorio pp. 111–128]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/01%20-%20Potenza%20AC%2C%20Boucherot%20e%20Rifasamento.pdf#page=1")[Dispensa 01]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/08_Potenza_AC_Boucherot_Rifasamento/")[Esercizi 08: Potenza & Rifasamento]
  ],
  [`[ ]`],

  [*09*],
  [*Regime Periodico Non Sinusoidale*\ Serie di Fourier, armoniche, distorsione, potenze deformate],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-25-regime-periodico-non-sinusoidale.pdf#page=1")[teoria-25: Regime Periodico non Sinusoidale (2025, 11 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/09_Regime_Non_Sinusoidale_Fourier/")[Esercizi 09: Fourier]
  ],
  [`[ ]`],

  [*10*],
  [*Transitori, Laplace & Linee Elettriche*\ Eq. diff., RC/RL/RLC, Laplace, linee aeree/coassiali, carichi distribuiti],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-26-equazioni-differenziali.pdf#page=1")[teoria-26: Equazioni Differenziali (2023, 6 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-27-transitori.pdf#page=1")[teoria-27: Transitori (2023, 54 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-28-linee-carichi-distribuiti.pdf#page=1")[teoria-28: Linee Carichi Distribuiti (2024, 14 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-29-linee-aeree-parallele.pdf#page=1")[teoria-29: Linee Aeree Parallele (2023, 15 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-30-linee-cavo-coassiale.pdf#page=1")[teoria-30: Linee Cavo Coassiale (2023, 9 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=68")[Sofia Gregorio pp. 68–85] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Impianti%20elettrici.pdf#page=1")[Impianti (2 pp)]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/10_Transitori_Laplace_Linee/")[Esercizi 10: Transitori & Linee]
  ],
  [`[ ]`],
  hrule-bot,
)

= 3. Exam-Readiness Metrics & Registro Lacune

Per dichiararsi pronti alla prova scritta e orale (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=3")[report ELETTROTECNICA.pdf, p. 3]: scritto `0–27/30` con soglia `>= 15/30` + orale `-4 / +4` sommato allo scritto, lode `>= 30/30`), tracciare con continuità i 4 indicatori seguenti:

#table(
  columns: (2.2fr, 1.5fr, 1.0fr, 2.3fr),
  align: (left, center, center, left),
  hrule-top,
  table.header(
    [Metrica Exam-Readiness],
    [Target],
    [Attuale],
    [Come si verifica],
  ),
  hrule-mid,
  [*Copertura Archetipi Pareto 80/20*], [100% (5/5 core + controllati)], [Mappati], [Almeno 2 esercizi verificati per archetipo in `02) Esercizi svolti/`],
  [*Simulazioni Scritte Cronometrate (`90 min`)*], [`>= 5` prove, media `>= 22/27`], [`0 / 5`], [Tabella simulazioni in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md")[lacune.md] con `solve_circuit.py`],
  [*Checklist Programma Orale (10 Moduli)*], [`10 / 10` (100%)], [`0 / 10`], [Tabella Sezione 2 esposta ad alta voce senza appunti],
  [*Errori Ricorrenti Chiusi*], [0 lacune aperte pre-esame], [Inizializzato], [Log aggiornato dopo ogni correzione in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md")[lacune.md]],
  hrule-bot,
)

*Piano minimo consigliato di 5 simulazioni 2024–2026* (timer `90 min`, poi correzione con `solve_circuit.py` e log in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md")[lacune.md]):
1. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-04.pdf#page=1")[soluzione-2024-09-04.pdf] — regime AC/DC e potenze.
2. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-23.pdf#page=1")[soluzione-2025-01-23.pdf] — Norton + generatore controllato + regime AC.
3. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-02-06.pdf#page=1")[soluzione-2025-02-06.pdf] — risonanza / risposta in frequenza + AC.
4. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-09-09.pdf#page=1")[soluzione-2025-09-09.pdf] — controllati + potenze / transitorio.
5. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2026-07-09.pdf#page=1")[soluzione-2026-07-09.pdf] — appello più recente (Luglio 2026).

= 4. Avviso Critico — Errata nelle Soluzioni

#important(name: "Verificare Sempre gli Errata (errata-compiti.pdf)")[
  Alcune soluzioni ufficiali pubblicate in `compiti_update/` contengono refusi documentati dallo stesso Prof. Azzerboni in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[errata-compiti.pdf, p. 1]. Impatto diretto sugli appelli 2021–2026:
  - *30/06/2021 (Es. 1)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2021-06-30.pdf#page=1")[soluzione-2021-06-30.pdf]: $macron(Z)_(R_3 C_1) = R_3 slash (1 + j omega C R_3)$.
  - *15/11/2021 (Es. 1)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2021-11-15.pdf#page=1")[soluzione-2021-11-15.pdf]: $E_4 = E_1$.
  - *06/07/2022 (Es. 2)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2022-07-06.pdf#page=1")[soluzione-2022-07-06.pdf]: $dot(V)_(C D) = dot(I)_C macron(Z)_C$.
  - *22/11/2022 (Es. 2)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2022-11-22.pdf#page=1")[soluzione-2022-11-22.pdf]: $dot(E) = sqrt(2) slash 2 + j sqrt(2) slash 2$.
  - *01/02/2023 (Es. 1)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2023-02-01.pdf#page=1")[soluzione-2023-02-01.pdf]: nel circuito `#2` è scritta $R_2$ anziché $R_5$, quindi $R_p = R_5 || R$.
  - *11/05/2023 (Es. 1)*: costante di tempo $tau = L slash R_L$ (nella soluzione storica era scritto erroneamente $R slash L$).
  - *Nota storica (22/11/2018, Es. 2)*: in Millman le impedenze in serie a un generatore ideale di corrente ($R_2 + macron(Z)_C$) *vanno sempre trascurate* sia al numeratore sia al denominatore.
]
