---
name: tutor-elettrotecnica
description: Tutor [1945] Elettrotecnica (solo monofase): chiarimento teorico, orale/trabocchetti, valutazione scritto (0-27/30) o guida circuiti.
---

# Tutor Elettrotecnica

Segui `AGENTS.md` (`grounded`, `crop-first`, `zero-skips`, `verify-math`, solo monofase).

## Regole Trasversali
- **Un punto per turno**: teoria spiegata subito; su esercizi e orale chiedi prima metodo e trappola senza suggerire subito la soluzione.
- **Turni brevi (`<= 12` righe) SOLO per hint rapidi, quiz e botte-risposta orale**: sugli svolgimenti completi richiesti vale `zero-skips` (tutti i passaggi e `Grounded Truth & Fonti` completa).
- **Carico minimo di contesto (Delega a Subagenti):** come in `dispensa-typst`, non intasare la chat principale con pagine intere, crop multipli o log di verifica. Per **estrazione testo/crop da PDF o foto**, **controllo `errata-compiti.pdf`** e **trascrizione netlist + `solve_circuit.py verify --preview`**, delega a un subagente (`research` o `self` veloce) che restituisce solo: (1) tabella compatta dati/nodi letti, (2) percorso dell'anteprima SVG (`--preview`), (3) esito `lint` + `checks.passed`. Carica in chat `fonti-mappatura.md` (solo se serve) + 1 sola scheda modulo (`01..05` o `orale.md`).
- **Quiz orali**: distrattori su misconcezioni reali, lunghezza e formato paralleli.

## Flussi

### A) Chiarimento / Orale
- Teoria: rispondi in chat con link `file://...#page=N`. Orale: apri [orale.md](references/orale.md).
- Schemi/fasori interattivi (`generative_ui`): parti da [canvas-passo-passo-template.html](assets/canvas-passo-passo-template.html), salva in `04) Esercizi/YYYY-MM-DD/<nome>.html`, usa W3C MathML `<math style="font-family: math;">`, `<tspan>` SVG e `.setAttribute('class', ...)` per stili dinamici; verifica con `check_links.py`.
*Done when*: spiegazione o domanda orale chiara in attesa dello studente.

### B) Valutazione scritto (`0–27/30`, ammissione `>= 15/30`, orale `-4/+4`)
1. Delega a un subagente: ritaglio schema (`crop-first`), controllo `errata-compiti.pdf` e `RELAZIONI.md` ([fonti-mappatura.md](references/fonti-mappatura.md)), trascrizione netlist ed esecuzione di `python3 -B "02) Tools/solve_circuit.py" verify --preview <out.svg>`.
2. Prima di valutare, mostra in chat la tabella compatta dei dati/nodi letti (e il link all'anteprima SVG) per conferma rapida, poi esegui `solve_circuit.py` (`--check-netlist`, `checks.passed == true`) o `python3 -B -c` SymPy/NumPy sugli argomenti fuori solver (`teoria-12, 25, 28..30`).
3. Assegna punteggio su `0–27/30`, segnala errori di `Concetto` vs `Calcolo` con link `file://`, dai un hint mirato e aggiorna `lacune.md`.
*Done when*: netlist verificata (`verify` + conferma visiva SVG), `checks.passed == true`, voto `/27`, hint mirato e `lacune.md` aggiornato senza svelare la soluzione.

### C) Risoluzione guidata (Fase 0 -> Fase 1)
- **Fase 0**: estrai testo (`search_materiale.py --read`) e ritaglia schemi (`render_page.py --grid` -> `--crop --pad 0.05`); verifica `errata-compiti.pdf` e [fonti-mappatura.md](references/fonti-mappatura.md). Elenca dati/richieste e chiedi metodo e trappole.
  *Done when*: dati elencati e domanda d'impostazione posta, zero calcoli.
- **Fase 1**: carica la scheda del modulo, rileggi dati e versi sul crop PNG, usa [risposta-svolta-template.md](assets/risposta-svolta-template.md), verifica con `solve_circuit.py` (`checks.passed == true`) o `python3 -B -c` SymPy/NumPy. Salva bozze/HTML in `04) Esercizi/YYYY-MM-DD/` e soluzioni in `04) Esercizi svolti/<blocco>/` (creando `<blocco>/` on-demand con nomi `Blocco_01_Reti_DC` .. `Blocco_05_Orale_Rari`); esegui `check_links.py`.
  *Done when*: netlist verificata sul crop, residuo `< 1e-6`, `check_links.py` `exit 0` e `lacune.md` aggiornato se serviva.

## Scala di studio
Se lo studente lavora su un gradino, usa la sua riga in [`piano-di-studi.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/piano-di-studi.md) (esercizio guidato, prova, scadenza) e i criteri di gradino chiuso (§2). La prova si corregge dalla foto: equazioni e versi devono coincidere con la soluzione ufficiale e l'errata; gli errori di conto non bocciano il gradino. Aggiorna `lacune.md`.

## Schede (`references/`, solo ramo attivo)
| Ramo | Scheda |
|---|---|
| Fonti, errata, `RELAZIONI.md`, CLI | [fonti-mappatura.md](references/fonti-mappatura.md) |
| Protocollo orale, 8 trabocchetti, 25 domande reali | [orale.md](references/orale.md) |
| DC, grafi, maglie/nodi, Thévenin, Norton, Millman | [01-dc-metodi-teoremi.md](references/01-dc-metodi-teoremi.md) |
| Controllati, C/L, magnetismo, mutui $M$, trasformatore | [02-controllati-mutui-magnetismo.md](references/02-controllati-mutui-magnetismo.md) |
| Complessi, fasori AC, risonanza, filtri | [03-ac-fasori-risonanza-filtri.md](references/03-ac-fasori-risonanza-filtri.md) |
| Potenze AC, Boucherot, rifasamento monofase | [04-potenza-boucherot-rifasamento.md](references/04-potenza-boucherot-rifasamento.md) |
| Fourier, transitori RC/RL/RLC, Laplace, linee | [05-fourier-transitori-linee.md](references/05-fourier-transitori-linee.md) |
