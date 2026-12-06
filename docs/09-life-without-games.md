# 09. Life without games: what else OpenCode can do

OpenCode is an agent that lives in your terminal and can **read and write files
on your computer, run commands and write code**. Games are just one scenario.
With this very kit, and not a single engine involved, you can do all of the below.
(Ready prompts for each point — [examples/prompts-life.md](../examples/prompts-life.md).)

## 1. Documents and texts

- Digest a long PDF/text: short summary, bullet points, "what do I need to do".
- Rewrite a dry text in plain human language; shorten/expand; turn it into a table.
- Letters: polite refusal, request, reminder, congratulations — 2–3 variants.
- Resumes and cover letters tailored to a specific vacancy (paste the vacancy text).
- Translation with tone checks; spelling/style proofreading of big documents in chunks.
- Compare two versions of a contract/manual and show only the differences.

## 2. Spreadsheets and data

- Got a CSV/Excel export? The agent totals, deduplicates, builds monthly summaries
  and writes results back to a file.
- "Merge expenses from three statements into one table, sorted by date" — by script,
  not by hand.
- Charts from data: ask for an HTML page with a chart — it opens in the browser.
- A budget plan: income/expense table and where the money leaks.

## 3. Files and computer routine

The most underrated use. Example tasks (the agent writes and runs a script):

- "Rename all photos in this folder by shoot date: IMG_20240101_120000.jpg"
- "Find duplicate files by content and show the list — delete nothing without my confirmation"
- "Sort Downloads documents into folders: invoices, screenshots, documents"
- "Pack these txt.logs into a single CSV"
- "Back up the Documents folder with the date in the archive name"

**Important:** for mass operations, ask the agent to show a plan and the file list
first, not to act immediately. Deletion only after your "yes" (see Safety below).

## 4. Study and self-education

- Explain a topic "for a 12-year-old, then for an expert", with examples.
- A 30-day study plan for a language/topic with daily assignments.
- Check your problem solving: ask the agent to guide you step by step instead of
  giving the answer away.
- Flashcards (question/answer) generated from your notes.
- A mock-interview trainer: the agent asks vacancy-based questions and grades answers.

## 5. Work and projects (not games)

- Build a landing page, a simple form or a calculator — one HTML file.
- Write automation scripts: reports, list mailings, website checks.
- Understand foreign code: "explain this project in plain words, where's the entry
  point and what do I change".
- Help with GitHub: create a repo, polish the README, prepare a release (docs/11).
- Project plans: stages, deadlines, risks — like `producer`, for real life.

## 6. Life planning

- A day/week plan that respects your constraints (the agent accounts for
  travel time and sleep).
- A weekly shopping list from recipes, with a budget estimate.
- Trip prep: route, document checklist, phrasebook.
- A habit tracker: the agent keeps the table and shows weekly progress.

## 7. Home and hobbies

- Renovation math ("a 4×5 m room, 2.7 m ceiling — how much paint and baseboard").
- Recipes from what's already in your fridge, step by step.
- Gift ideas by budget and the person's interests.
- A post/ad/product-description text in your tone.
- Small apps for yourself: a book tracker, a unit converter, a list generator.

## How to work so results are good

1. **Give context:** "I'm a beginner", "budget 5000", "deadline Friday", "write in
   English, briefly".
2. **Ask for a plan first**, execution second: "show the plan and file list first,
   act after my OK".
3. **Verify by doing**, not by faith: open the created file, table, page.
4. **Iterate in small steps:** "now add…", "make section 2 shorter".
5. For long tasks, start a new session: the agent remembers only the current conversation.

## Safety in everyday life

- **Never paste keys or passwords into chat.** The OpenRouter key goes in via
  `/connect`, not into a prompt. A key in a prompt can land in session logs.
- **Back up before mass operations:** a folder copy / Git commit is cheaper than recovery.
- **Don't run scary commands blindly:** ask the agent to explain each dangerous
  command in plain words ("exactly what will be deleted?").
- **Personal documents** (IDs, bank statements) are safer with local Ollama:
  data never leaves your machine. With cloud models, don't upload anything
  whose disclosure would hurt you.
- The agent can be wrong about facts and numbers — verify important things
  (dates, sums, addresses) at the source.
