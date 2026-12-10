"""Modello deterministico delle ore di studio (10 dic 2026).

Ogni parametro ha la sua fonte. Rieseguire: python3 -B docs/research/modello_ore.py
Fonti: docs/research/2026-12-10-tempi-e-ordine-di-studio.md, docs/research/misure-esercizi/misure.md
"""
import datetime as dt

# --- Parametri -----------------------------------------------------------
MIN_PAGINA = 15        # misura dello studente: 3-4 pp in 45 min -> 11-15 min/pag, si prende il caso lento
MIN_PASSO_ESAME = 90 / 61   # 2025-02-06: 29+32 passi risolti in 90 min = velocita' minima richiesta all'esame
RAPPORTO_NOVIZIO = 4   # novizio/esperto ~4x (citato di seconda mano: unverified) -> da solo
MIN_PASSO_DA_SOLO = MIN_PASSO_ESAME * RAPPORTO_NOVIZIO   # ~5.9 min/passo
MIN_PASSO_GUIDATO = 4  # leggere la soluzione + rifarla: ipotesi, tra velocita' d'esame e da solo (unverified)
CORREZIONE = 0.25      # +25% per correggere e annotare la lacuna (ipotesi, unverified)
EFFICACIA = 24 / 30    # Biwer 2023: 24 min di studio + 6 di pausa
SFORO = 1.64           # Buehler 1994: tempi reali = 1.64 x previsti (media)

# --- Gradini: (nome, pagine, passi guidato, passi prova) ------------------
# passi = schemi intermedi + equazioni della soluzione ufficiale (misure.md)
# pagine gradini 1-2: dispense in archivio; 3-9: scheda di 6 pp (caso lungo)
GRADINI = [
    ("1 Ridurre un circuito",      10,  8, 10),  # 01.2 pp.5-8,16-18 + 01.3 pp.3-5; guidato: esempi (stima); prova 2024-09-20
    ("2 Thevenin e Norton",         5, 11, 15),  # 01.4 pp.13-17; 2023-02-01; 2025-11-25
    ("3 Energia C e L",             6, 13, 29),  # 2024-09-04; 2025-02-06 Es1
    ("4 Tasto che scatta",          6,  8, 25),  # 2022-09-01 Es1; 2025-09-09 Es1
    ("5 Fasori",                    6, 10, 10),  # esercizi della scheda (unverified)
    ("6 Circuiti in alternata",     6, 10, 12),  # scheda (unverified); 2025-09-09 Es2 meta'
    ("7 Potenze e rifasamento",     6, 15, 11),  # 2023-07-04; 2025-09-09 Es2 resto
    ("8 Mutui accoppiamenti",       6, 15, 16),  # 2022-09-01 Es2; 2025-06-04
    ("9 Nucleo magnetico",          6, 26, 32),  # 2025-05-06; 2025-02-06 Es2
]
EXTRA = [("10 Cinque compiti a tempo", 5 * (90 + 45)), ("11 Orale", 180), ("Ripasso del weekend", 5 * 30)]


def minuti_gradino(pag, guid, prova):
    lettura = pag * MIN_PAGINA
    esercizi = guid * MIN_PASSO_GUIDATO + prova * MIN_PASSO_DA_SOLO
    return lettura + esercizi * (1 + CORREZIONE)


def disponibili(ore_libere, inizio=dt.date(2026, 12, 11), fine=dt.date(2027, 1, 15)):
    liberi = {"2026-12-12", "2026-12-13", "2026-12-19", "2026-12-20", "2026-12-24", "2026-12-26",
              "2026-12-27", "2026-12-31", "2027-01-01", "2027-01-02", "2027-01-03", "2027-01-06",
              "2027-01-09", "2027-01-10"}
    tot, d = 0.0, inizio
    while d <= fine:
        if d.isoformat() == "2026-12-25":
            pass
        elif d.isoformat() in liberi or d.weekday() >= 5:
            tot += ore_libere * 60 * EFFICACIA
        else:
            tot += 45 * EFFICACIA
        d += dt.timedelta(days=1)
    return tot


if __name__ == "__main__":
    print(f"velocita' d'esame {MIN_PASSO_ESAME:.2f} min/passo; da solo {MIN_PASSO_DA_SOLO:.2f}; guidato {MIN_PASSO_GUIDATO}")
    tot = 0
    for nome, p, g, pr in GRADINI:
        m = minuti_gradino(p, g, pr)
        tot += m
        print(f"{nome:28s} {m/60:5.1f} h")
    for nome, m in EXTRA:
        tot += m
        print(f"{nome:28s} {m/60:5.1f} h")
    print(f"{'TOTALE (stima centrale)':28s} {tot/60:5.1f} h")
    print(f"{'TOTALE x1.64 (pessimista)':28s} {tot*SFORO/60:5.1f} h")
    for h in (2, 3):
        print(f"disponibili fino al 15 gen, giorni liberi da {h} h: {disponibili(h)/60:5.1f} h effettive")
    g17 = sum(minuti_gradino(*x[1:]) for x in GRADINI[:7]) + 3 * 135 + 150
    print(f"scenario B (gradini 1-7, 3 compiti): {g17/60:.1f} h, pessimista {g17*SFORO/60:.1f} h")
    for fine in (dt.date(2027, 1, 28), dt.date(2027, 2, 16)):
        print(f"disponibili fino al {fine} (3 h): {disponibili(3, fine=fine)/60:.1f} h")
