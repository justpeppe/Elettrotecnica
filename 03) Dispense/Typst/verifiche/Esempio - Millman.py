"""Verifica di ogni numero di 'Esempio - Millman.typ'. Eseguire: python3 -B <questo file>."""
from fractions import Fraction as F

def millman(correnti, conduttanze):
    rm = 1 / sum(conduttanze)
    return sum(correnti) * rm, rm

# Esempio: E1=10 V R1=2, E2=4 V R2=4, solo R3=4
v, _ = millman([F(10, 2), F(4, 4), 0], [F(1, 2), F(1, 4), F(1, 4)])
assert v == 6 and (10 - v) / 2 + (4 - v) / 4 + (0 - v) / 4 == 0
# Controllo: E1=12 V R1=3, solo R2=6, J=1 A entrante in A
v, _ = millman([F(12, 3), 1], [F(1, 3), F(1, 6)])
assert v == 10
# Compito 20/09/2024: E1=10, I1=3.5, I2=1, R1=3, R2=4, R3=5, R4=1, R5=3, R6=7, R7=1
E1, I1, I2, R1, R2, R3, R5, R7 = 10, F(7, 2), 1, 3, 4, 5, 3, 1
e_ac, r_ac = millman([I2], [F(1, R3), F(1, R5)])          # R4 in serie a I2: fuori
e_cb, r_cb = millman([I1], [F(1, R2), F(1, R7)])
assert (e_ac, r_ac) == (F(15, 8), F(15, 8)) and (e_cb, r_cb) == (F(14, 5), F(4, 5))
I = (E1 + e_ac - e_cb) / (r_ac + r_cb + R1)
assert abs(float(E1 - R1 * I) - 5.20) < 0.01                 # V_AB della soluzione ufficiale
assert abs(float((-e_ac + r_ac * I) / R5) - 0.375) < 0.002     # I5 della soluzione ufficiale
assert 1 / (F(1, R3) + F(1, R5) + 1) == F(15, 23)         # R4=1 messa per errore
assert F(12 - 10, 3) + F(-10, 6) + 1 == 0                          # controllo KCL
print("OK: tutti i numeri della scheda tornano, V_AB =", round(float(E1 - R1 * I), 3))
