# intent-check

Before Claude builds something, it restates your goal in its own words and waits for your yes. You catch a wrong guess before any file changes, not after an hour of work in the wrong direction.

## What it does

When you ask for something new (an app, a feature, a script, a page, a large refactor), Claude first replies with a short restatement in ASD-STE100 Simplified Technical English, at most 15 lines:

```text
Is this your intent?
- Goal: ...
- Problem: ...
- I will build: ...
- I will not build: ...
- I assume: ...
- Done when: ...
- Question: ...
```

Then it stops. You answer yes, or correct it. Until you answer, Claude may read and search to make the restatement accurate, but it does not write, edit or delete files, install packages or run commands that change state.

The check does **not** run for:

- questions, explanations, reviews, research and diagnosis
- bug fixes and small edits that the request fully describes
- the next step inside a scope you already confirmed
- requests that say "just do it" or "no need to confirm"
- subagents, scheduled tasks and headless `claude -p` runs, where nobody can answer

## Usage

| Command | Effect |
| --- | --- |
| `/intent` | Toggle the check on or off. |
| `/intent on` | Turn it on. |
| `/intent off` | Turn it off. |
| `/intent-check:restate [text]` | Ask for a restatement now, on demand. |

The check is **on** by default. Your choice is kept across sessions, and the status line shows `intent-check ● on` while it is on.

## Install

```bash
claude plugin marketplace add Fanaperana/claude-mods
claude plugin install intent-check@claude-mods --scope user
```

## How it works

[`hooks/register.ts`](hooks/register.ts) is a Claude Code hooks module:

1. `session.start` registers `/intent` and sets the status line.
2. `command.run` handles `/intent` and saves the on/off choice in the plugin store.
3. `prompt.compose` appends the rules in [`hooks/rules.ts`](hooks/rules.ts) as one section, `intent-check:rules`, after the prompt cache boundary (`scope: 'session'`). It adds nothing when no screen shows the session.

[`skills/restate/SKILL.md`](skills/restate/SKILL.md) is the on-demand `/intent-check:restate` command.

## Tests

```bash
claude plugin validate intent-check
claude plugin test intent-check
```

3 tests: the rules are added on every surface (terminal, desktop, VS Code, mobile), they stay out of headless runs, and `/intent off` / `/intent` remove and restore them.

## License

[MIT](../LICENSE)
