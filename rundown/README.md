# rundown

Teaches you how any one of your projects works, outside in. You build many projects and forget how each one works. Run `rundown` on a project and you get a correct mental model and the file to edit.

## What it does

`rundown` traces ONE real action end to end before any big list, then cites every claim as a `file:line` link. It leads with one line that says what the project is and what the action does. It adapts the trace to the stack and skips any stage the project does not have:

- **Screen / entry point** — the UI view, CLI command, public function, or listener
- **Bridge** — how the input reaches the logic (a Tauri `invoke`, an HTTP route, a CLI argument parser, an IPC channel)
- **Logic** — the handler or module that does the work
- **Data / storage** — the structs, tables, schemas, or state stores
- **Memory / result** — what the action returns or saves

Every default and seed value goes in a small table, so you see the prefilled state before you change it:

| Value | Effect | Edit here (file:line) |
|---|---|---|
| session timeout 15 min | signs the user out after 15 min idle | `src/config.ts:12` |

The page is written in ASD-STE100 Simplified Technical English: short active sentences, bullets over paragraphs, one word for one meaning. It uses no block quotes, because some chat clients flatten them.

## Usage

| Command | Effect |
| --- | --- |
| `/rundown:rundown` | Walk through the project's main action (the short page). |
| `/rundown:rundown <text>` | Walk through the action or question you named, for example `copy a password`. |
| `/rundown:rundown deep` | The short page plus deep dive blocks. |
| `/rundown:rundown map` | A table of screens and entry points, and the file to edit for each. |
| `/rundown:rundown save` | Write the rundown to `docs/RUNDOWN.md`, with the current git commit hash at the top. |

The skill is also model-invocable: ask "how does this project work?" or "where do I change X?" and it runs.

### Deep dives (`deep`)

Each deep dive suggests one thing the project could do differently, with exactly these parts:

- **Now:** what the project does today, with a checked `file:line`.
- **Alternative:** the other approach.
- **Solves:** what the alternative fixes.
- **Verdict:** exactly one of "Do it" or "Keep". Never "Maybe".

Every verdict is backed by a checked `file:line` or a concrete, non-destructive check. If no real check supports it, the deep dive is cut, not softened. At most two per step. Verdicts come from the code structure and behavior, never from attack speed.

### Save and refresh (`save`)

`save` records the current commit hash at the top of `docs/RUNDOWN.md`. A later `save` compares it with `git rev-parse HEAD` and refreshes only the parts whose files changed. If the hash is the same, the rundown is already current.

## Install

```bash
claude plugin marketplace add Fanaperana/claude-mods
claude plugin install rundown@claude-mods --scope user
```

## How it works

[`skills/rundown/SKILL.md`](skills/rundown/SKILL.md) is the whole plugin: one skill that branches on `$ARGUMENTS` into short, named, `deep`, `map` and `save` modes. It reads the manifest and the README first, follows the real entry point, and opens every file it cites. A claim with no checked location carries the label `not found`.

## Tests

```bash
claude plugin validate rundown
```

## License

[MIT](../LICENSE)
