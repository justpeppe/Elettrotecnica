# Esempi reali di prompt per Quiz su NotebookLM (GitHub, Reddit, librerie community)

Raccolta di prompt reali e verificati condivisi da utenti su **GitHub**, **Reddit (`r/notebooklm`, `r/StudentNurse`, `r/srna`)** e **Kortex Prompt Library**, distinti tra:
- **`Studio -> Quizzes -> Customize`** (campo *What should the quiz focus on?* / istruzioni `studio_generate`)
- **`NotebookLM Chat`** (prompt in chat per avere controllo su distrattori, livelli cognitivi, formato d'esame e correzione iterativa)

> **Nota onesta su GitHub:** nei repository generalisti più noti di prompt per NotebookLM (`GMartin-Data/notebooklm-prompts`, `ljinkai/awesome-notebooklm`, `serenakeyitan/awesome-notebookLM-prompts`, `notebooklmguide-source/notebooklm-prompts`) **non** esistono template dedicati a `Studio -> Quizzes -> Customize` (coprono Audio, Video, Slide Deck, Infographic o Study Guide in Chat). L'unico esempio esplicito trovato su GitHub per `Studio -> Quizzes -> Customize` è in `mohantyajitesh/claude_notebooklm_integrator`.

---

## 1. GitHub — `Studio -> Quizzes -> Customize`

### 1.1 `mohantyajitesh/claude_notebooklm_integrator` — Quiz di comprensione architetturale + Grounding Preamble
- **Fonte:** GitHub, [`plugins/notebooklm-course/skills/repo-teardown-to-course/course_templates.md`](https://github.com/mohantyajitesh/claude_notebooklm_integrator/blob/main/plugins/notebooklm-course/skills/repo-teardown-to-course/course_templates.md)
- **Contesto:** `Studio -> Quizzes -> Customize` (passato come `focus` a `studio_generate`).
- **Problema risolto:** evita domande banali da memorizzazione superficiale ("grepping a single line"), impedisce il *prior-blending* (mescolare il gergo delle fonti con significati generici esterni) e forza la sintesi tra almeno due fonti.

**Grounding preamble (preposto alle istruzioni di Studio):**
```text
Context you must honor: {thesis}
Terminology contract: {glossary}. Expand acronyms ONLY as defined here, even if another expansion is more common in industry usage. Overloaded terms mean what this repository says they mean, not what they usually mean.
Use the repository's own vocabulary and structure; do not introduce frameworks, taxonomies, or plane/layer models that do not appear in the sources. If the sources are thin for any requested section, write a short section — do not infer, generalize, or pad from general knowledge.
```

**Prompt Quiz (`Studio -> Quizzes -> Customize`):**
```text
Generate a quiz testing whether {audience} understood the {repo} architecture, not trivia. Target: the responsibility of each core module, the flow of a typical operation across layers, why the key design decisions were made, and what the main abstractions are for. Avoid questions answerable by grepping a single line; prefer questions that require connecting two or more sources.
```

---

## 2. GitHub — `NotebookLM Chat`

### 2.1 `SUDARSHANCHAUDHARI/QuizCraftQANotebookLM` — Quiz MCQ per preparazione esame ISTQB
- **Fonte:** GitHub, [`prompts/multiple_choice.md`](https://github.com/SUDARSHANCHAUDHARI/QuizCraftQANotebookLM/blob/main/prompts/multiple_choice.md)
- **Contesto:** `NotebookLM Chat` (workflow manuale per esami di certificazione).
- **Problema risolto:** impone formato d'esame rigoroso, spiegazione sintetica e riferimento esatto alla sezione del syllabus; nei *Tips* del file suggerisce di aggiungere `Focus on application and analysis level (Bloom's taxonomy level 3-4)` per alzare la difficoltà.

```text
From the uploaded ISTQB syllabus, generate 10 multiple choice questions based on [CHAPTER/TOPIC].

For each question:
- Write a clear, exam-style question
- Provide 4 options (A, B, C, D)
- Mark the correct answer
- Add a brief explanation (1-2 sentences) of why the answer is correct
- Reference the syllabus section number

Format each question as:
Q1. [Question text]
A) ...
B) ...
C) ...
D) ...
Answer: [Letter]
Explanation: [Why this is correct]
Section: [e.g. 1.3.2]
```

### 2.2 `GMartin-Data/notebooklm-prompts` — Complete Study Guide Generator (con quiz finale)
- **Fonte:** GitHub, [`templates/productivity/complete-study-guide-generator.md`](https://github.com/GMartin-Data/notebooklm-prompts/blob/main/templates/productivity/complete-study-guide-generator.md)
- **Contesto:** `NotebookLM Chat`.
- **Problema risolto:** genera un kit completo di ripasso (concetti chiave, flashcards, domande aperte, 10 MCQ con chiave separata alla fine).

```text
Act as a dedicated tutor. Based on all the study materials provided for the topic of [TOPIC], create a "Complete Study Guide Kit" that includes:

**1. Summary of Key Concepts:**
- Explain the 3-5 most important ideas of this topic
- For each one, provide a simple explanation and a specific example from the materials

**2. Terminology Flashcards:**
- Create a list of 10 important terms and their short definitions
- Present them as "Term: Definition"

**3. Practice Questions:**
- Write 5 long-form essay questions that could be on the exam, covering different parts of the topic
- Write a 10-question multiple-choice quiz (with 4 options: A, B, C, D) to quickly test knowledge

**4. Provide an Answer Key:**
- At the very end, provide the answers for the 10 multiple-choice questions

**5. Study Tips:**
- Based on the complexity of this topic, suggest the best way to study it
- Estimate how many hours are needed to master this topic
```

---

## 3. Reddit (`r/notebooklm`, `r/StudentNurse`, `r/srna`)

> **Nota sulla fonte:** Reddit restituisce `HTTP 403` alle richieste HTTP dirette; i testi seguenti sono quelli indicizzati e citati nei risultati `search_web` su `reddit.com/r/notebooklm`.

### 3.1 Anti-distrattori ovvi ("Too Easy" fix)
- **Fonte:** `r/notebooklm` (via `search_web` su `site:reddit.com/r/notebooklm "quiz" prompt` / `"customize" quiz`)
- **Contesto:** `Studio -> Quizzes -> Customize` (abbinato a difficoltà *Hard*) o `NotebookLM Chat`.
- **Problema risolto:** nei quiz standard di NotebookLM la risposta corretta spicca subito; questo prompt forza distrattori plausibili.

```text
Write a difficult [X]-question quiz. Make sure the incorrect responses (the distractors) are as convincing as possible. Make sure the distractors are not obviously wrong.
```

### 3.2 Esami di certificazione a più livelli (1st / 2nd / 3rd order) e copertura uniforme delle fonti
- **Fonte:** `r/notebooklm` / `r/srna` (via `search_web`)
- **Contesto:** `NotebookLM Chat`.
- **Problema risolto:** distribuisce equamente le domande tra tutte le fonti selezionate e mescola domande di livello 1° (richiamo), 2° (applicazione) e 3° (analisi/sintesi multi-step), con *rationale* posticipato.

```text
Give me a [X]-question quiz in [insert exam style, e.g., NCE / board] style with a combination of multiple choice options and select-all-that-apply from the selected sources. Give the answers and rationale after the quiz. Please make the questions assorted level 1st, 2nd, and 3rd order difficulty. Please choose an equal amount of questions from every source.
```

### 3.3 Anti-indizio lessicale nei distrattori
- **Fonte:** `r/StudentNurse` / `r/notebooklm` (via `search_web`)
- **Contesto:** `NotebookLM Chat`.
- **Problema risolto:** impedisce che la risposta giusta sia deducibile solo dalla formulazione ("wording alone") e obbliga a confrontare opzioni tutte plausibili.

```text
Make questions challenging but fair: Correct answers should not be obvious from wording alone. Use clinically plausible distractors that require me to know why one answer is better than the others.
```

### 3.4 Vincolo stretto sul numero di domande e target professionale
- **Fonte:** `r/notebooklm` (via `search_web`)
- **Contesto:** `NotebookLM Chat` o `Studio -> Quizzes -> Customize`.
- **Problema risolto:** contrasta la tendenza di NotebookLM a generare meno domande del richiesto e alza il taglio tecnico.

```text
The quiz must have [X] questions. This quiz is for [insert target audience, e.g., master electricians / advanced students] who must pass a high-level certification. Please include technical, high-yield questions that a professional in this field should know.
```

---

## 4. Kortex Prompt Library (`kortex-notebooklm.com`)

- **Fonte:** Kortex, [`https://www.kortex-notebooklm.com/prompts/quiz`](https://www.kortex-notebooklm.com/prompts/quiz) (versione Markdown letta direttamente da `https://www.kortex-notebooklm.com/prompts/quiz.md`, aggiornata al 5 novembre 2026)
- **Contesto:** `NotebookLM Chat`.

### 4.1 Prompt principale (Mix formati + Bloom + Distrattori su misconcezioni + Answer key separata)
- **Problema risolto:** bilancia richiamo/comprensione/applicazione, usa errori concettuali reali delle fonti come distrattori (mai opzioni assurde/scherzose) e nasconde le soluzioni in fondo con citazione esatta della fonte.

```text
Write a practice quiz on [TOPIC] from the selected sources only. - 15 questions: about half multiple choice with 4 options, a quarter true or false, the rest short answer. - Difficulty: a third recall, a third understanding, a third applying an idea to a new case. - Make the wrong options plausible: use misconceptions the sources mention or near-miss facts, never joke answers. - Number the questions and do not show any answers under them. After the last question, add an "Answer key" section with the correct answer, a one-sentence explanation and the source each answer comes from.
```

### 4.2 Follow-up di correzione e recupero lacune
```text
Here are my answers: {{my answers}}. Mark each one right or wrong, explain every mistake using the sources, then write 5 new questions on the topics I got wrong.
```

### 4.3 Variazione "Match the real exam" (usare una traccia d'esame come formato)
- **Problema risolto:** permette di caricare una vecchia prova d'esame/linee guida come *template* di formato e generare una simulazione inedita sui propri appunti.

```text
Using the past paper or exam guidelines among the selected sources as the format, and the other sources as content, write a new practice exam on {{topic}} with the same question types, number of questions and mark scheme. Put the mark scheme at the end.
```

### 4.4 Variazione "One question at a time" (tutor adattivo)
```text
Quiz me on {{topic}} from the selected sources, one question at a time. Wait for my answer before you continue. After each answer, tell me if I am right, explain briefly with a citation, then ask the next question. Get harder when I am right and easier when I am wrong. Stop after 10 questions and give me my score.
```

---

## Grounded Truth & Fonti

- **GitHub (verificati via API / raw file):**
  - `mohantyajitesh/claude_notebooklm_integrator` — `plugins/notebooklm-course/skills/repo-teardown-to-course/course_templates.md`
  - `SUDARSHANCHAUDHARI/QuizCraftQANotebookLM` — `prompts/multiple_choice.md`, `prompts/true_false.md`
  - `GMartin-Data/notebooklm-prompts` — `templates/productivity/complete-study-guide-generator.md` (verificato anche che non contiene cartella `studio/quiz/`)
  - `ljinkai/awesome-notebooklm`, `serenakeyitan/awesome-notebookLM-prompts`, `notebooklmguide-source/notebooklm-prompts` (verificati: nessun template specifico per `Studio -> Quizzes -> Customize`)
- **Kortex Prompt Library (verificato via fetch diretto):**
  - `https://www.kortex-notebooklm.com/prompts/quiz.md`
- **Reddit (verificati via `search_web`; accesso HTTP diretto bloccato con `403`):**
  - `r/notebooklm`, `r/StudentNurse`, `r/srna` (query su `site:reddit.com/r/notebooklm "quiz" prompt`, `"customize" quiz`, `"distractors"` / `"1st, 2nd, and 3rd order"`).
