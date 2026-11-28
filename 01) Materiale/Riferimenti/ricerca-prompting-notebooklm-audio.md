# Ricerca sul Prompting di NotebookLM Audio — `[1945]` Elettrotecnica

> Cosa è documentato (e cosa no) sul campo **Customize** dell'Audio Overview di NotebookLM, sulla lettura vocale di formule e simboli, sui formati e sulle lunghezze, per scrivere prompt audio in italiano dalle dispense del repo. Data di lettura di tutte le fonti: **`2026-11-28`**.
>
> **Legenda:** **[UFFICIALE]** = Help Center Google o blog.google firmato dal team; **[COMMUNITY]** = autore o testata con nome e data, non Google; **`unverified`** = nessuna fonte trovata.
>
> **Nota sul nome:** nel `2026` le pagine dell'Help Center sono intitolate *"Gemini Notebook Help"* (es. *"Generate Audio Overview in Gemini Notebook"*), ma gli URL restano `support.google.com/notebooklm/...`. In questo file usiamo "NotebookLM".

---

## 1. Limite di caratteri dei campi di istruzioni

### 1.1 Campo **Customize** dell'Audio Overview
- **[UFFICIALE]** L'Help Center dice solo che nel pannello di generazione si può inserire un prompt per concentrarsi su argomenti specifici o regolare il livello di competenza. **Nessun limite di caratteri è pubblicato** (Google, *Generate Audio Overview in NotebookLM*, letta `2026-11-28`).
- **[UFFICIALE]** Il blog di lancio della personalizzazione descrive il campo come un "bigliettino" passato agli host prima della diretta, senza indicare limiti (Spielman & King, blog.google, `2024-10-17`).
- **[COMMUNITY]** Alex Lawsen (*Speculative Decoding*, Substack, `2025-04-21`) riporta di aver scoperto un **limite di `500` caratteri** nel prompt dell'Audio Overview e di aver dovuto accorciare il proprio testo.
- **[COMMUNITY]** NotebookLM Guide (sito indipendente, autore non indicato, aggiornato `2026-10-11`) elenca il limite del campo Audio Overview come **"Not published"**. Diverse guide `2026` di autori non verificabili ripetono ancora `500` caratteri; nessuna cita una fonte Google.
- **Il nostro `~1000` caratteri:** **`unverified`**. Nessuna fonte, ufficiale o di community, riporta `1000`. Indizio locale (non è una fonte esterna): il prompt attuale in [`01-prompt-audio-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/01-prompt-audio-notebooklm.md) misura **`918` caratteri** (conteggio con `python3`, `2026-11-28`). Se viene incollato per intero senza troncamento, il limite reale oggi è **almeno `918`** e quindi superiore ai `500` di aprile `2025`. Va verificato a mano nell'app (incollare un testo di `1500` caratteri e vedere dove si ferma).
- **È cambiato nel tempo?** Probabilmente sì (`500` nel `2025` secondo Lawsen → oltre `500` oggi se l'indizio locale regge), ma **nessun annuncio Google documenta un aumento** per il campo Audio: `unverified`.

### 1.2 Campo **Configure notebook / Configure chat** (chat)
- **[UFFICIALE]** Dal `2025-10-29` la chat si può personalizzare con un obiettivo, una voce o un ruolo tramite l'icona di configurazione (Anuja Agrawal, Senior Staff Lead NotebookLM, blog.google, `2025-10-29`). L'Help Center descrive le opzioni *Default / Custom* e la lunghezza della risposta, **senza limite di caratteri** (Google, *Use chat in NotebookLM*, letta `2026-11-28`).
- **[COMMUNITY]** Jay Bonggolto (Android Authority, `2025-12-05`) riporta il passaggio da **`500` a `10.000` caratteri** nel campo personalizzato di "Configure notebook", confermato secondo l'articolo da un post del team NotebookLM su X. Il post originale non è stato letto direttamente: la cifra resta di fonte giornalistica.
- **La configurazione chat si applica anche all'audio?** Shareuhack (`2026-03-13`, aggiornato `2026-10-01`; articolo scritto da agenti AI senza revisione umana dichiarata) afferma che la persona a livello di notebook vale anche per gli output dello Studio, Audio Overview inclusa. **Nessuna fonte Google lo conferma: `unverified`.**

---

## 2. Linee guida ufficiali sulla pronuncia di formule e simboli
- **[UFFICIALE] Non esistono.** Né l'Help Center né i post blog.google letti (`2024-09-11`, `2024-10-17`, `2025-04-29`, `2025-08-25`, `2025-10-29`) contengono indicazioni su come il text-to-speech legge frazioni, pedici, derivate, integrali, unità di misura, lettere greche o decimali. L'Help Center ricorda solo che gli Audio Overview **possono contenere imprecisioni o glitch audio** e vanno verificati sulle fonti.
- **[UFFICIALE, non audio]** Il rendering LaTeX nativo annunciato per NotebookLM riguarda Chat, Flashcard e Quiz (Neowin, testata, che riporta l'annuncio); **nessuna fonte lo estende all'audio**.
- **[COMMUNITY]** La regola più solida resta quella della narrazione professionale di testi matematici: in audio l'ordine delle operazioni e le parentesi non si "vedono", quindi vanno dette a parole (es. "a meno b, tutto fratto c") (Narrator's Roadmap, *How to say numbers and mathematical symbols and equations*, autore e data non verificati → `unverified` come fonte primaria).
- **[COMMUNITY]** Una guida su DEV Community (autore "Gary", data non verificata) consiglia, per gli audio non in inglese, di riscrivere i termini difficili **direttamente nella fonte** o aggiungere un suggerimento di pronuncia. Efficacia non misurata: `unverified`.
- **Conclusione:** qualunque regola di lettura delle formule è **pratica nostra**, da validare ascoltando l'audio generato.

---

## 3. Altre tecniche di prompting

| Tecnica | Stato | Fonte |
| :--- | :--- | :--- |
| Concentrarsi su argomenti specifici e regolare il livello di competenza | **[UFFICIALE]** | Help Center *Generate Audio Overview*; blog.google `2024-10-17` |
| Vedere il prompt usato per un audio già generato ("View custom prompt" dal menu ⋮ nello Studio) | **[UFFICIALE]** | Help Center *Generate Audio Overview* |
| Lingua di output italiana: impostazioni → **Output Language**; audio e chat seguono la lingua scelta; default = lingua dell'account Google | **[UFFICIALE]** | Chen & Fox, blog.google `2025-04-29`; Help Center |
| Audio in `80+` lingue con la stessa profondità dell'inglese | **[UFFICIALE]** | Sam Dealy, blog.google `2025-08-25`; Help Center |
| Modalità interattiva (fare domande agli host) solo in inglese | **[UFFICIALE]** | Help Center *Generate Audio Overview* |
| Definire ruoli degli host (es. esperto + studente curioso) | **[COMMUNITY]** pratica diffusa, nessuna documentazione Google che garantisca il rispetto dei ruoli | `unverified` |
| Struttura dell'episodio in fasi numerate | **[COMMUNITY]**; Lawsen (`2025-04-21`) mostra che un prompt dettagliato porta l'episodio da `~12` a `~30` minuti su un paper tecnico | Lawsen, Substack |
| Selezionare solo alcune fonti nel pannello Sources per limitare l'audio a una dispensa | Comportamento atteso ma **non letto esplicitamente** nella pagina Audio dell'Help Center | `unverified` |
| Evitare elenchi puntati nel prompt | Nessuna fonte | `unverified` |
| Glossario di pronuncia nel prompt o nella fonte | Solo consiglio di community (DEV Community) | `unverified` |
| **Fonte "istruzioni" separata** per aggirare il limite di caratteri | **Non documentato**: nessuna fonte Google né di community con nome e data dimostra che gli host la trattino come istruzioni invece che come contenuto da discutere. Rischio concreto: gli host possono "commentare" il documento di istruzioni come se fosse materiale di studio | `unverified` |

---

## 4. Formati e lunghezze

| Formato | Cosa fa (Help Center) | Introdotto |
| :--- | :--- | :--- |
| **Deep Dive** (default) | Due host scompongono e collegano gli argomenti delle fonti in una conversazione vivace | `2024-09-11` (Biao Wang, blog.google; allora solo inglese) |
| **Brief** | Un solo speaker riassume i punti chiave in **meno di 2 minuti** | `2025-09-02` |
| **Critique** | Due host danno una valutazione costruttiva del materiale (es. saggio, design doc) | `2025-09-02` |
| **Debate** | Due host fanno un dibattito formale con botta e risposta | `2025-09-02` |

- **Data dei nuovi formati:** post dell'account ufficiale @NotebookLM su X del `2025-09-02`, riportato da Abner Li (9to5Google, `2025-09-02`). Il post blog.google dedicato non è stato trovato: data **[COMMUNITY]** con rimando a post ufficiale.
- **Lunghezze:** *Shorter / Default / Longer* (Help Center). L'Help Center indica che **Longer è solo in inglese**. Introdotte a maggio `2025` (9to5Google, `2025-05-23`; post @NotebookLM del `2025-05-20` con durate indicative `~5+`, `~10+`, `~20+` minuti, letto solo tramite la testata). Dal `2025-08-25` la personalizzazione della lunghezza vale per tutte le lingue (blog.google, Sam Dealy), in apparente contrasto con la nota "Longer English only" dell'Help Center: **contrasto non risolto**.
- **[COMMUNITY]** Secondo la stampa del lancio, Critique e Debate offrono solo *Shorter/Default* e Brief non ha scelta di lunghezza: non confermato dall'Help Center → `unverified`.
- **Per noi:** **Deep Dive + Default** (italiano) è l'unica combinazione documentata che garantisce due voci e profondità piena; **Debate** può servire per i "trabocchetti" (es. convenzione utilizzatore vs generatore); **Brief** come ripasso flash prima dell'orale.

---

## Raccomandazioni operative per i prompt audio del repo
Regole nostre (nessuna è documentata da Google): vanno verificate ascoltando il primo audio di ogni blocco.

1. **Budget caratteri:** tenere il prompt Customize **sotto `900` caratteri** finché non si verifica il limite reale in app; se il test conferma `500`, usare la versione corta (ruoli + struttura + 1 riga sulla pronuncia).
2. **Niente fonte-istruzioni come scorciatoia:** non affidare regole critiche a un documento caricato come fonte. Le regole di pronuncia vanno invece **scritte già "a parole" nella dispensa** (es. un riquadro *"Come si legge"*), così gli host le trovano come contenuto.
3. **Grandezze con il nome fisico, non con la lettera:**
   - `V_AB` → "la tensione tra A e B" (non "vu con a bi").
   - `R·I` → "la resistenza per la corrente" (non "erre per i").
   - `I_1`, `V_C` → "la corrente uno", "la tensione sul condensatore".
   - `Z_eq` → "l'impedenza equivalente"; `V_th`, `R_th` → "la tensione di Thévenin", "la resistenza di Thévenin".
4. **Operazioni dette per esteso, con le parentesi esplicite:** `V/(R1+R2)` → "la tensione divisa per la somma di erre uno ed erre due".
5. **Derivate e integrali col senso fisico:** `L·di/dt` → "l'induttanza per la derivata della corrente nel tempo"; `dΦ/dt` → "la derivata del flusso nel tempo"; `∫ i dt` → "l'integrale della corrente nel tempo, cioè la carica".
6. **Tempo e transitori:** `t = 0⁺` → "subito dopo la chiusura dell'interruttore"; `τ = R·C` → "la costante di tempo, pari a erre per ci"; `e^(−t/τ)` → "un esponenziale che decade con costante di tempo tau".
7. **Fasori e monofase:** `V̄` → "il fasore della tensione"; `V_eff` → "il valore efficace della tensione"; `j` → "l'unità immaginaria j"; `cos φ` → "il fattore di potenza, coseno di fi".
8. **Lettere greche in italiano:** ω "omega", φ "fi", τ "tau", Φ "flusso" (preferire il nome fisico), μ "mu".
9. **Unità sempre per esteso, mai abbreviate:** "10 ohm", "5 volt", "2 ampere", "100 microfarad", "50 hertz", "3 kilowatt", "4 kilovoltampere reattivi".
10. **Numeri con la virgola italiana:** `0.47` → "zero virgola quarantasette"; potenze di dieci con il prefisso (`4,7·10⁻³ A` → "4,7 milliampere").
11. **Segni e versi:** dire sempre la convenzione ("con la convenzione degli utilizzatori, la potenza assorbita è positiva") e il verso ("la corrente entra dal morsetto positivo").
12. **Pochi numeri:** nel podcast restano solo i valori che servono a capire (ordini di grandezza, `t → ∞`, `ω → 0`); i conti completi stanno nella dispensa.

---

## Grounded Truth & Fonti
- **[UFFICIALE]** Google, *Generate Audio Overview in NotebookLM* (Help Center, titolo attuale *"… in Gemini Notebook"*), https://support.google.com/notebooklm/answer/16212820 — data di pubblicazione non indicata; letta `2026-11-28`.
- **[UFFICIALE]** Google, *Use chat in NotebookLM* (Help Center), https://support.google.com/notebooklm/answer/16179559 — data non indicata; letta `2026-11-28`.
- **[UFFICIALE]** Biao Wang, *NotebookLM now lets you listen to a conversation about your sources*, blog.google, https://blog.google/technology/ai/notebooklm-audio-overviews/ — `2024-09-11`; letta `2026-11-28`.
- **[UFFICIALE]** Jason Spielman & Oliver King, *New in NotebookLM: Customizing your Audio Overviews and introducing NotebookLM Business*, blog.google, https://blog.google/technology/ai/notebooklm-update-october-2024/ — `2024-10-17`; letta `2026-11-28`.
- **[UFFICIALE]** Michael Chen & Arielle Fox, *NotebookLM Audio Overviews are now available in over 50 languages*, blog.google, https://blog.google/technology/google-labs/notebooklm-audio-overviews-50-languages/ — `2025-04-29`; letta `2026-11-28`.
- **[UFFICIALE]** Sam Dealy, *NotebookLM's Video Overviews are now available in 80 languages*, blog.google, https://blog.google/technology/google-labs/notebook-lm-audio-video-overviews-more-languages-longer-content/ — `2025-08-25`; letta `2026-11-28`.
- **[UFFICIALE]** Anuja Agrawal, *Chat in NotebookLM: A powerful, goal-focused AI research partner*, blog.google, https://blog.google/technology/google-labs/notebooklm-custom-personas-engine-upgrade/ — `2025-10-29`; letta `2026-11-28`.
- **[COMMUNITY]** Alex Lawsen, *NotebookLM podcasts, but good*, Speculative Decoding (Substack), https://lawsen.substack.com/p/notebooklm-podcasts-but-good — `2025-04-21`; letta `2026-11-28`.
- **[COMMUNITY]** Abner Li, *NotebookLM rolling new Audio Overview formats: Brief, Critique & Debate*, 9to5Google, https://9to5google.com/2025/09/02/notebooklm-audio-overview-debate/ — `2025-09-02`; letta `2026-11-28` (incorpora il post @NotebookLM su X dello stesso giorno).
- **[COMMUNITY]** 9to5Google, *NotebookLM Audio Overviews add 'Length' control*, https://9to5google.com/2025/05/23/notebooklm-audio-overviews-length/ — `2025-05-23`; letta solo tramite risultati di ricerca (`2026-11-28`).
- **[COMMUNITY]** Jay Bonggolto, *Google blows past NotebookLM's biggest chat limitation*, Android Authority, https://www.androidauthority.com/notebooklm-chat-customization-upgrade-3622570/ — `2025-12-05`; letta `2026-11-28`.
- **[COMMUNITY]** NotebookLM Guide, *NotebookLM Limits 2026*, https://notebooklm-guide.com/notebooklm-system-limits-benchmarks/ — `2026-10-11`, autore non indicato; letta `2026-11-28`.
- **[COMMUNITY]** Shareuhack, *NotebookLM advanced guide 2026*, https://www.shareuhack.com/en/posts/notebooklm-advanced-guide-2026 — `2026-03-13` (agg. `2026-10-01`), scritto da agenti AI; letta `2026-11-28`.
- **[COMMUNITY]** Neowin, *Google's NotebookLM now supports native LaTeX rendering*, https://www.neowin.net/news/googles-notebooklm-now-supports-native-latex-rendering/ — data non verificata; letta solo tramite risultati di ricerca.
- **Locale:** conteggio di `918` caratteri del prompt in [`01-prompt-audio-notebooklm.md`](file:///Users/giuseppetrimarchi/Documents/Github/Elettrotecnica/05%29%20Prompt/01-prompt-audio-notebooklm.md) eseguito con `python3` il `2026-11-28`.
- **`unverified`:** limite reale attuale del campo Customize audio (nessuna cifra ufficiale; `~1000` non trovato in nessuna fonte); aumento del limite audio nel tempo; trasferimento della persona chat all'audio; efficacia della fonte-istruzioni; efficacia di glossari di pronuncia; rispetto dei ruoli degli host; lunghezze disponibili per Critique/Debate/Brief; nessuna fonte misura la qualità della lettura di formule in italiano.
