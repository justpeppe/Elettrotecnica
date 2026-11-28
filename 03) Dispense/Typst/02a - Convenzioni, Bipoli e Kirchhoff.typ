// Micro-dispensa 02a — [1945] Elettrotecnica (Prof. Bruno Azzerboni, UniME)
// Stile classico 12pt: 12pt, margini 2.5cm, analogia umana, passaggi granulari, zero grassetti nel testo

#import "_stile.typ": *

#show: dispensa-doc.with(
  title: "Convenzioni, Bipoli e Metodi di Analisi in Corrente Continua",
  short-title: "Elettrotecnica",
  subtitle: "Prof. Bruno Azzerboni · Appunti di Studio (Solo Monofase)",
)

#analogia-box("Analogia: Il Circuito come Rete Idraulica")[
  Immagina una rete elettrica in corrente continua come un impianto di tubi pieni d'acqua a regime costante:
  - La tensione tra due punti è il dislivello di pressione che spinge l'acqua da un punto all'altro.
  - La corrente in un filo è la portata d'acqua che attraversa la sezione del tubo ogni secondo.
  - Il resistore è una strozzatura del tubo che oppone attrito al passaggio dell'acqua e disperde energia in calore.
  - Un nodo è un incrocio tra più tubi: tutta l'acqua che entra nell'incrocio deve per forza uscire, senza accumularsi né sparire.
]

= 1. Convenzioni dei Segni e Bipoli Elementari

Prima di scrivere qualsiasi equazione di un circuito, fissiamo con precisione i versi di riferimento per tensione e corrente (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=2")[teoria-01 pp. 2–6], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=11")[Sofia Gregorio pp. 11–14]).

1. Convenzione dell'utilizzatore (bipoli passivi): si usa per resistori, condensatori e induttori. La freccia della corrente $i$ entra nel morsetto segnato con il segno $+$ della tensione $v$. Per il resistore lineare, tensione e corrente sono proporzionali:
   $ v = R i, quad quad i = G v quad ("dove " G = 1/R) $

2. Potenza assorbita con la convenzione dell'utilizzatore: moltiplicando tensione e corrente si ottiene la potenza elettrica istantanea che il componente riceve dalla rete. Per un resistore essa è sempre positiva o nulla (dissipata per effetto Joule):
   $ p = v i = R i^2 = v^2 / R >= 0 $

3. Convenzione del generatore (sorgenti): si usa per i generatori di tensione o di corrente. La corrente $i$ esce dal morsetto segnato con il segno $+$ della tensione $e$. La potenza calcolata è la potenza erogata alla rete:
   $ p = e i $
   Se $p > 0$ il generatore sta effettivamente fornendo energia al circuito; se invece risulta $p < 0$, significa che in quel circuito il generatore sta assorbendo potenza (accade spesso quando ci sono più generatori collegati insieme).

4. In corrente continua (regime stazionario) un condensatore ideale carico si comporta come un circuito aperto ($i_C = 0$), mentre un induttore ideale si comporta come un cortocircuito ($v_L = 0$).

= 2. Resistenze in Serie, Parallelo, Partitori e Stella–Triangolo

Quando più resistori sono collegati insieme senza altri rami intermedi, possiamo ridurli a un solo resistore equivalente (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-01-bipoli-serie-parallelo.pdf#page=3")[teoria-01 pp. 3–6], #link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Appunti/Elettrotecnica%20-%20Sofia%20Gregorio.pdf#page=25")[Sofia Gregorio pp. 25–26]).

1. Resistori in serie: sono attraversati dalla stessa identica corrente $i$. La resistenza equivalente è la somma delle singole resistenze, e la tensione totale $V$ si ripartisce in proporzione diretta a ciascuna resistenza (partitore di tensione):
   $ R_"eq" = sum_j R_j, quad quad v_k = V dot R_k / (sum_j R_j) $

2. Resistori in parallelo: sono sottoposti alla stessa identica tensione $v$. La conduttanza equivalente è la somma delle conduttanze $G_j = 1/R_j$, e la corrente totale $I$ si ripartisce in proporzione alla conduttanza (partitore di corrente):
   $ G_"eq" = sum_j G_j = sum_j 1/R_j, quad quad i_k = I dot G_k / (sum_j G_j) = I dot (1/R_k) / (sum_j 1/R_j) $

3. Trasformazione Triangolo–Stella ($Delta -> Y$): quando tre resistori formano un triangolo chiuso ($R_"ab"$, $R_"bc"$, $R_"ca"$) e non sono né in serie né in parallelo, si sostituiscono con tre resistori a stella ($R_a$, $R_b$, $R_c$) convergenti in un centro stella. Ogni ramo della stella è il prodotto dei due lati del triangolo adiacenti a quel morsetto, diviso la somma di tutti e tre i lati:
   $ R_a = (R_"ab" R_"ca") / (R_"ab" + R_"bc" + R_"ca") $
   Nel caso particolare simmetrico ($R_"ab" = R_"bc" = R_"ca" = R_Delta$), la formula si riduce a $R_Y = R_Delta / 3$.

4. Trasformazione inversa Stella–Triangolo ($Y -> Delta$): partendo dalla stella, ogni lato del triangolo è la somma dei prodotti a coppie dei resistori della stella, diviso il resistore della stella opposto a quel lato:
   $ R_"ab" = (R_a R_b + R_b R_c + R_c R_a) / R_c $
   Nel caso particolare simmetrico ($R_a = R_b = R_c = R_Y$), risulta $R_Delta = 3 R_Y$.

= 3. Generatori Reali, Ideali e Spostamento dei Generatori

1. Equivalenza tra generatore reale di tensione e di corrente (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-02-generatori-indipendenti.pdf#page=2")[teoria-02 pp. 2–5]): un generatore reale di tensione (forza elettromotrice $E$ in serie a una resistenza interna $R_i$) produce ai morsetti esterni lo stesso identico comportamento di un generatore reale di corrente $J$ in parallelo alla stessa resistenza $R_i$, legati dalla relazione:
   $ J = E / R_i, quad quad E = R_i J $

2. Collegamenti incompatibili e rami prevalenti: non si possono mai collegare in parallelo due generatori ideali di tensione con valori diversi, né in serie due generatori ideali di corrente con valori diversi (violerebbero le leggi di Kirchhoff). Se invece un resistore è in parallelo a un generatore ideale di tensione $E$, ai morsetti esterni la tensione resta fissata a $E$.

3. Spostamento di un generatore ideale di tensione oltre un nodo (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=2")[teoria-03 p. 2]): quando un generatore ideale di tensione $E$ è isolato su un ramo tra un nodo comune e il resto della rete, lo si può eliminare inserendo su ciascuno degli altri rami collegati a quel nodo un generatore di uguale valore $E$ con polarità, rispetto al nodo, opposta a quella del generatore eliminato.

4. Spostamento di un generatore ideale di corrente lungo una maglia (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-03-spostamento-generatori.pdf#page=4")[teoria-03 p. 4]): un generatore ideale di corrente $J$ può essere spostato sostituendolo con generatori di corrente di uguale valore $J$ posti in parallelo ai singoli rami di una maglia chiusa che lo contiene, mantenendo lo stesso verso di circolazione.

= 4. Leggi di Kirchhoff, Regola del Taglio e Metodi Sistematici

Consideriamo una rete connessa formata da $l$ lati (o rami) e $n$ nodi (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=2")[teoria-04 pp. 2–20]).

1. Prima legge di Kirchhoff (LKC) e regola del taglio: la somma algebrica delle correnti entranti (o uscenti) in ogni nodo è nulla. Le equazioni indipendenti sono $n - 1$:
   $ sum_(k in "nodo") i_k = 0 $
   Estendendo il nodo a qualunque superficie chiusa che racchiude una parte della rete si ottiene la regola del taglio: la somma algebrica delle correnti che attraversano quella superficie è sempre zero.

2. Seconda legge di Kirchhoff (LKT): lungo qualunque percorso chiuso (maglia), la somma algebrica delle tensioni è nulla. Le equazioni indipendenti sono $l - n + 1$:
   $ sum_(k in "maglia") v_k = 0 $

3. Metodo dei potenziali nodali (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=6")[teoria-04 pp. 6–12, 19]):
   - Si sceglie un nodo di riferimento a potenziale zero ($V_0 = 0$).
   - Per ciascuno degli altri $n - 1$ nodi si scrive la LKC esprimendo le correnti nei resistori come conduttanza per differenza di potenziale ($G(v_a - v_b)$).
   - Se un generatore ideale di tensione $E$ è collegato tra due nodi non di riferimento ($a$ e $b$), la sua corrente è incognita: si fondono quindi i due nodi in un unico supernodo, scrivendo la LKC sul taglio attorno al supernodo e aggiungendo l'equazione di vincolo:
     $ v_a - v_b = E $

4. Metodo delle correnti agli anelli (#link("file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/01%29%20Materiale/Teoria/teoria-04-metodi-analisi-reti.pdf#page=13")[teoria-04 pp. 13–18, 20]):
   - Si assegna una corrente fittizia di anello $i_"mk"$ a ciascun anello elementare (di solito tutte in senso orario).
   - Si scrive la LKT lungo ogni anello.
   - Se un ramo interno tra due anelli adiacenti contiene un generatore ideale di corrente $J$, la tensione ai suoi capi è incognita: si evita di attraversarlo formando una supermaglia attorno ai due anelli e aggiungendo il vincolo tra le due correnti di anello:
     $ i_"m1" - i_"m2" = J $
