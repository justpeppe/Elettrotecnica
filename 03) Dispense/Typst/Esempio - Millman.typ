#import "_stile.typ": *

#show: dispensa-doc.with(
  short-title: "Elettrotecnica · Il metodo di Millman",
  title: "Il metodo di Millman",
  subtitle: "Scheda di prova sull'esercizio 1 del compito del 20 settembre 2024",
)

= Millman sul compito del 20 settembre 2024

== Prima di leggere

// scheda: prima-di-leggere
Prova a rispondere adesso, anche a intuito. Le risposte sono in fondo.

+ Tre rami collegano due punti $A$ e $B$ e ciascuno ha un generatore diverso. Un ramo ha una resistenza da $1 Omega$, gli altri due da $100 Omega$. Quale ramo influisce di più sulla tensione tra $A$ e $B$?
+ Un ramo contiene un generatore di corrente da $1 "A"$ con una resistenza in serie. Se raddoppi quella resistenza, la corrente del ramo cambia?

== Più rami in parallelo diventano un solo generatore

// scheda: segmento
Un nodo è un punto del circuito in cui si collegano due o più componenti. Un ramo è il tratto tra due nodi, percorso dalla stessa corrente in ogni punto. $V_(A B)$ è il potenziale del nodo $A$ meno quello del nodo $B$.

Quando due nodi $A$ e $B$ sono collegati da più rami in parallelo, l'insieme dei rami equivale a un solo generatore reale di tensione: una tensione $E_M$ in serie a una resistenza $R_M$. È il generatore equivalente di Millman. Per scriverlo servono due grandezze di ogni ramo.

- La conduttanza $G_k = 1 slash R_k$, in siemens ($"S" = 1 slash Omega$). Dice quanto facilmente il ramo lascia passare corrente.
- La corrente di cortocircuito: la corrente che il ramo farebbe passare se $A$ e $B$ fossero collegati da un filo. Per un generatore $E_k$ con $R_k$ in serie vale $E_k slash R_k$. Per un generatore di corrente vale $J_k$. Per una resistenza da sola vale zero.

I segni: $E_k$ conta col più se il suo morsetto $+$ guarda verso $A$; $J_k$ conta col più se la sua corrente entra in $A$. Allora
$ E_M = (sum_k E_k slash R_k + sum_k J_k) / (sum_k G_k), quad quad R_M = 1 / (sum_k G_k) $
Sopra la frazione ci sono le correnti di cortocircuito, sotto le conduttanze. Poiché una corrente è una conduttanza per una tensione ($I = G V$), ampere diviso siemens dà volt.

Sotto la frazione vanno le conduttanze dei rami resi passivi, cioè con i generatori spenti: un generatore di tensione spento diventa un filo, uno di corrente diventa un circuito aperto. Un ramo aperto non conduce, quindi un ramo con un generatore di corrente non compare sotto la frazione, qualunque resistenza abbia in serie. Del resto quella resistenza non cambia la corrente del ramo, che è fissata dal generatore.

Se ai nodi $A$ e $B$ non è collegato altro, $V_(A B) = E_M$.

#analogia-box("Un'analogia con l'acqua")[
  Alcuni serbatoi sono collegati alla stessa vasca con tubi di larghezza diversa. Tutti i livelli si misurano dal pavimento, che corrisponde al nodo $B$. Il livello di ogni serbatoio corrisponde a $E_k$, la larghezza del tubo alla conduttanza $G_k$, il livello finale della vasca a $V_(A B)$. La vasca si ferma a una media dei livelli in cui i tubi larghi contano di più. Un ramo con la sola resistenza è un serbatoio a livello del pavimento. L'analogia non copre i generatori di corrente: per quelli vale solo la formula.
]

== Un esempio con tre rami

// scheda: segmento
Tre rami collegano $A$ e $B$: $E_a = 10 "V"$ con $R_a = 2 Omega$, $E_b = 4 "V"$ con $R_b = 4 Omega$, e la sola $R_c = 4 Omega$. Entrambi i generatori hanno il $+$ verso $A$. Cerchiamo $V_(A B)$.

+ Correnti di cortocircuito: $10 slash 2 + 4 slash 4 + 0 = 5 "A" + 1 "A" = 6 "A"$.
  // scheda: perche
  _Perché il terzo ramo dà zero sopra la frazione ma conta sotto?_
+ Conduttanze: $1 slash 2 + 1 slash 4 + 1 slash 4 = "0,5" "S" + "0,25" "S" + "0,25" "S" = 1 "S"$.
+ Tensione: $V_(A B) = E_M = 6 "A" slash 1 "S" = 6 "V"$.
  // scheda: perche
  _Perché il risultato è più vicino a $10 "V"$ che a $4 "V"$?_

Per controllare usiamo la legge di Kirchhoff al nodo $A$: la somma delle correnti che arrivano in $A$ è zero. La corrente che il ramo $k$ manda verso $A$ vale $(E_k - V_(A B)) slash R_k$; se è negativa, il ramo la porta via da $A$. Il primo ramo manda $(10 - 6) slash 2 = 2 "A"$, il secondo $(4 - 6) slash 4 = -"0,5" "A"$, il terzo $(0 - 6) slash 4 = -"1,5" "A"$. La somma è $2 - "0,5" - "1,5" = 0$.

// scheda: controllo
Prova ora con dati nuovi. Tra $A$ e $B$ ci sono $E_a = 12 "V"$ con $R_a = 3 Omega$ e il $+$ verso $A$, la sola $R_b = 6 Omega$, e un generatore $J = 1 "A"$ la cui corrente entra in $A$. Quanto vale $V_(A B)$?

== Millman nel compito del 20 settembre

#figure(image("../figures/esempi/es1-20-09-2024.png", width: 66%), caption: [Esercizio 1 del 20 settembre 2024: $E_1 = 10 "V"$, $I_1 = "3,5" "A"$, $I_2 = 1 "A"$, $R_1 = 3 Omega$, $R_2 = 4 Omega$, $R_3 = 5 Omega$, $R_4 = 1 Omega$, $R_5 = 3 Omega$, $R_6 = 7 Omega$, $R_7 = 1 Omega$.])

// scheda: completa
Il compito chiede $V_(A B)$, la potenza dei due generatori di corrente e la corrente $I_5$. Il prof comincia sostituendo due gruppi di rami con i loro generatori di Millman; in questa scheda arriviamo fin lì.

Chiamiamo $C$ il nodo in cui arriva $R_3$, in cima a $R_2$. $R_6$ si può togliere: un suo capo è collegato a $C$ da un filo, quindi ha la stessa tensione ai due capi e non vi passa corrente.

Tra $C$ e $A$ restano tre rami: $R_3$, $R_5$, e il ramo con $I_2$ e $R_4$ in serie. Prendiamo $C$ come nodo positivo. La freccia di $I_2$ va da $A$ verso $C$, quindi la sua corrente entra in $C$ e sopra la frazione vale $+1 "A"$; $R_3$ e $R_5$ non hanno generatori. Completa tu: scrivi la somma delle conduttanze, poi calcola $R_(M C A)$ ed $E_(M C A)$. $R_4$ entra nel conto?

// scheda: da-solo
Adesso da solo, in 10 minuti. Tra $C$ e $B$ ci sono tre rami in parallelo: $R_2 = 4 Omega$, $R_7 = 1 Omega$ e il generatore $I_1 = "3,5" "A"$, la cui freccia va da $B$ verso $C$. Prendi ancora $C$ come nodo positivo e trova $R_(M C B)$ ed $E_(M C B)$.

== Autotest

// scheda: autotest
Prima di rispondere scrivi accanto a ogni domanda quanto sei sicuro, da 0 a 100%.

+ Che cosa va sopra e che cosa sotto la frazione di Millman?
+ Perché un generatore di corrente non compare sotto la frazione?
+ Come cambia il segno di $E_k$ se il suo $+$ guarda verso $B$?

== Soluzioni

// scheda: soluzioni
Domande iniziali. (1) Il ramo da $1 Omega$: ha la conduttanza più grande ($1 "S"$ contro $"0,01" "S"$), quindi pesa di più nella media. (2) No: il generatore di corrente impone la corrente del ramo, qualunque resistenza ci sia in serie.

Domande sull'esempio. Il terzo ramo non ha generatori, quindi la sua corrente di cortocircuito è zero; però conduce, e la sua conduttanza va sotto. Il risultato è vicino a $10 "V"$ perché il ramo con $E_a$ ha conduttanza $"0,5" "S"$, il doppio degli altri.

Prova con dati nuovi. Sopra: $12 slash 3 + 1 = 5 "A"$. Sotto: $1 slash 3 + 1 slash 6 = "0,5" "S"$. Quindi $V_(A B) = 10 "V"$. Controllo al nodo $A$: $(12 - 10) slash 3 + (0 - 10) slash 6 + 1 = 2 slash 3 - 5 slash 3 + 1 = 0$.

Tra $C$ e $A$. Sotto: $1 slash 5 + 1 slash 3 = 8 slash 15 "S"$, quindi $R_(M C A) = 15 slash 8 = "1,875" Omega$ ed $E_(M C A) = 1 "A" dot "1,875" Omega = "1,875" "V"$. $R_4$ non entra: il ramo di $I_2$ reso passivo è aperto. Se la metti sotto per sbaglio ottieni $R_M = 15 slash 23 approx "0,652" Omega$, circa un terzo del valore giusto.

Tra $C$ e $B$. Sotto: $1 slash 4 + 1 slash 1 = "1,25" "S"$, quindi $R_(M C B) = "0,8" Omega$ ed $E_(M C B) = "3,5" "A" dot "0,8" Omega = "2,8" "V"$. Nella prossima scheda questi due generatori, insieme a $E_1$ e $R_1$, formano un'unica maglia da cui si ricavano $V_(A B)$, le potenze e $I_5$.

Autotest. (1) Sopra le correnti di cortocircuito dei rami, sotto le loro conduttanze con i generatori spenti. (2) Spento, diventa un circuito aperto e non conduce. (3) Prende il segno meno: sopra si scrive $-E_k slash R_k$.
