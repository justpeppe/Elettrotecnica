"""Piano stretto per il primo appello: riempie i blocchi del calendario in ordine con i minuti del modello.

Rieseguire: python3 -B docs/research/calendario_scala.py [--blocchi]
Capienza (10 dic 2026, da provare): sere 21:00-22:00, giorni liberi 09:30-11:15 e 15:30-17:15,
80% di tempo utile (24' studio + 6' pausa). Leve: orale dopo lo scritto, 3 compiti a tempo invece di 5.
Vincoli dal calendario reale (controllati da Muse il 10 dic, 6 gen corretto dallo studente: libero):
25 dic fermo, 27 dic pomeriggio occupato, domenica dal 20 dic 09:30-10:00 ripasso.
"""
import datetime as dt
import sys

import modello_ore as m

LIBERI = {"2026-12-24", "2026-12-31", "2027-01-01", "2027-01-06"}
FERMO = {"2026-12-25"}
SOLO_MATTINA = {"2026-12-27"}
INIZIO, FINE = dt.date(2026, 12, 11), dt.date(2027, 1, 13)   # scritto il 14 nel caso peggiore


def blocchi(d):
    """Blocchi di studio del giorno: (inizio, fine, minuti seduti)."""
    if d.isoformat() in FERMO:
        return []
    if not (d.weekday() >= 5 or d.isoformat() in LIBERI):
        return [("21:00", "22:00", 60)]
    mattina = ("10:00", "11:15", 75) if d.weekday() == 6 and d >= dt.date(2026, 12, 20) else ("09:30", "11:15", 105)
    return [mattina] if d.isoformat() in SOLO_MATTINA else [mattina, ("15:30", "17:15", 105)]


lavori = [(n, m.minuti_gradino(p, g, pr)) for n, p, g, pr in m.GRADINI]
lavori.append(("10 Tre compiti a tempo", 3 * (90 + 45)))

elenco, fine_gradino = [], {}
d, i, resto = INIZIO, 0, lavori[0][1]
while d <= FINE:
    for inizio, fine, minuti in blocchi(d):
        cap, nomi = minuti * m.EFFICACIA, []
        while cap > 1e-9 and i < len(lavori):
            usa = min(cap, resto)
            cap, resto = cap - usa, resto - usa
            nomi.append(lavori[i][0])
            if resto <= 1e-9:
                fine_gradino[lavori[i][0]] = d
                i += 1
                resto = lavori[i][1] if i < len(lavori) else 0
        elenco.append((d, inizio, fine, nomi or ["margine"]))
    d += dt.timedelta(days=1)

for n, minuti in lavori:
    data = fine_gradino.get(n)
    print(f"{n:28s} {minuti/60:5.1f} h  {data.strftime('%a %d/%m') if data else 'NON STA'}")
margine = sum(mi for g, _, _, nomi in elenco if nomi == ["margine"] for *_, mi in blocchi(g)[:1]) * m.EFFICACIA
print(f"blocchi di margine dopo l'ultimo gradino: {sum(1 for *_, n in elenco if n == ['margine'])}")
if "--blocchi" in sys.argv:
    for g, a, b, nomi in elenco:
        print(f"{g.strftime('%a %d/%m')} {a}-{b}  " + " → ".join(dict.fromkeys(x.split()[0] for x in nomi)))
