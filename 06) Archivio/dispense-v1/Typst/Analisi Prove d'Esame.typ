#import "_stile.typ": *

#show: dispensa-doc.with(
  short-title: "Analisi Prove 2021–2026 · Strategia 3+3 Settimane",
  title: "Probabilità d'Esame, Raggruppamento per Blocchi e Mappa Appunti",
  subtitle: "Analisi statistica su 44 prove ufficiali di Elettrotecnica [1945] (Solo Monofase) — Prof. B. Azzerboni",
)

= 1. Come è Fatto Davvero lo Scritto (44 Prove 2021–2026)

Dall'analisi diretta di tutte le 44 prove ufficiali presenti nell'archivio soluzioni emerge una struttura quasi fissa: lo scritto vale da 0 a 27 punti su 30 (soglia minima 15/30) ed è composto da due esercizi principali.

#table(
  columns: (1.3fr, auto, auto, 1.1fr),
  table.header([Argomento / Meccanismo], [Prove], [Freq.], [Dove compare]),
  [Reti DC (Thévenin, Norton, Millman, Controllati)], [22 / 44], [50%], [Esercizio 1 (metà appelli)],
  [Transitori 1° ordine (RC / RL)], [20 / 44], [45%], [Esercizio 1 (l'altra metà)],
  [Rifasamento monofase (totale o parziale)], [25 / 44], [57%], [Esercizio 2 (più frequente)],
  [Nucleo magnetico con traferro], [19 / 44], [43%], [Esercizio 2 (con rifasamento)],
  [Mutui accoppiamenti (2 o 3 avvolgimenti)], [11 / 44], [25%], [Esercizio 2 (segni dai pallini)],
  [Strumenti ideali (voltmetro / amperometro)], [12 / 44], [27%], [Esercizio 2 (misure AC)],
  [Generatori controllati], [6 / 44], [14%], [Es. 1 (anche AC)],
  [Segnali seno e coseno misti], [6 / 44], [14%], [Es. 2 (fase +90 gradi)],
  [Risonanza (frequenza f0)], [1 / 44], [2%], [Raro scritto, frequente orale],
)

#attenzione-box("La regola 95% dell'Esercizio 1")[
  Sommando Reti DC (50%) e Transitori del 1° ordine RC/RL (45%), il 95% degli Esercizi 1 ruota attorno a questi due soli blocchi. Inoltre i transitori RC/RL usano esattamente Thévenin per calcolare la resistenza equivalente dopo la commutazione: ha quindi molto più senso studiarli subito dopo le reti DC invece che a fine dicembre.
]

= 2. Metodologia: Perché Raggruppare in 5 Blocchi d'Esame

Studiare i 30 PDF in ordine numerico lineare allontana gli argomenti ad altissima probabilità (come transitori, rifasamento e nuclei magnetici) fino alle vacanze di Natale. Il criterio corretto di raggruppamento è riunire insieme i PDF che servono a risolvere un intero esercizio d'esame.

1. Blocco 01 — Reti DC Complete (sottoblocchi 01.1–01.4, teoria-01..07): copre da solo il 50% dell'Esercizio 1 e fornisce le basi obbligatorie per tutto il corso.
2. Blocco 02 — Transitori 1° Ordine RC/RL (sottoblocco 02.1, teoria-26 e teoria-27 parte 1): copre l'altro 45% dell'Esercizio 1 sfruttando subito Thévenin appena studiato.
3. Blocco 03 — Regime Sinusoidale, Potenza e Rifasamento (sottoblocchi 03.1–03.3, teoria-16..20 e 22..24): costruisce l'ossatura dell'Esercizio 2 (57% con rifasamento).
4. Blocco 04 — Nuclei Magnetici e Mutui Accoppiamenti (sottoblocchi 04.1–04.2, teoria-08, 12, 13, 15): copre oltre il 65% delle configurazioni fisiche dell'Esercizio 2.
5. Blocco 05 — Moduli per Orale e Casi Rari (sottoblocchi 05.1–05.2, Maxwell, Risonanza, RLC/Laplace, Fourier e Linee): si chiude dopo aver messo al sicuro lo scritto.

= 3. Strategia in Due Fasi (3 Settimane Pre-Natale + 3 Post-Natale)

== Fase 1 (Lun 30 Nov – Dom 20 Dic): Copertura densa di tutto lo scritto
- Settimana 1 (30 Nov – 6 Dic): Blocco 01 (Reti DC complete, 01.1–01.4).
- Settimana 2 (7 – 13 Dic): Blocco 02 (Transitori RC/RL, 02.1) + avvio Blocco 03 (Fasori e Regime Sinusoidale, 03.1–03.2).
- Settimana 3 (14 – 20 Dic): chiusura Blocco 03 (Potenza AC e Rifasamento, 03.3) + Blocco 04 (Nuclei magnetici e Mutui, 04.1–04.2).

#analogia-box("Cosa ottieni arrivando così al 20 Dicembre")[
  Arrivi a Natale avendo già visto teoria ed esercizi di tutto ciò che copre oltre l'85% dello scritto (DC, Transitori RC/RL, AC, Rifasamento, Nuclei e Mutui). Le tre settimane successive servono a fare esercizi misti e simulazioni complete.
]

== Fase 2 (21 Dic – ~10 Gen): Chiusura orale, esercizi misti e simulazioni
- Settimana 4 (21 – 27 Dic): Blocco 05.1 (Maxwell e Risonanza) + primi esercizi misti sotto feste senza sovraccaricare.
- Settimana 5 (28 Dic – 3 Gen): chiusura orale (Blocco 05.2: RLC/Laplace, Fourier e Linee) + esercizi misti Es. 1 + Es. 2 su tracce reali.
- Settimana 6 (4 – 10 Gen): simulazioni intere cronometrate da 90 minuti e ripasso orale a voce alta sui 4 punti critici.

= 4. Mappa degli Appunti Integrativi (Sofia Gregorio e Docsity)

Oltre ai 30 PDF ufficiali del docente, l'archivio contiene due raccolte di appunti divise per blocco in `01) Materiale/Appunti/Divisi/`.

#table(
  columns: (auto, 1fr, auto, auto),
  table.header([Blocco], [Argomenti coperti], [Sofia Gregorio (172 pp.)], [Docsity (91 pp.)]),
  [Blocco 01], [Bipoli, Generatori, Nodi, Anelli, Thévenin, Controllati], [pp. 1–49], [pp. 2–31, 79–91],
  [Blocco 02], [Transitori 1° ordine RC e RL], [pp. 68–85], [pp. 68–72],
  [Blocco 03], [Fasori, Regime Sinusoidale, Potenza AC, Rifasamento], [pp. 86–128], [pp. 32–43],
  [Blocco 04], [Circuiti magnetici, Mutui accoppiamenti, Trasformatore], [pp. 50–67, 129–142], [pp. 72, 80],
  [Blocco 05], [Fourier, Risonanza, Laplace, Linee], [—], [pp. 37–40, 44–46],
)

#attenzione-box("Pagine da escludere in Docsity (Solo Monofase)")[
  Il file Docsity contiene anche lezioni fuori programma per questo esame: escludi sempre le pagine 47–67 (sistemi trifase, Teorema di Aron, motore asincrono) e le pagine 73–78 (impianti e posa cavi).
]
