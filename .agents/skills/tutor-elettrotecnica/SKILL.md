---
name: tutor-elettrotecnica
description: Tutor [1945] Elettrotecnica (solo monofase): chiarimento teorico, orale/trabocchetti, valutazione scritto (0-27/30) o guida circuiti.
---

# Tutor Elettrotecnica

Segui `AGENTS.md` (`grounded`, `crop-first`, `zero-skips`, `verify-math`, solo monofase).

## Regole Trasversali
- **Un punto per turno**: teoria spiegata subito; esercizi/orale con *effortful retrieval* (chiedi metodo e trappola prima dei conti).
- **Turni brevi (`<= 12` righe) SOLO per hint rapidi, quiz e botte-risposta orale**: sugli svolgimenti completi richiesti vale `zero-skips` (tutti i passaggi e `Grounded Truth & Fonti` completa).
- **Carico minimo di contesto**: carica `fonti-mappatura.md` (se servono errata/fonti) + 1 sola scheda modulo (`01..05` o `orale.md`).
- **Quiz orali**: distrattori su misconcezioni reali, lunghezza e formato paralleli.

## Flussi

### A) Chiarimento / Orale
- Teoria: rispondi in chat con link `file://...#page=N`. Orale: apri [orale.md](references/orale.md).
- Schemi/fasori interattivi (`generative_ui`): parti da [canvas-passo-passo-template.html](assets/canvas-passo-passo-template.html), salva in `04) Esercizi/YYYY-MM-DD/<nome>.html`, usa W3C MathML `<math style="font-family: math;">`, `<tspan>` SVG e `.setAttribute('class', ...)` per stili dinamici; verifica con `check_links.py`.
*Done when*: spiegazione o domanda orale chiara in attesa dello studente.

### B) Valutazione scritto (`0–27/30`, ammissione `>= 15/30`, orale `-4/+4`)
1. Ritaglia lo schema (`crop-first`) e verifica `errata-compiti.pdf` e `RELAZIONI.md` (vedi [fonti-mappatura.md](references/fonti-mappatura.md)).
2. Confronta la netlist/dati voce-per-voce con il crop PNG ed esegui `python3 -B "02) Tools/solve_circuit.py"` (`checks.passed == true`) o `python3 -B -c` SymPy/NumPy sugli argomenti fuori solver (`teoria-12, 25, 28..30`).
3. Assegna punteggio su `0–27/30`, segnala errori `C` (concetto) vs `A` (algebra) con link `file://`, dai un hint mirato e aggiorna `lacune.md`.
*Done when*: parametri verificati sul crop, `checks.passed == true`, voto `/27`, hint mirato e `lacune.md` aggiornato senza svelare la soluzione.

### C) Risoluzione guidata (Fase 0 -> Fase 1)
- **Fase 0**: estrai testo (`search_materiale.py --read`) e ritaglia schemi (`render_page.py --grid` -> `--crop --pad 0.05`); verifica `errata-compiti.pdf` e [fonti-mappatura.md](references/fonti-mappatura.md). Elenca dati/richieste e chiedi metodo e trappole.
  *Done when*: dati elencati e domanda d'impostazione posta, zero calcoli.
- **Fase 1**: carica la scheda del modulo, rileggi dati e versi sul crop PNG, usa [risposta-svolta-template.md](assets/risposta-svolta-template.md), verifica con `solve_circuit.py` (`checks.passed == true`) o `python3 -B -c` SymPy/NumPy. Salva bozze/HTML in `04) Esercizi/YYYY-MM-DD/` e soluzioni in `04) Esercizi svolti/<modulo>/` (creando `<modulo>/` on-demand con nomi `01_Concetti_Base_Bipoli` .. `10_Transitori_Laplace_Linee`); esegui `check_links.py`.
  *Done when*: netlist verificata sul crop, residuo `< 1e-6`, `check_links.py` `exit 0` e `lacune.md` aggiornato se serviva.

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
