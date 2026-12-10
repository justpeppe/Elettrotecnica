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

+ Tre rami collegano due nodi: uno ha una resistenza da $1 Omega$, gli altri due da $100 Omega$. Quale ramo decide di più la tensione tra i due nodi?
+ Un ramo contiene un generatore di corrente da $1 "A"$ con una resistenza in serie. Se raddoppi quella resistenza, la corrente del ramo cambia?

#figure(image("../figures/esempi/es1-20-09-2024.png", width: 60%), caption: [Esercizio 1 del 20 settembre 2024. Si cercano la tensione $V_(A B)$, la potenza erogata dai generatori di corrente $I_1$ e $I_2$ e la corrente $I_5$.])

Il metodo di Millman compare nelle soluzioni del prof in 6 dei 7 esercizi 1 misurati per il piano di studio. In questo compito il prof lo usa due volte.

== Più rami in parallelo diventano un solo generatore

// scheda: segmento
Un ramo è un tratto di circuito percorso dalla stessa corrente in ogni punto. Quando due nodi $A$ e $B$ sono collegati da più rami in parallelo, l'insieme dei rami equivale a un solo generatore reale di tensione: una tensione $E_M$ in serie a una resistenza $R_M$. È il generatore equivalente di Millman.

Prima della formula fissiamo i segni. Una tensione $E_k$ conta col più se il morsetto $+$ guarda verso $A$. Una corrente $J_k$ conta col più se entra in $A$. Con questa convenzione
$ E_M = (sum_k E_k slash R_k + sum_k J_k) / (sum_k 1 slash R_k), quad quad R_M = 1 / (sum_k 1 slash R_k) $
Sopra la frazione c'è la somma delle correnti di cortocircuito dei rami, in ampere. Sotto c'è la somma delle conduttanze dei rami resi passivi, in siemens. Rendere passivo un ramo vuol dire spegnere i suoi generatori: un generatore di tensione diventa un filo, uno di corrente diventa un circuito aperto. Per questo un ramo con un generatore di corrente non compare sotto la frazione, qualunque resistenza abbia in serie.

Se ai nodi $A$ e $B$ non è collegato altro, $V_(A B) = E_M$.

#analogia-box("Un'analogia con l'acqua")[
  Alcuni serbatoi sono collegati alla stessa vasca con tubi di larghezza diversa. Il livello di ogni serbatoio corrisponde a $E_k$, la larghezza del tubo alla conduttanza $1 slash R_k$, il livello finale della vasca a $E_M$. La vasca si ferma a una media dei livelli in cui i tubi larghi contano di più. Un ramo con la sola resistenza è un serbatoio vuoto. L'analogia non copre i generatori di corrente: per quelli vale solo la formula.
]

Tre rami collegano $A$ e $B$. Il primo ha $E_1 = 10 "V"$ e $R_1 = 2 Omega$, il secondo $E_2 = 4 "V"$ e $R_2 = 4 Omega$, il terzo solo $R_3 = 4 Omega$. Entrambi i generatori hanno il $+$ verso $A$. Cerchiamo $V_(A B)$.

+ Correnti di cortocircuito: $10 slash 2 + 4 slash 4 + 0 = 5 "A" + 1 "A" = 6 "A"$.
  // scheda: perche
  _Perché il terzo ramo dà zero sopra la frazione ma conta sotto?_
+ Conduttanze: $1 slash 2 + 1 slash 4 + 1 slash 4 = "0,5" "S" + "0,25" "S" + "0,25" "S" = 1 "S"$.
+ Tensione: $V_(A B) = E_M = 6 "A" slash 1 "S" = 6 "V"$.
  // scheda: perche
  _Perché il risultato è più vicino a $10 "V"$ che a $4 "V"$?_

La legge di Kirchhoff al nodo $A$ fa da controllo. Il ramo $k$ porta verso $A$ la corrente $(E_k - V_(A B)) slash R_k$. Il primo porta $(10 - 6) slash 2 = 2 "A"$, il secondo $(4 - 6) slash 4 = -"0,5" "A"$, il terzo $(0 - 6) slash 4 = -"1,5" "A"$. La somma è zero.

// scheda: controllo
Prova ora con dati nuovi. Due rami e un generatore di corrente collegano $A$ e $B$: $E_1 = 12 "V"$ con $R_1 = 3 Omega$ e il $+$ verso $A$, la sola $R_2 = 6 Omega$, e $J = 1 "A"$ che entra in $A$. Quanto vale $V_(A B)$?

== Millman nel compito del 20 settembre

// scheda: completa
Chiamiamo $C$ il nodo in cui arriva $R_3$, sopra $R_2$. Il prof applica Millman tra $A$ e $C$. Tra questi nodi ci sono tre rami: $R_3$, $R_5$, e il ramo con $I_2$ e $R_4$ in serie. $R_6$ non conta, perché è in parallelo a un filo e non vi passa corrente.

Sopra la frazione c'è solo $I_2 = 1 "A"$, perché $R_3$ e $R_5$ non hanno generatori. Completa tu: scrivi le conduttanze sotto la frazione, ricordando che $R_3 = 5 Omega$ e $R_5 = 3 Omega$, e calcola $R_(M A C)$ ed $E_(M A C)$. La resistenza $R_4$ entra nel conto?

// scheda: da-solo
Adesso da solo, in 10 minuti: fai lo stesso tra $C$ e $B$, dove ci sono $R_2 = 4 Omega$, $R_7 = 1 Omega$ e il generatore $I_1 = "3,5" "A"$. Trova $R_(M C B)$ ed $E_(M C B)$.

== Autotest

// scheda: autotest
Prima di rispondere scrivi accanto a ogni domanda quanto sei sicuro, da 0 a 100%.

+ Che cosa va sopra e che cosa sotto la frazione di Millman?
+ Perché un generatore di corrente non compare sotto la frazione?
+ Come cambia il segno di $E_k$ se il suo $+$ guarda verso $B$?

== Soluzioni

// scheda: soluzioni
Domande iniziali. (1) Il ramo da $1 Omega$: ha la conduttanza più grande, quindi pesa di più nella media. (2) No: un generatore di corrente impone la corrente del suo ramo, qualunque resistenza ci sia in serie.

Prova con dati nuovi. Sopra: $12 slash 3 + 1 = 5 "A"$. Sotto: $1 slash 3 + 1 slash 6 = "0,5" "S"$. Quindi $V_(A B) = 10 "V"$.

Tra $A$ e $C$. Sotto: $1 slash 5 + 1 slash 3 = 8 slash 15 "S"$, quindi $R_(M A C) = 15 slash 8 = "1,875" Omega$ ed $E_(M A C) = 1 "A" dot "1,875" Omega = "1,875" "V"$. $R_4$ non entra: il suo ramo reso passivo è aperto.

Tra $C$ e $B$. Sotto: $1 slash 4 + 1 slash 1 = "1,25" "S"$, quindi $R_(M C B) = "0,8" Omega$ ed $E_(M C B) = "3,5" "A" dot "0,8" Omega = "2,8" "V"$. Con questi due generatori equivalenti e una maglia il prof arriva a $V_(A B) = "5,20" "V"$: lo vediamo nella prossima scheda.

Un errore da evitare: mettere sotto la frazione anche la resistenza in serie a un generatore di corrente.
