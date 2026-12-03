#import "_stile.typ": *

#show: piano-notion-doc.with(
  title: "Piano giorno per giorno",
  subtitle: "Elettrotecnica, solo monofase. Dal 3 dicembre 2026 al 10 gennaio 2027.",
)

#scheda-notion[
  Settimane di lavoro: una dispensa a puntate, circa 5–10 pagine per sera, con podcast al mattino e quiz su NotebookLM.

  Weekend e giorni liberi: una dispensa al giorno in 4 ore (2 al mattino e 2 al pomeriggio), con quiz. L'ora di esercizi indicata come facoltativa è in più.

  Ogni dispensa deve essere pronta il giorno prima di iniziarla. Se salti una sera, recuperala il venerdì o spostala al giorno libero successivo.
]

#settimana-notion("Questa settimana · 3–6 dicembre", "Chiudi il Blocco 01, reti in corrente continua.",
  giorno("Gio 3", "settimana", ("Sera", [01.2: prosegui la lettura, 8–10 pagine.])),
  giorno("Ven 4", "settimana", ("Mattina", [Podcast 01.2.]), ("Sera", [Finisci la 01.2 e fai il quiz.])),
  giorno("Sab 5", "pieno", ("Mattina", [01.3 Kirchhoff, nodi e anelli: podcast e capitoli 1–2.]), ("Pomeriggio", [01.3: capitoli 3–5 e quiz.]), ("Facoltativo", [1 ora: Esercizio 1 del 25/11/2025.])),
  giorno("Dom 6", "pieno", ("Mattina", [01.4 sovrapposizione, Thévenin, Norton e generatori controllati: podcast e prima metà.]), ("Pomeriggio", [01.4: seconda metà e quiz.]), ("Facoltativo", [1 ora: Esercizio 1 del 23/01/2025.])),
)

#settimana-notion("Settimana 7–13 dicembre", "A puntate: 02.1 transitori. Nei giorni liberi: 03.1 e poi 03.2, 03.3.",
  giorno("Lun 7", "settimana", ("Mattina", [Podcast 02.1.]), ("Sera", [02.1: parte 1 di 4.])),
  giorno("Mar 8", "pieno", ("Mattina", [03.1 numeri complessi e fasori: podcast e prima metà.]), ("Pomeriggio", [03.1: seconda metà e quiz.]), ("Facoltativo", [1 ora: Esercizio 1 del 27/11/2024.])),
  giorno("Mer 9", "settimana", ("Mattina", [Podcast 02.1.]), ("Sera", [02.1: parte 2 di 4.])),
  giorno("Gio 10", "settimana", ("Sera", [02.1: parte 3 di 4.])),
  giorno("Ven 11", "settimana", ("Sera", [02.1: parte 4 di 4 e quiz.])),
  giorno("Sab 12", "pieno", ("Mattina", [03.2 impedenze e ammettenze: podcast e prima metà.]), ("Pomeriggio", [03.2: seconda metà e quiz.]), ("Facoltativo", [1 ora: Esercizio 1 sui transitori del 09/09/2025.])),
  giorno("Dom 13", "pieno", ("Mattina", [03.3 potenza e rifasamento: podcast e prima metà.]), ("Pomeriggio", [03.3: seconda metà e quiz.]), ("Facoltativo", [1 ora: Esercizio 2 del 02/07/2025.])),
)

#settimana-notion("Settimana 14–20 dicembre", "A puntate: 04.1. Sabato 04.2, domenica verifica.",
  giorno("Lun 14", "settimana", ("Mattina", [Podcast 04.1 circuiti magnetici.]), ("Sera", [04.1: parte 1 di 5.])),
  giorno("Mar 15", "settimana", ("Sera", [04.1: parte 2 di 5.])),
  giorno("Mer 16", "settimana", ("Mattina", [Podcast 04.1.]), ("Sera", [04.1: parte 3 di 5.])),
  giorno("Gio 17", "settimana", ("Sera", [04.1: parte 4 di 5.])),
  giorno("Ven 18", "settimana", ("Sera", [04.1: parte 5 di 5 e quiz.])),
  giorno("Sab 19", "pieno", ("Mattina", [04.2 accoppiamenti mutui e trasformatore ideale: podcast e prima metà.]), ("Pomeriggio", [04.2: seconda metà e quiz.])),
  giorno("Dom 20", "verifica", ("Mattina", [Compito del 04/09/2024 in 90 minuti, senza appunti.]), ("Pomeriggio", [Correzione ed errori in lacune.md. Obiettivo: 18–20 punti. Se sei sotto, valutiamo l'appello successivo.])),
)

#settimana-notion("Settimana 21–27 dicembre", "A puntate: 05.1. Il 24 e 25 la 05.2, poi si passa ai compiti.",
  giorno("Lun 21", "settimana", ("Mattina", [Podcast 05.1 campi, Maxwell e risonanza.]), ("Sera", [05.1: parte 1 di 3.])),
  giorno("Mar 22", "settimana", ("Sera", [05.1: parte 2 di 3.])),
  giorno("Mer 23", "settimana", ("Sera", [05.1: parte 3 di 3 e quiz.])),
  giorno("Gio 24", "pieno", ("Mattina", [05.2 transitori del 2° ordine e Laplace: podcast e lettura.]), ("Pomeriggio", [05.2: continua e quiz sulla prima parte.])),
  giorno("Ven 25", "pieno", ("Mattina", [05.2 regime non sinusoidale e linee: lettura.]), ("Pomeriggio", [05.2: finisci e fai il quiz.])),
  giorno("Sab 26", "esercizi", ("Mattina", [Esercizi 1 sui transitori: 09/01/2025 e 09/07/2026.]), ("Pomeriggio", [Esercizi 2: 06/05/2025 e 19/06/2024.])),
  giorno("Dom 27", "esercizi", ("Mattina", [Esercizi 2 su nuclei e mutui: 01/02/2024 e 30/11/2023.]), ("Pomeriggio", [Rifai gli esercizi sbagliati segnati in lacune.md.])),
)

#settimana-notion("Settimana 28 dicembre – 3 gennaio", "Sere di richiamo, poi quattro giorni di compiti.",
  giorno("Lun 28", "leggero", ("Sera", [Quiz sul Blocco 01 e un'impostazione su carta.])),
  giorno("Mar 29", "leggero", ("Sera", [Quiz sul Blocco 02 e un'impostazione su carta.])),
  giorno("Mer 30", "leggero", ("Sera", [Quiz sul Blocco 03 e un'impostazione su carta.])),
  giorno("Gio 31", "esercizi", ("Mattina", [Compito del 06/02/2025 a tempo.]), ("Pomeriggio", [Correzione e lacune.])),
  giorno("Ven 1", "esercizi", ("Mattina", [Compito del 09/09/2025 a tempo.]), ("Pomeriggio", [Correzione e lacune.])),
  giorno("Sab 2", "esercizi", ("Mattina", [Compito del 04/07/2023 a tempo.]), ("Pomeriggio", [Correzione e ripasso del blocco più debole.])),
  giorno("Dom 3", "esercizi", ("Mattina", [Compito del 03/07/2024 a tempo.]), ("Pomeriggio", [Correzione e domande orali con il tutor.])),
)

#settimana-notion("Settimana 4–10 gennaio", "Rifinitura. La data ufficiale dell'appello è ancora da verificare.",
  giorno("Lun 4", "leggero", ("Sera", [Quiz sul Blocco 04.])),
  giorno("Mar 5", "leggero", ("Sera", [Orale: Thévenin, Norton e Millman a voce.])),
  giorno("Mer 6", "leggero", ("Sera", [Orale: rifasamento e potenze. Se sei libero, aggiungi un Esercizio 2.])),
  giorno("Gio 7", "leggero", ("Sera", [Orale: Maxwell e correnti vorticose.])),
  giorno("Ven 8", "leggero", ("Sera", [Rileggi lacune.md.])),
  giorno("Sab 9", "esercizi", ("Mattina", [Ultimo compito a tempo: 05/06/2024.]), ("Pomeriggio", [Correzione.])),
  giorno("Dom 10", "leggero", ("Giornata", [Solo schede degli errori, poi stacca.])),
)
