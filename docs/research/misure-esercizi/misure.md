# Misure oggettive — esercizi d'esame (solo monofase)

Fonte: `01) Materiale/Soluzioni/soluzione-<data>.pdf`, renderizzati a 80 dpi e letti pagina per pagina. Errata: `01) Materiale/Riferimenti/errata-compiti.pdf` (testo estratto).

Regole di conteggio:
- **Pag** = pagine di soluzione dell'esercizio (la traccia esclusa, le pagine bianche escluse).
- **Comp** = R + generatori (E, J, e(t), i(t)) + C/L + avvolgimenti. Esclusi tasti, voltmetri e la C di rifasamento incognita.
- **Nodi/Maglie** = contati da me sullo schema della traccia (nodi elettrici distinti, con i corti circuiti fusi). Maglie indipendenti = b − n + p (p = parti separate).
- **Schemi** = disegni intermedi (riduzioni, equivalenti, circuito magnetico, circuito fasoriale). La ricopia annotata della traccia (#0) è esclusa.
- **Eq** = righe di formula scritte (ogni equazione di un sistema conta 1).
- **Inc** = dimensione del sistema lineare più grande risolto (0 = nessun sistema, solo sostituzioni).
- **Indice di carico: passi = Schemi + Eq.**

## Es.1

| Data | Pag | Comp (dettaglio) | Nodi | Maglie | Schemi | Eq | Inc | Metodi | Errata | **Passi** |
|---|---|---|---|---|---|---|---|---|---|---|
| 2024-09-20 | 1 | 10 (7R, 1E, 2J) | 5 | 6 | 1 | 9 | 1 | R‖c.c. trascurata, Millman ×2, maglia, Ohm gen., potenze | no | **10** |
| 2023-02-01 | 1 | 8 (6R, 1E, 1J) | 5 | 4 | 4 | 7 | 1 | Thévenin, Millman ×2, parallelo | **sì** (R2→R5 nel #2) | **11** |
| 2025-11-25 | 2 | 12 (9R, 2E, 1J) | 6 | 7 | 4 | 11 | 1 | Norton, partitore I, R‖c.c., Millman ×2, maglia, passivazione, Ohm gen. | no | **15** |
| 2024-09-04 | 1 | 12 (8R, 2E, 1J, 1C) | 7 | 6 | 2 | 11 | 0 | C = c.a., R‖gen. prevalente, R‖c.c., serie/parallelo, partitore V, Ohm gen., energia C | no | **13** |
| 2025-02-06 | 4 | 16 (11R, 3E, 1J, 1L) | 11 | 6 | 4 | 25 | 1 | L = c.c., R in serie a J trascurata, serie/parallelo, stella→triangolo, Millman ×4, trasformazione J→E, maglia, partitore V, energia L | no | **29** |
| 2022-09-01 | 1 | 9 (6R, 2E, 1C) | 6 | 4 | 1 | 7 | 0 | transitorio RC, Thévenin, Millman (solo formule letterali, nessun numero) | no | **8** |
| 2025-09-09 | 5 | 12 (8R, 3E, 1C) + tasto | 10 | 4 | 4 | 21 | 0 | transitorio RC, C = c.a., Millman, serie/parallelo, serie di generatori reali, Req vista da C | no | **25** |

## Es.2

| Data | Pag | Comp (dettaglio) | Nodi | Maglie | Schemi | Eq | Inc | Metodi | Errata | **Passi** |
|---|---|---|---|---|---|---|---|---|---|---|
| 2023-07-04 | 1 | 9 (5R, 1e, 2L, 1C) | 5* | 5* | 1 | 14 | 1 | fasori, serie/parallelo Z, rifasamento totale, I efficace (formule letterali) | no | **15** |
| 2025-09-09 | 3 | 8 (3R, 2e, 2L, 1C) | 6 | 3 | 2 | 21 | 1 | fasori, Millman ×2, maglia, Ohm gen., potenza complessa | no | **23** |
| 2022-09-01 | 1 | 11 (4R, 2E, 1I, 3L accoppiate, 1C) + V | 10 (3 parti) | 4 | 1 | 14 | 3 | Millman, mutue con k, fasori, maglie (3), rifasamento, voltmetro (formule letterali) | no | **15** |
| 2025-06-04 | 2 | 9 (2R, 1E, 1L, 1C, 4 avv.) + V | 9 (3 parti) | 3 | 1 | 15 | 3 | mutue con k, fasori, maglie (3), potenza complessa (formule letterali) | no | **16** |
| 2025-05-06 | 5 | 8 (3R, 1e, 1L, 1C, 2 avv.) | 7 (2 parti) | 3 | 5 | 21 | 2 | riluttanze, α di ripartizione, L/M, fasori, parallelo, maglie (2), rifasamento parziale (formule letterali) | no | **26** |
| 2025-02-06 | 3 (+1 bianca) | 6 (3R, 1C, 2 avv.); e(t) e R0 nel testo ma non usati | 5 (2 parti) | 3 | 3 | 29 | 2 (+ biquadratica in ω) | riluttanze, accoppiamento perfetto, fasori, maglie (2), impedenza vista, risonanza, rifasamento | no | **32** |

\* 2023-07-04 Es.2: lo schema della traccia è poco nitido. Ho ricostruito la topologia dalla soluzione (Zp1 = R3‖R4, Zp2 = C1‖L2‖(R5+L1), carico = R2‖(Zp1+Zp2)).

## Osservazioni (non verificate col solver, non presenti nell'errata)
- 2025-02-06 Es.2: scrive S = πr² = 1.3×10³ m² (con r = 2 cm verrebbe circa 1.26×10⁻³ m²) e ottiene f0 = 3.04×10¹⁰ Hz. Il risultato numerico è sospetto.
- 2025-09-09 Es.2: refusi nelle formule (`R` al posto di `R1` in İ1; `İ1` al posto di `İ2` nella legge di Ohm su D-F).
- L'unica voce dell'errata che riguarda queste date è **1/02/2023, Es.1**.

## Ordine per indice (passi)
- Es.1: 2022-09-01 (8) < 2024-09-20 (10) < 2023-02-01 (11) < 2024-09-04 (13) < 2025-11-25 (15) < 2025-09-09 (25) < 2025-02-06 (29)
- Es.2: 2023-07-04 (15) = 2022-09-01 (15) < 2025-06-04 (16) < 2025-09-09 (23) < 2025-05-06 (26) < 2025-02-06 (32)

Prova visiva: `contact-sheet.png`. Riga 1: 2024-09-20 p.2, 2023-02-01 p.2, 2025-02-06 p.3. Riga 2: 2025-02-06 p.4, 2025-05-06 p.9, 2025-05-06 p.11.
