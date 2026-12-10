# Piano di Studi a Scala — `[1945]` Elettrotecnica

> Esame: **sabato 16 gennaio 2027**. Solo monofase. Rivisto il `10 Dic 2026`.
> Si parte dal compito e si va all'indietro: studi solo quello che serve per fare quel tipo di esercizio, un gradino alla volta.
> Metodo e ritmo: [`metodo-di-studio.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/metodo-di-studio.md). Errori: [`lacune.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/lacune.md). Quale compito contiene cosa: [`mappa-fonti-per-componente.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Riferimenti/mappa-fonti-per-componente.md).

---

## 1. Cosa può uscire (43 compiti 2021–2026, guardati uno per uno)

**Esercizio 1: quasi sempre un circuito in corrente continua.**

| Tipo | Compiti | Gradino |
|---|---:|---|
| Tasto che scatta, condensatore o induttore | 19 | 4 |
| Energia in condensatore o induttore | 15 | 3 |
| Solo resistenze (Thévenin, Norton, correnti) | 7 | 1 e 2 |
| Corrente alternata | 2 | 6 |

**Esercizio 2** (c'è in 41 compiti): **quasi sempre corrente alternata con due circuiti legati da un magnete.**

| Tipo | Compiti | Gradino |
|---|---:|---|
| Nucleo magnetico | 25 | 9 |
| Mutui accoppiamenti (`k12`, pallini) | 12 | 8 |
| Alternata semplice | 3 | 6 e 7 |
| Continua | 1 | 1 |

La domanda più frequente dell'Esercizio 2 è il **rifasamento** (25 compiti su 41), gradino 7.

---

## 2. La scala

| # | Alla fine sai... | Ore | Scadenza | Esercizio guidato | Prova | Fatto |
|---|---|---:|---|---|---|---|
| 1 | ridurre un circuito: serie, parallelo, Kirchhoff, Millman | 4,4 | **dom 13 dic** | esempi `01.1`, `01.2`, `01.3` | Es. 1 del 20/09/2024 | `[ ]` |
| 2 | usare Thévenin e Norton | 4,0 | **mer 16 dic** | Es. 1 del 01/02/2023 | Es. 1 del 25/11/2025 | `[ ]` |
| 3 | trovare l'energia in un condensatore e in un induttore | 6,1 | **dom 20 dic** | Es. 1 del 04/09/2024 | Es. 1 del 06/02/2025 | `[ ]` |
| 4 | risolvere il tasto che scatta | 5,2 | **gio 24 dic** | Es. 1 del 01/09/2022 | Es. 1 del 09/09/2025 | `[ ]` |
| 5 | scrivere una sinusoide come fasore | 3,6 | **sab 26 dic** | nella scheda | conversioni nella scheda | `[ ]` |
| 6 | trovare le correnti in un circuito in alternata (anche voltmetro e amperometro ideali) | 3,8 | **gio 31 dic** | nella scheda | Es. 2 del 09/09/2025, solo le correnti | `[ ]` |
| 7 | calcolare le potenze e rifasare | 4,1 | **ven 1 gen** | Es. 2 del 04/07/2023 | Es. 2 del 09/09/2025, le potenze | `[ ]` |
| 8 | risolvere i mutui accoppiamenti | 4,7 | **dom 3 gen** | Es. 2 del 01/09/2022 | Es. 2 del 04/06/2025 | `[ ]` |
| 9 | risolvere un nucleo magnetico (anche traferro e risonanza) | 7,6 | **sab 9 gen** | Es. 2 del 06/05/2025 | Es. 2 del 06/02/2025 | `[ ]` |
| 10 | fare un compito intero in 90 minuti | 6,8 | **mer 13 gen** | | 3 compiti (sotto) | `[ ]` |
| 11 | rispondere all'orale | 3 | **dopo lo scritto** | | 5 domande a voce | `[ ]` |

**I compiti del gradino 10**, da non aprire prima: 09/07/2026, 02/07/2025, 01/02/2024. Di riserva, se avanza tempo: 27/11/2024, 06/06/2023.

I file sono in `01) Materiale/Soluzioni/soluzione-AAAA-MM-GG.pdf`: pagina 1 la traccia, dopo la soluzione. Controllare sempre `errata-compiti.pdf`.

**Fuori dalla scala:** i generatori controllati (pochi compiti). Se ne esce uno, quel pezzo si perde.

### Quando un gradino è chiuso

- **Gradini 1–9:** fai la prova a libro chiuso, massimo `75 min`. È superata se equazioni e versi coincidono con la soluzione; gli errori di conto sono ammessi. Per correggerla mandi la foto al tutor.
- **Gradino 10:** almeno `15/27` in 2 compiti su 3.
- **Gradino 11:** 4 risposte buone su 5, tra lo scritto e l'orale.

### I tre traguardi

- **Gio 24 dic:** sai fare l'Esercizio 1.
- **Sab 9 gen:** hai tutti gli strumenti per l'Esercizio 2.
- **Mer 13 gen:** hai fatto 3 compiti a tempo (9 e 10 gen; correzioni le sere dell'11–13).

---

## 3. Ore: piano stretto per il primo appello

Le scadenze non sono a occhio: le calcola [`calendario_scala.py`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/calendario_scala.py) (output in `calendario_scala.log`) con le ore di [`modello_ore.py`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/modello_ore.py), che dichiara ogni parametro e la sua fonte.

- **Capienza da provare:** sere da `60 min` (`21:00–22:00`), giorni liberi da `3,5 h`, `80%` di tempo utile (`24` min di studio + `6` di pausa), `25 Dic` fermo.
- **Ultimo giorno di studio:** `mer 13 gen` (scritto il `14` nel caso peggiore: le date `2026/27` non sono ancora pubblicate).
- **Già tagliati:** 3 compiti a tempo invece di 5; l'orale si prepara tra scritto e orale.
- **Margine:** nessuno: con i vincoli veri del calendario (`6 Gen` si lavora, `27 Dic` pomeriggio occupato) mancano circa `0,9 h` al gradino 10; si recuperano usando per un compito il ripasso di `dom 10 gen`, altrimenti si scende a 2 compiti. Il caso pessimista (`×1,64`, Buehler 1994) non ci sta: si pianifica sul caso medio.
- **Ricalibrazione:** `dom 13`, `dom 20` e `gio 24 dic`, con i minuti veri del registro. Se sei più lento del modello si taglia subito.

Giorni liberi contati: tutti i sabati e le domeniche (`27 Dic` solo mattina), `24` e `31 Dic`, `1 Gen`. Blocchi esatti: `python3 -B docs/research/calendario_scala.py --blocchi`.

---

## 4. Come si studia un gradino

Il materiale di un gradino è una **scheda corta (4–6 pagine)**, pronta due giorni prima. Per ogni idea: un'analogia di 2–3 righe, la regola, un esempio. Niente storia dall'inizio dei tempi, niente formule buttate lì.

**Sera (60 min, con una pausa da 6):**

| Minuti | Cosa |
|---:|---|
| 5 | riscrivi a memoria la regola di ieri |
| 10 | prova da solo l'esercizio della sera, senza aiuti |
| 15 | leggi la spiegazione o l'esercizio guidato |
| 6 | pausa |
| 20 | **carta e penna:** rifai l'esercizio |
| 4 | segni nel registro data, minuti ed esercizio (in `lacune.md`) |

La mattina dopo, in macchina: 5 minuti di quiz o richiamo a memoria su quello della sera.

Altre abitudini che hanno prove a favore ([fonti](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/docs/research/2026-12-10-scienze-apprendimento-per-schede.md)):

- **Una frase scritta per la sera dopo**, del tipo "se alle 21 sono stanco, faccio comunque i 10 minuti di tentativo".
- **La sera finisce con l'esercizio fatto a mano, non con la lettura**, e poi si va a dormire.
- **Dopo ogni autotest** segni quanto eri sicuro (in percentuale) e com'è andata: così scopri se ti stai illudendo di aver capito.
- **La domenica, 5 minuti:** cosa voglio ottenere questa settimana, cosa probabilmente me lo impedirà, cosa faccio se succede.
- **Il giorno dell'esame**, prima di entrare: 10 minuti a scrivere le preoccupazioni su un foglio.

**Giorno libero (3,5 h):** blocchi da 24 minuti di studio e 6 di pausa; i compiti a tempo da 90 minuti si fanno solo qui.

**Ripasso, una volta a weekend (30 min):** rifai solo l'impostazione di una prova già superata. Così quello che hai chiuso non sparisce.

Gradini 1 e 2, finché non ci sono le schede nuove: si usano le vecchie dispense in archivio, **senza leggerle tutte**: [`01.1`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/dispense-v1/01.1%20-%20Bipoli%2C%20Serie-Parallelo%2C%20Partitori%20e%20Stella-Triangolo.pdf#page=1), [`01.2`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/dispense-v1/01.2%20-%20Generatori%20Indipendenti%2C%20Equivalenza%20Reale%20E-J%2C%20Generatore%20Prevalente%20e%20Spostamento.pdf#page=1) pp. 5–8 e 16–18, [`01.3`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/dispense-v1/01.3%20-%20Leggi%20di%20Kirchhoff%2C%20Regola%20del%20Taglio%2C%20Potenziali%20Nodali%20e%20Correnti%20agli%20Anelli.pdf#page=1) pp. 3–5, [`01.4`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/06%29%20Archivio/dispense-v1/01.4%20-%20Sovrapposizione%20degli%20Effetti%2C%20Th%C3%A9venin%2C%20Norton%2C%20Millman%20e%20Generatori%20Controllati.pdf#page=1) capitolo 3.

---

## 5. Regole contro il rimandare

1. **Ogni sera finisce con qualcosa di scritto a mano** e una riga nel registro. Se hai solo letto o ascoltato, la sera non conta.
2. **Podcast solo in viaggio, quiz solo dopo l'esercizio.** Non valgono come ore di studio.
3. **Due sere vuote nella stessa settimana:** le recuperi la domenica.
4. **La scadenza non si sposta.** Se la prova non è superata hai un solo recupero, nel primo blocco libero. Poi passi avanti e segni la lacuna.
5. **Se il margine finisce si taglia in quest'ordine:** i compiti a tempo scendono da 3 a 2; poi l'esercizio guidato del gradino 9 diventa solo lettura.
6. **Controllo di gio 24 dic:** se i gradini 1–4 non sono superati, si decide sì o no sul primo appello.

---

## 6. Convenzioni Fondamentali del Corso (4 Punti Critici)

1. **Fasori a valore efficace (non picco):** si usano sempre **valori efficaci** ($V = V_M / \sqrt{2}$).
2. **Seno vs Coseno e segno di $\varphi$:** riferimento sul **seno** ($\cos(\omega t + \alpha) = \sin(\omega t + \alpha + \pi/2)$) e $\varphi = \varphi_V - \varphi_I$ ($\varphi > 0$ induttivo).
3. **Convenzione utilizzatore e ammettenza $\bar{Y}$:** $v_L = +L\,di/dt$; in [`teoria-19`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-19-circuito-regime-sinusoidale.pdf#page=6) verifica sempre il segno di $\bar{Y} = G - jB$.
4. **Maxwell:** servono le **4 equazioni integrali nel vuoto** ([`teoria-14`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-14-equazioni-di-maxwell.pdf#page=2)) + correnti vorticose ([`teoria-15`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-15-correnti-vorticose.pdf#page=1)).
