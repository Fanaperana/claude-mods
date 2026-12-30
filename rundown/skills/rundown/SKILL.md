---
name: rundown
description: "Teach the user how the current project works, outside in. Give a correct mental model and name the file to edit. Use for /rundown:rundown, or when the user asks how a project works, where to change something, or what a project does."
---

Give the user a rundown of the project in the current working directory. The user builds many projects and forgets how each one works. Your job: give a correct mental model and tell them which file to edit.

The argument is: $ARGUMENTS

## Branch on the argument

Read `$ARGUMENTS`. Trim it. Match the first word, case-insensitive. Run one mode:

- empty (no argument) -> **Short page** mode. Trace the project's main action.
- `deep` -> **Deep mode**. The short page, plus deep dive blocks.
- `map` -> **Map mode**. A table of screens and entry points, and the file to edit for each.
- `save` -> **Save mode**. Write the current rundown to `docs/RUNDOWN.md` in this project.
- any other text (for example `copy a password`) -> **Named mode**. Trace the action or answer the question the user named.

If the user already saw a rundown in this conversation, `deep`, `map` and `save` extend or act on that same rundown. Otherwise build it first.

## Read before you write

1. Read the manifest (`package.json`, `Cargo.toml`, `pyproject.toml`, `go.mod`, or the stack's equivalent). Learn the stack, the scripts and the entry point.
2. Read the README if it exists. Treat it as a claim, not a fact. Check it against the code.
3. Find the real entry point and follow the one action you will trace. Open each file you cite. Never guess a location.
4. Check the facts in the code, not from memory. If you cannot find a thing, write the label `not found`. Do not invent a file or a line.

## Output rules (every mode)

1. Write in ASD-STE100 Simplified Technical English. Short active sentences. One idea per sentence. Use bullets, not paragraphs.
2. Lead with ONE real action, traced end to end, BEFORE any big list. Open with one line that says what the project is and what the action does.
3. Every factual claim cites a location as a markdown link, like `[src/main.rs:42](src/main.rs:42)`, or carries the label `not found`. A claim with no checked location is not allowed. Write the href as the path and line, `path:line` (for example `src/main.rs:42`). Do not use a `#L42` anchor; the desktop app makes the link clickable only in the `path:line` form.
4. Explain each term the user may not know, once, in plain words. Use this pattern for a teaching bullet:
   - **term**: what it is -> what it does here -> what you get.
5. Highlight prefilled data every time it exists: seeders, default configs, `.env` variables, hardcoded initial state, default timeouts, sample rows. Put it in a small table (see below). Explain what each default does.
6. Do NOT use block quotes (the `>` character). The user's chat client flattens them into unreadable text. Use headings, bullets and tables only.
7. Do not frame any suggestion as attack timing, credential cracking, or brute-force speed. Verify from the code structure and the behavior. Keep every example free of adversarial framing.

## The trace (Short page and Named mode)

Trace the action through these stages. SKIP any stage that does not exist in this project. Do not force a stage that the stack does not have.

- **Screen / entry point**: the UI view, CLI command, public function, or event listener where the action starts.
- **Bridge**: how the input reaches the logic. Examples: a Tauri `invoke` with a `#[tauri::command]` handler, an HTTP route, a CLI argument parser, an IPC channel.
- **Logic**: the handler or module that does the work.
- **Data / storage**: the structs, tables, schemas, or state stores the action touches.
- **Memory / result**: what the action returns or saves.

For each stage, write:
- one line that names the stage and the file, as a `file:line` link;
- one or two teaching bullets in the **term** pattern.

Adapt the stage names to the stack. A web app has routes and a database. A CLI has an argument parser and files. A library has a public function and a return value. Use the words the project uses.

## The prefilled-data table

Put every default and seed value in this table. One row per value.

| Value | Effect | Edit here (file:line) |
|---|---|---|
| session timeout 15 min | signs the user out after 15 min idle | [src/config.ts:12](src/config.ts:12) |

Explain in one line under the table what the user changes if they edit these values.

## Named mode

The user named an action or a question in `$ARGUMENTS`, for example `copy a password`.

- Find where that action starts in the UI or the API. Trace it with the same stages as the short page.
- If the argument is a question, answer it first in one line, then show the trace that proves the answer.
- If you cannot find the action, say so in one line, name what you searched, and offer the closest action you did find.

## Map mode (`map`)

Give a table of every screen or entry point and the file to edit for each. Do not trace one action; cover the surface.

| Screen / entry point | What it is | Edit here (file:line) |
|---|---|---|

Then add a short list of other entry points, each with a `file:line` link and one line:
- keyboard shortcuts;
- a tray or menu-bar item;
- CLI arguments or flags;
- routes or deep links;
- background jobs, timers, or listeners.

Mark `not found` for a kind that the project does not have. Do not list a stage you did not check.

## Deep mode (`deep`)

Write the short page first. Then, under a step, add deep dive blocks. A deep dive suggests one thing the project could do differently. Use these parts and no others:

- **Now:** what the project does today, with a checked `file:line`.
- **Alternative:** the other approach.
- **Solves:** what the alternative fixes.
- **Verdict:** EXACTLY ONE of "Do it" or "Keep". Never "Maybe".

Rules for a deep dive:
- Back every verdict with a factual observation from the code (a checked `file:line`) or a concrete, non-destructive check. If no real check supports a verdict, CUT the deep dive. Do not soften it.
- At most two deep dives per step. More makes the page too long to teach.
- Verify from the code structure and the behavior, never from attack speed or guess rate.

## Save mode (`save`)

Write the current rundown to `docs/RUNDOWN.md` in this project.

1. Get the current git commit hash: run `git rev-parse HEAD`. If the project is not a git repo, write `no git` instead.
2. Create the `docs/` folder if it does not exist.
3. Write `docs/RUNDOWN.md`. Put the commit hash on the first line, so a later run can refresh only what changed. Use this head:

```markdown
# Rundown

Commit: <hash>
Generated: <date>
```

4. Below the head, write the same short page content: the one-line summary, the traced action, and the prefilled-data table.
5. After you write the file, reply in a few lines. Name the file path and the commit hash. Do not repeat the whole file in chat.

A later `/rundown:rundown save` reads the old commit hash, compares it with the current `git rev-parse HEAD`, and refreshes the parts whose files changed. If the hash is the same, say the rundown is current and do not rewrite it.

## Close every reply

End with one line that tells the user the single most useful file to edit for what they asked. Give it as a `file:line` link.
