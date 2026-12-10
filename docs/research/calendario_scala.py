"""Piano stretto per il primo appello: riempie i giorni in ordine con i minuti del modello.

Rieseguire: python3 -B docs/research/calendario_scala.py
Capienza scelta (10 dic 2026, da provare): sere 60 min, giorni liberi 3,5 h, 80% di tempo utile.
Leve applicate: orale preparato dopo lo scritto, 3 compiti a tempo invece di 5.
"""
import datetime as dt
import modello_ore as m

SERA, LIBERO = 60, 210
LIBERI = {"2026-12-24", "2026-12-31", "2027-01-01", "2027-01-06"}
FERMO = {"2026-12-25"}
INIZIO, FINE = dt.date(2026, 12, 11), dt.date(2027, 1, 13)   # scritto il 14 nel caso peggiore
RIPASSO = 30   # ogni domenica dal 20 dic, prima di tutto il resto


def capienza(d):
    if d.isoformat() in FERMO:
        return 0
    libero = d.weekday() >= 5 or d.isoformat() in LIBERI
    return (LIBERO if libero else SERA) * m.EFFICACIA


lavori = [(n, m.minuti_gradino(p, g, pr)) for n, p, g, pr in m.GRADINI]
lavori.append(("10 Tre compiti a tempo", 3 * (90 + 45)))

d, i, resto = INIZIO, 0, lavori[0][1]
print(f"{'gradino':28s} {'ore':>5s}  scadenza")
while d <= FINE and i < len(lavori):
    cap = capienza(d)
    if d.weekday() == 6 and d >= dt.date(2026, 12, 20):
        cap -= RIPASSO
    while cap > 0 and i < len(lavori):
        usa = min(cap, resto)
        cap -= usa
        resto -= usa
        if resto <= 1e-9:
            print(f"{lavori[i][0]:28s} {lavori[i][1]/60:5.1f}  {d.strftime('%a %d/%m')}")
            i += 1
            if i < len(lavori):
                resto = lavori[i][1]
    d += dt.timedelta(days=1)
if i < len(lavori):
    print(f"NON STA: manca {resto/60:.1f} h di '{lavori[i][0]}' e tutto il seguente")
else:
    margine = sum(capienza(x) for x in (d + dt.timedelta(k) for k in range((FINE - d).days + 1)))
    print(f"margine dopo l'ultimo gradino: {margine/60:.1f} h")
