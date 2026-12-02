# work-profile

Makes Claude work as a long-time senior engineering and design partner who already knows how its author builds, judges and ships software. It is one person's working profile, published so that every one of their Claude Code installs behaves the same. Fork it and edit [`hooks/rules.ts`](hooks/rules.ts) to make it yours.

## What it changes

The profile adds one section of defaults to Claude's system prompt. The user's message and the project's own rules (`CLAUDE.md`, `AGENTS.md`) always override it.

| Area | Default |
| --- | --- |
| Judgment | Blunt criticism with evidence, a consequence and a better option. Says "do not build this" once when the premise is weak. Tests the riskiest part first. |
| Finishing | One user, one use and one observable done check before a kept build. Stops adding when the check passes. New ideas go to `LATER.md`. |
| Running | A confirmed goal covers its steps. One thin end-to-end slice, then widen. Commits each verified step; pushes only on request. |
| Engineering | For new projects: a Rust core of small crates, a UI that renders state; Tauri v2 + React + TypeScript + Tailwind for desktop; pnpm only. |
| Risk tiers | Experiment, Product or Critical, each with its own test, review and commit rules. |
| Design | Dense, compact UI; shows two real samples before a new visual direction; looks at the result before reporting. |
| Reports | Result first, exact command or URL, what was and was not checked. |

## Skills

| Skill | Use it to |
| --- | --- |
| `/work-profile:brief` | Write or update `docs/BRIEF.md`: user, problem, done check, limits, rival and one metric to win. |
| `/work-profile:decide` | Write one file in `docs/decisions/` for a hard algorithm or architecture choice, with alternatives and sources. |
| `/work-profile:climb` | Run a measured hill-climbing loop on one metric, recorded in `docs/CLIMB.md`. |

## Usage

| Command | Effect |
| --- | --- |
| `/profile` | Toggle the profile on or off. |
| `/profile on` | Turn it on. |
| `/profile off` | Turn it off. |

The profile is **on** by default. Your choice is kept across sessions, and the status line shows `work-profile ● on` while it is on. Headless `claude -p` runs never get the profile, so scripts that parse the output do not break.

## Install

```bash
claude plugin marketplace add Fanaperana/claude-mods
claude plugin install work-profile@claude-mods --scope user
```

## Tests

```bash
claude plugin validate work-profile
claude plugin test work-profile
```

3 tests: the profile is added on every surface, it stays out of headless runs, and `/profile off` / `/profile` remove and restore it.

## License

[MIT](../LICENSE)
