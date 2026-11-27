#set page(
  paper: "a4",
  margin: (top: 1.6cm, bottom: 1.6cm, left: 1.5cm, right: 1.5cm),
  header: [
    #set text(size: 8pt, fill: luma(100))
    #grid(
      columns: (1fr, auto),
      [[1945] ELETTROTECNICA — Mappa Master degli Argomenti & Analisi Pareto 80/20],
      [UniME · Prof. Bruno Azzerboni · Solo Monofase],
    )
    #line(length: 100%, stroke: 0.4pt + luma(180))
  ],
  footer: [
    #line(length: 100%, stroke: 0.4pt + luma(180))
    #set text(size: 8pt, fill: luma(100))
    #grid(
      columns: (1fr, auto),
      [Fonti ufficiali: `01) Materiale/` (30 PDF Teoria, 3 PDF Appunti, 44 Tracce 2021–2026 + Errata)],
      context [Pagina #counter(page).display("1 / 1", both: true)],
    )
  ],
)

#set text(font: ("New Computer Modern", "Helvetica Neue", "Arial"), size: 9.2pt, lang: "it")
#set par(justify: true, leading: 0.58em)
#set heading(numbering: "1.")

#let navy = rgb("#16324F")
#let accent = rgb("#1D5B79")
#let warn-bg = rgb("#FFF4E5")
#let warn-border = rgb("#C65D07")
#let info-bg = rgb("#EEF5FA")
#let info-border = rgb("#1D5B79")
#let err-bg = rgb("#FDECEC")
#let err-border = rgb("#B42318")

#let callout(title, bg, border, body) = block(
  width: 100%,
  fill: bg,
  stroke: (left: 3pt + border, rest: 0.5pt + border.lighten(55%)),
  inset: 8pt,
  radius: 3pt,
  breakable: false,
)[
  #text(weight: "bold", fill: border, size: 9.5pt)[#title]
  #v(3pt)
  #body
]

#align(center)[
  #text(size: 16pt, weight: "bold", fill: navy)[
    Mappa Master degli Argomenti — `[1945]` ELETTROTECNICA
  ]
  #v(2pt)
  #text(size: 9.8pt, fill: luma(70))[
    Università degli Studi di Messina · Ingegneria Elettronica e Informatica (9 CFU, ING-IND/31) · Prof. Bruno Azzerboni & Anna Giordano
  ]
]

#v(6pt)

#callout(
  "AVVISO PROGRAMMA D'ESAME — SOLO MONOFASE (NO TRIFASE)",
  warn-bg,
  warn-border,
  [
    I *sistemi trifase* (`Trifase_Cap-*`), *Sistemi Elettrici* e *Antincendio* *non* facevano parte del programma svolto nell'anno di corso dello studente e sono esclusi da questo repository. *All'esame il Prof. Azzerboni chiede esplicitamente se i sistemi trifase rientrano nel proprio piano di studi*: rispondere chiaramente che il proprio programma copre esclusivamente i circuiti *monofase* (cfr. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2")[report ELETTROTECNICA.pdf, p. 2]).
  ],
)

#v(4pt)

= Analisi Empirica Pareto 80/20 delle Tracce d'Esame (2021–2026)

L'analisi è stata eseguita programmaticamente su `.scratch/pdf_index.json` filtrando tutti i *44 PDF di prove scritte* presenti in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/")[01) Materiale/Soluzioni/] per il periodo *2021–2026* (escluso `errata-compiti.pdf` in `Riferimenti/`: 5 del 2021, 10 del 2022, 10 del 2023, 9 del 2024, 9 del 2025 e 1 del 2026; mappa completa traccia-per-traccia in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/RELAZIONI.md")[RELAZIONI.md]). Di questi 44 file, *37 PDF* contengono testo estraibile con `pdftotext` e *7 PDF* sono scansioni solo-immagine (`soluzione-2021-06-30.pdf`, `soluzione-2023-06-20.pdf`, `soluzione-2023-07-04.pdf`, `soluzione-2024-01-17.pdf`, `soluzione-2023-01-17.pdf`, `soluzione-2023-05-11.pdf`, `soluzione-2025-06-18.pdf`, da ispezionare visivamente con `render_page.py --crop`). Poiché ogni compito include in genere 2–3 esercizi, le percentuali non sono mutuamente esclusive.

#v(3pt)

#table(
  columns: (2.7fr, 0.95fr, 0.85fr, 0.85fr, 2.15fr),
  inset: 5pt,
  align: (left, center, center, center, left),
  fill: (_, y) => if y == 0 { navy } else if calc.odd(y) { luma(246) } else { white },
  stroke: 0.4pt + luma(195),
  table.header(
    text(fill: white, weight: "bold")[Archetipo d'Esame (2021–2026)],
    text(fill: white, weight: "bold")[Su 37 testo],
    text(fill: white, weight: "bold")[Su 44 tot.],
    text(fill: white, weight: "bold")[Fascia],
    text(fill: white, weight: "bold")[Focus Operativo & Strumenti],
  ),
  [*Potenza AC / Boucherot / Rifasamento monofase*], [*28/37* (75,7%)], [28/44 (63,6%)], [*Core 80%*], [Bilancio $P, Q, S$, $cos phi$, $C_"rif"$, max potenza (`solve_circuit.py rifasamento`)],
  [*Regime sinusoidale / Fasori (AC)*], [*27/37* (73,0%)], [27/44 (61,4%)], [*Core 80%*], [Impedenze $macron(Z)$, fasori, Millman/Thévenin AC (`solve_circuit.py ac`)],
  [*DC & Teoremi Reti* (Thévenin, Norton, Millman, PSE, Nodi/Anelli)], [*19/37* (51,4%)], [19/44 (43,2%)], [*Core 80%*], [Equivalente ai morsetti, $R_"eq"$, partitori (`dc`, `thevenin`, `norton`, `millman`)],
  [*Transitori 1°/2° ordine* (RC/RL/RLC & Laplace)], [*17/37* (45,9%)], [17/44 (38,6%)], [*Core 80%*], [Condizioni $t = 0^- \/ 0^+$, $tau$, regime $t -> infinity$, Laplace (`solve_circuit.py transient`)],
  [*Mutui accoppiamenti / Trasformatore / Magnetismo*], [*11/37* (29,7%)], [11/44 (25,0%)], [*Core 80%*], [Pallini mutui, equivalenti a T/$Pi$, riluttanze, trasformatore ideale],
  [Generatori controllati (VCVS/VCCS/CCVS/CCCS)], [3/37 (8,1%)], [3/44 (6,8%)], [Rifinitura], [Appelli 2025 (`soluzione-2025-01-23`, `soluzione-2025-11-25`, `soluzione-2025-09-09`)],
  [Risonanza / Risposta in frequenza / Filtri], [1/37 (2,7%)], [1/44 (2,3%)], [Rifinitura], [Presente in `soluzione-2025-02-06.pdf`; frequente all'orale (RLC, $Q$, banda)],
  [Regime periodico non sinusoidale / Fourier], [0/37 (0,0%)], [0/44 (0,0%)], [Orale], [Serie di Fourier, armoniche, potenza deformante (modulo 09)],
  [Linee elettriche / Carichi distribuiti], [0/37 (0,0%)], [0/44 (0,0%)], [Orale], [Linee aeree, cavo coassiale, carichi distribuiti e diramati (modulo 10)],
)

#v(4pt)

#callout(
  "Lettura Strategica 80/20",
  info-bg,
  info-border,
  [
    I primi *5 archetipi* (Potenza AC/Boucherot/Rifasamento, Fasori AC, DC/Teoremi, Transitori RC/RL/RLC e Mutui/Trasformatore) coprono quasi integralmente le prove scritte del 2021–2026. Nel 2025 sono ricomparsi i *generatori controllati* (3 appelli) e la *risonanza* (1 appello): padroneggiare il nucleo 80% + i controllati mette in sicurezza lo scritto (`>= 22/27`, soglia `15/30`), mentre Fourier e Linee completano il programma per l'orale (`-4/+4` sommato allo scritto). Strumenti rapidi in `04) Dispense/`: #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/Formulario_Monofase_Cheatsheet.pdf#page=1")[Formulario Monofase (2 pp.)] e Golden Template #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/01_Potenza_AC_Boucherot_e_Rifasamento.pdf#page=1")[01: Potenza AC, Boucherot e Rifasamento].
    - *Strategia 2 Appelli (Scritto → Orale)*: lo scoglio reale è lo *scritto* (passato lo scritto, l'orale scorre salvo scena muta); punta su *Appello 1 = 100% Scritto* (triade operativa *Millman + Thévenin + Kirchhoff* + *Potenze/Rifasamento*) e *Appello 2 = 100% Orale* (sfogliando comunque la teoria in anticipo).
    - *Top 3 Domande Orali "Garantite"* (perimetro: solo ciò che è negli appunti): *(1) Potenze in regime sinusoidale / Boucherot / Rifasamento*, *(2) Teorema di Millman*, *(3) Carica e scarica di condensatore (RC) e induttore (RL)*.
  ],
)

#v(6pt)

= Checklist Programma Orale (10 Sezioni `report ELETTROTECNICA.pdf`)

Mappatura completa delle 10 sezioni ufficiali dei `Contenuti` (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=2")[report ELETTROTECNICA.pdf, p. 2]) sui *30 PDF monofase* in `01) Materiale/Teoria/` e sui *3 PDF* in `01) Materiale/Appunti/`. Barrare `[x]` man mano che ogni modulo è stato studiato ed esposto oralmente senza appunti.

#v(3pt)

#table(
  columns: (0.45fr, 1.55fr, 3.0fr, 1.95fr, 0.55fr),
  inset: 4.5pt,
  align: (center, left, left, left, center),
  fill: (_, y) => if y == 0 { navy } else if calc.odd(y) { luma(246) } else { white },
  stroke: 0.4pt + luma(195),
  table.header(
    text(fill: white, weight: "bold")[Mod.],
    text(fill: white, weight: "bold")[Sezione Syllabus],
    text(fill: white, weight: "bold")[Fonti Canoniche (`01) Materiale/Teoria/`)],
    text(fill: white, weight: "bold")[Appunti & Esercizi],
    text(fill: white, weight: "bold")[Stato],
  ),
  [*01*],
  [*Introduzione & Bipoli*\ Carica, $i$, $v$, $p$, convenzioni, serie/parallelo],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=1")[Bipoli in Serie e Parallelo (2024, 15 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=1")[Sofia Gregorio pp. 1–18]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/01_Concetti_Base_Bipoli/")[Esercizi 01: Concetti Base]
  ],
  [`[ ]`],

  [*02*],
  [*Resistori & Generatori*\ Ohm, Kirchhoff, taglio, partitori, $"Y" arrow.l.r Delta$, strumenti],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=1")[Generatori Indipendenti (2025, 24 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=1")[Spostamento Generatori (2023, 8 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=6")[Sofia Gregorio pp. 6–31]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/02_Circuiti_Resistivi_DC/")[Esercizi 02: Resistivi DC]
  ],
  [`[ ]`],

  [*03*],
  [*Grafi & Metodi Sistematici*\ Grafi, anelli/maglie (modificati), insiemi di taglio],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=1")[Metodi Risolutivi Analisi Reti (2025, 21 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=23")[Sofia Gregorio pp. 23–27]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/03_Analisi_Reti_Grafi/")[Esercizi 03: Reti & Grafi]
  ],
  [`[ ]`],

  [*04*],
  [*Teoremi delle Reti & Controllati*\ PSE, Thévenin, Norton, Millman, Reciprocità, VCVS/VCCS/CCVS/CCCS],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-05-sistemi-lineari-sovrapposizione.pdf#page=1")[Sistemi Lineari & PSE (2023, 7 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-06-thevenin-norton.pdf#page=1")[Thévenin e Norton (2026, 8 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-07-generatori-controllati.pdf#page=1")[Generatori Controllati (2023, 23 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-08-teorema-di-reciprocita.pdf#page=1")[Teorema di Reciprocità (2023, 5 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=28")[Sofia Gregorio pp. 28–49]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/04_Teoremi_Reti_Controllati/")[Esercizi 04: Teoremi & Controllati]
  ],
  [`[ ]`],

  [*05*],
  [*Condensatori, Induttori & Mutui*\ $C, L$, circuiti magnetici, $L\/M$, mutui T/$Pi$, Maxwell, Gauss, Ampère, correnti vorticose],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-10-campo-elettrico-condensatori.pdf#page=1")[Campo Elettrico e Condensatori (2023, 12 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-12-circuito-magnetico-auto-mutua-induzione.pdf#page=1")[Circuito Magnetico e L/M (2026, 22 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-13-accoppiamenti-mutui.pdf#page=1")[Accoppiamenti Mutui (2023, 8 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-09-teorema-di-gauss.pdf#page=1")[Gauss (6 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-11-teorema-di-ampere.pdf#page=1")[Ampère (5 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-14-equazioni-di-maxwell.pdf#page=1")[Maxwell (9 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-15-correnti-vorticose.pdf#page=1")[Correnti Vorticose (10 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=50")[Sofia Gregorio pp. 50–67, 129–142]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/05_Condensatori_Induttori_Mutui/")[Esercizi 05: C, L & Mutui]
  ],
  [`[ ]`],

  [*06*],
  [*Regime Sinusoidale & Fasori*\ Complessi, fasori, $macron(Z)$, $macron(Y)$, legge di Ohm simbolica],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-16-numeri-complessi.pdf#page=1")[Numeri Complessi (3 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-17-grandezze-sinusoidali-parte-1.pdf#page=1")[Grandezze Sinusoidali Pt. 1 (14 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-18-grandezze-sinusoidali-parte-2.pdf#page=1")[Grandezze Sinusoidali Pt. 2 (19 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-19-circuito-regime-sinusoidale.pdf#page=1")[Circuito in Regime Sinusoidale (2025, 14 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=86")[Sofia Gregorio pp. 86–109]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/06_Regime_Sinusoidale_Fasori/")[Esercizi 06: Fasori AC]
  ],
  [`[ ]`],

  [*07*],
  [*Analisi AC, Risonanza & Filtri*\ Stelle di impedenze, risonanza serie/parallelo, risposta in frequenza, filtri],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-20-parallelo-stelle-impedenze.pdf#page=1")[Parallelo fra Stelle di Impedenze (2023, 7 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-21-risonanza.pdf#page=1")[Risonanza (2024, 15 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Docsity.pdf#page=1")[Docsity (91 pp, integrazione)]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/07_Risposta_Frequenza_Risonanza_Filtri/")[Esercizi 07: Risonanza & Filtri]
  ],
  [`[ ]`],

  [*08*],
  [*Potenza AC, Boucherot & Rifasamento*\ $P, Q, S, dot(A)$, max potenza attiva, Boucherot, rifasamento monofase],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-22-energia-potenza-monofase.pdf#page=1")[Energia e Potenza Monofase (2023, 22 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-23-teorema-di-boucherot.pdf#page=1")[Teorema di Boucherot (2025, 7 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-24-rifasamento-monofase.pdf#page=1")[Rifasamento Monofase (2025, 9 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=111")[Sofia Gregorio pp. 111–128]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/04%29%20Dispense/01_Potenza_AC_Boucherot_e_Rifasamento.pdf#page=1")[Dispensa 01 (5 pp. chiuse)]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/08_Potenza_AC_Boucherot_Rifasamento/")[Esercizi 08: Potenza & Rifasamento]
  ],
  [`[ ]`],

  [*09*],
  [*Regime Periodico Non Sinusoidale*\ Serie di Fourier, armoniche, distorsione, potenze deformate],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-25-regime-periodico-non-sinusoidale.pdf#page=1")[Regime Periodico non Sinusoidale (2025, 11 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/09_Regime_Non_Sinusoidale_Fourier/")[Esercizi 09: Fourier]
  ],
  [`[ ]`],

  [*10*],
  [*Transitori, Laplace & Linee Elettriche*\ Eq. diff., RC/RL/RLC, Laplace, linee aeree/coassiali, carichi distribuiti],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-26-equazioni-differenziali.pdf#page=1")[Equazioni Differenziali (2023, 6 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-27-transitori.pdf#page=1")[Transitori (2023, 54 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-29-linee-aeree-parallele.pdf#page=1")[Linee Aeree Parallele (2023, 15 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-30-linee-cavo-coassiale.pdf#page=1")[Linee Cavo Coassiale (2023, 9 pp)] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-28-linee-carichi-distribuiti.pdf#page=1")[Linee Carichi Distribuiti (2024, 14 pp)]
  ],
  [
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=68")[Sofia Gregorio pp. 68–85] ·
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Impianti%20elettrici.pdf#page=1")[Impianti (2 pp)]\
    #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/10_Transitori_Laplace_Linee/")[Esercizi 10: Transitori & Linee]
  ],
  [`[ ]`],
)

#v(6pt)

= Exam-Readiness Metrics & Registro Lacune

Per dichiararsi pronti alla prova scritta e orale (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/report%20ELETTROTECNICA.pdf#page=3")[report ELETTROTECNICA.pdf, p. 3]: scritto `0–27/30` con soglia `>= 15/30` + orale `-4 / +4` sommato allo scritto, lode `>= 30/30`), tracciare con continuità i 4 indicatori seguenti:

#v(3pt)

#table(
  columns: (2.2fr, 1.5fr, 1.0fr, 2.3fr),
  inset: 5.5pt,
  align: (left, center, center, left),
  fill: (_, y) => if y == 0 { navy } else if calc.odd(y) { luma(246) } else { white },
  stroke: 0.4pt + luma(195),
  table.header(
    text(fill: white, weight: "bold")[Metrica Exam-Readiness],
    text(fill: white, weight: "bold")[Target],
    text(fill: white, weight: "bold")[Attuale],
    text(fill: white, weight: "bold")[Come si verifica],
  ),
  [*Copertura Archetipi Pareto 80/20*], [100% (5/5 core + controllati)], [Mappati], [Almeno 2 esercizi svolti e verificati per archetipo in `02) Esercizi svolti/`],
  [*Simulazioni Scritte Cronometrate (2024–2026)*], [`>= 5` prove, media `>= 22/27`], [`0 / 5`], [Tabella simulazioni in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md")[lacune.md] con `solve_circuit.py`],
  [*Checklist Programma Orale (10 Moduli)*], [`10 / 10` (100%)], [`0 / 10`], [Tabella Sezione 2 esposta ad alta voce senza appunti],
  [*Errori Ricorrenti Chiusi*], [0 lacune aperte pre-esame], [Inizializzato], [Log aggiornato dopo ogni correzione `/30` in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md")[lacune.md]],
)

#v(6pt)

*Piano minimo consigliato di 5 simulazioni 2024–2026* (da svolgere a tempo, poi correggere con `solve_circuit.py` e registrare in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/02%29%20Esercizi%20svolti/lacune.md")[02) Esercizi svolti/lacune.md]):
1. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2024-09-04.pdf#page=1")[soluzione-2024-09-04.pdf] — regime AC/DC e potenze.
2. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-01-23.pdf#page=1")[soluzione-2025-01-23.pdf] — Norton + generatore controllato + regime AC.
3. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-02-06.pdf#page=1")[soluzione-2025-02-06.pdf] — risonanza / risposta in frequenza + AC.
4. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2025-09-09.pdf#page=1")[soluzione-2025-09-09.pdf] — controllati + potenze / transitorio.
5. #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2026-07-09.pdf#page=1")[soluzione-2026-07-09.pdf] — appello più recente (Luglio 2026).

#v(8pt)

= Avviso Critico — Errata Ufficiali nelle Soluzioni (`errata-compiti.pdf`)

#callout(
  "VERIFICARE SEMPRE GLI ERRATA PRIMA DI CONFRONTARE UNA SOLUZIONE DEL PORTALE",
  err-bg,
  err-border,
  [
    Alcune soluzioni ufficiali pubblicate in `compiti_update/` contengono refusi documentati dallo stesso Prof. Azzerboni in #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/errata-compiti.pdf#page=1")[errata-compiti.pdf, p. 1]. Gli errori che impattano direttamente gli appelli 2021–2026 scaricati nel repository sono:
    - *30/06/2021 (Es. 1)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2021-06-30.pdf#page=1")[soluzione-2021-06-30.pdf]: $macron(Z)_(R_3 C_1) = R_3 / (1 + j omega C R_3)$.
    - *15/11/2021 (Es. 1)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2021-11-15.pdf#page=1")[soluzione-2021-11-15.pdf]: $E_4 = E_1$.
    - *06/07/2022 (Es. 2)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2022-07-06.pdf#page=1")[soluzione-2022-07-06.pdf]: $dot(V)_(C D) = dot(I)_C macron(Z)_C$.
    - *22/11/2022 (Es. 2)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2022-11-22.pdf#page=1")[soluzione-2022-11-22.pdf]: $dot(E) = sqrt(2)/2 + j sqrt(2)/2$.
    - *01/02/2023 (Es. 1)* — #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Soluzioni/soluzione-2023-02-01.pdf#page=1")[soluzione-2023-02-01.pdf]: nel circuito `#2` è scritta $R_2$ anziché $R_5$, quindi $R_p = R_5 || R$.
    - *11/05/2023 (Es. 1)*: costante di tempo $tau = L / R_L$ (nella soluzione storica era scritto erroneamente $R / L$).
    - *Nota storica (22/11/2018, Es. 2)*: in Millman le impedenze in serie a un generatore ideale di corrente ($R_2 + macron(Z)_C$) *vanno sempre trascurate* sia al numeratore sia al denominatore.
  ],
)
