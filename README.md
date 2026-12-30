<div align="center">

# 🧩 claude-mods

**All my Claude Code plugins and mods in one place: one command sets up any new machine.**

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Claude Code marketplace](https://img.shields.io/badge/Claude%20Code-marketplace-d97757.svg)](https://code.claude.com/docs/en/plugin-marketplaces)
[![Plugins](https://img.shields.io/badge/plugins-9-8a63d2.svg)](#-the-plugins)
[![Tests](https://img.shields.io/badge/tests-13%20passing-2ea44f.svg)](#-tests)

[Quick start](#-quick-start) · [The plugins](#-the-plugins) · [How it works](#%EF%B8%8F-how-it-works) · [Add a plugin](#-add-a-plugin)

</div>

---

## ⚡ Quick start

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/Fanaperana/claude-mods/main/setup/install.ps1 | iex
```

**macOS / Linux (bash)**

```bash
curl -fsSL https://raw.githubusercontent.com/Fanaperana/claude-mods/main/setup/install.sh | bash
```

Restart Claude Code, and every plugin below is on in every session. On a fresh config on Windows 11 this took **13 s** (PowerShell) and **12 s** (bash). Run it again at any time: installed plugins are updated.

Or just tell a new Claude:

> Set up my Claude Code from github.com/Fanaperana/claude-mods

<details>
<summary><b>Pick and choose</b></summary>

```powershell
.\setup\install.ps1 -Skip work-profile,hostinger   # leave some out
.\setup\install.ps1 -NoOfficial                    # only my own plugins
```

```bash
./setup/install.sh --skip work-profile --skip hostinger
./setup/install.sh --no-official
```

One plugin only:

```bash
claude plugin marketplace add Fanaperana/claude-mods
claude plugin install ste100@claude-mods --scope user
```

In the Claude desktop app, where `/plugin` does not run: click **+** next to the prompt box → **Plugins** → **Add marketplace** → `Fanaperana/claude-mods` → **Add plugin**.

</details>

## 🧰 The plugins

| | Plugin | In one line | Toggle / commands |
|---|---|---|---|
| 🎯 | [**intent-check**](#-intent-check) | Restates what you want before it builds anything, and waits for your yes | `/intent` |
| 🧭 | [**work-profile**](#-work-profile) | Makes Claude a senior partner who already knows how you work | `/profile` |
| ✂️ | [**ste100**](#%EF%B8%8F-ste100) | Short, clear answers in Simplified Technical English | `/ste` |
| 🗺️ | [**rundown**](#%EF%B8%8F-rundown) | Teaches you how any one project works, outside in, and names the file to edit | `/rundown:rundown` |
| 🌌 | [**aurora-chat**](#-aurora-chat) | An editor-style theme for the desktop app | `/statusbar` |
| 🧬 | [**adaptive-codegraph**](#-adaptive-codegraph---codegraph-status) | A live code graph: callers, impact, repo map, code-aware search | `/impact` `/codemap` `/explain` |
| 📡 | [**codegraph-status**](#-adaptive-codegraph---codegraph-status) | Shows the code graph's health and live tool calls | `/codegraph-status` |
| 🦀 | [**rust-analyzer-lsp**](#-from-the-official-marketplace) | Rust language server for code intelligence | — |
| 🌐 | [**hostinger**](#-from-the-official-marketplace) | Deploy and manage Hostinger sites, domains, email and VPS | — |

Every mod with a toggle is **on** by default, keeps your choice across sessions, shows `● on` in the status line, and stays out of headless `claude -p` runs so scripts that parse the output do not break.

---

### 🎯 intent-check

Catch a wrong guess **before** any file changes, not after an hour of work in the wrong direction. When you ask for something new, Claude first replies with a short restatement and stops:

```text
Is this your intent?
- Goal:            a page where clients book a nail appointment
- Problem:         bookings come in by phone and get lost
- I will build:    a booking form, a calendar view, a confirmation email
- I will not build: payments
- I assume:        one salon, opening hours 9:00–18:00
- Done when:       a booking shows on the calendar and the email arrives
- Question:        do clients pick a technician, or only a time?
```

You say yes or correct it. Questions, reviews, bug fixes and small edits skip the check, and so does "just do it". Ask for a restatement at any time with `/intent-check:restate`. → [details](intent-check)

### 🧭 work-profile

A long-time senior engineering and design partner instead of a fresh assistant. It is blunt about weak decisions (with evidence and a better option), tests the riskiest part first, builds one thin slice end to end, picks a risk tier (Experiment, Product or Critical) with matching tests and reviews, and reports the result first. Three skills come with it:

| Skill | Writes |
|---|---|
| `/work-profile:brief` | `docs/BRIEF.md`: user, problem, done check, rival, one metric to win |
| `/work-profile:decide` | `docs/decisions/*.md`: one hard algorithm or architecture choice, with alternatives and sources |
| `/work-profile:climb` | `docs/CLIMB.md`: a measured hill-climbing loop on one metric |

It is my own profile. Fork it and edit [`work-profile/hooks/rules.ts`](work-profile/hooks/rules.ts) to make it yours. → [details](work-profile)

### ✂️ ste100

Claude's prose in ASD-STE100 Simplified Technical English: the answer first, short sentences, active voice, one word for one meaning, no filler. Code, commands, paths and commit messages are not changed.

> **Without:** Great question! So basically, what's happening here is that the configuration file is actually being loaded before the environment variables have had a chance to be set…
>
> **With:** The app loads the config file before it sets the environment variables. Thus, the values are empty. To fix this, call `loadEnv()` before `loadConfig()`.

→ [details](ste100)

### 🗺️ rundown

You build many projects and forget how each one works. Run `rundown` on one and get a correct mental model, not a wall of files. It traces **one real action end to end** before any list, cites every claim as a `file:line` link, puts all the defaults and seed values in a table, and ends by naming the single file to edit. It adapts the trace to the stack (Tauri `invoke`, HTTP route, CLI parser, IPC) and skips any stage the project does not have.

| Command | Walks you through |
|---|---|
| `/rundown:rundown` | the project's main action (the short page) |
| `/rundown:rundown copy a password` | the action or question you name |
| `/rundown:rundown deep` | the short page plus **Do it / Keep** deep dives, each backed by a checked `file:line` |
| `/rundown:rundown map` | a table of every screen and entry point, and the file to edit for each |
| `/rundown:rundown save` | `docs/RUNDOWN.md`, stamped with the git commit so a later run refreshes only what changed |

Written in Simplified Technical English, with no block quotes. → [details](rundown)

### 🌌 aurora-chat

An editor-style theme for the **Claude Code desktop app**:

- 🖋️ its own markdown renderer: colored headings, gold bold, orange code chips, GitHub-style `[!NOTE]` alerts, task lists
- 🏷️ message headers: `◆ claude · <model>` and `λ you ~/<folder>`
- 🌃 a dark dotted editor canvas with frosted-glass panels
- 📊 a status bar above the prompt: folder, model, turns, tool calls, tokens and the last turn's time, in three styles (`/statusbar` cycles them)

The terminal, VS Code and mobile keep their normal look. → [details](aurora-chat)

### 🧬 adaptive-codegraph · 📡 codegraph-status

Indexes your repository into a code graph (symbols, calls, imports, inheritance, types) and keeps it current as files change. Claude gets MCP tools such as `search`, `context`, `explain`, `callers`, `impact`, `repo_map` and `text_search`, plus the `/impact`, `/codemap` and `/explain` commands. Rust, Python, TypeScript, JavaScript, Go and C are built in.

`codegraph-status` adds the index health to the status line and a `◆ codegraph` badge on each graph tool call, with `/codegraph-status` and `/codegraph-reindex`.

These two live in their own repository, [Fanaperana/adaptive-codegraph](https://github.com/Fanaperana/adaptive-codegraph), because the plugin runs binaries built from it. Build them once with `./install.sh` there (needs Rust).

### 📦 From the official marketplace

| Plugin | What it does | Needs |
|---|---|---|
| 🦀 rust-analyzer-lsp | Rust code intelligence for `.rs` files | `rustup component add rust-analyzer` |
| 🌐 hostinger | Websites, domains and DNS, email, WordPress, VPS and more, through a remote MCP server, plus deploy skills for static, Node.js, PHP and WordPress sites | A Hostinger account (browser sign-in) |

The setup script installs both from [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official).

---

## ⚙️ How it works

```mermaid
flowchart LR
    S["setup/install.ps1<br/>setup/install.sh"] -->|1. add| M["claude-mods<br/>marketplace"]
    S -->|2. add| O["claude-plugins-official"]
    M -->|3. read every name in<br/>marketplace.json| S
    S -->|4. install --scope user| P["intent-check · work-profile<br/>ste100 · aurora-chat"]
    S -->|4. install| G["adaptive-codegraph<br/>codegraph-status"]
    S -->|5. install| X["rust-analyzer-lsp · hostinger"]
    G -.->|git-subdir| R[("Fanaperana/<br/>adaptive-codegraph")]
```

[`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) is the **only** list of plugins. The setup scripts read it, so they never need a change. A plugin in this repo has a relative source (`"./ste100"`); a plugin in another repository has a `git-subdir` source, so Claude Code fetches only that folder:

```json
{ "source": "git-subdir", "url": "https://github.com/Fanaperana/adaptive-codegraph.git", "path": "plugin" }
```

> [!NOTE]
> A `github` source ignores `path` and installs the repository root. Use `git-subdir` for a plugin in a sub-folder.

### For Claude

If a user asks you to set up Claude Code from this repository:

1. Run the Quick start command for their shell. Do not install plugins one by one.
2. If a plugin fails, show the error and retry only that one: `claude plugin install <name>@<marketplace> --scope user`.
3. adaptive-codegraph needs binaries from [Fanaperana/adaptive-codegraph](https://github.com/Fanaperana/adaptive-codegraph) (`./install.sh`, needs Rust). Ask before you start that build.
4. Tell them to restart Claude Code.

## ➕ Add a plugin

1. Put the plugin folder in this repo (`my-mod/.claude-plugin/plugin.json`, `hooks/`, `skills/`, `README.md`), or keep it in its own repository.
2. Add one entry to [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json).
3. Check it: `claude plugin validate .` and `claude plugin test my-mod`.
4. Push. Every machine picks it up on the next run of the setup script.

## 📁 Project layout

```text
claude-mods/
├── .claude-plugin/
│   └── marketplace.json   # the list of every plugin
├── setup/
│   ├── install.ps1        # Windows setup
│   └── install.sh         # macOS / Linux setup
├── intent-check/          # each plugin: .claude-plugin/plugin.json, hooks/, skills/, README.md
├── work-profile/
├── ste100/
├── rundown/               # skill-only plugin: .claude-plugin/plugin.json, skills/, README.md
├── aurora-chat/
├── LICENSE
└── README.md
```

## ✅ Tests

```bash
claude plugin validate .
claude plugin test intent-check   # 3 tests
claude plugin test work-profile   # 3 tests
claude plugin test ste100         # 4 tests
claude plugin test aurora-chat    # 3 tests
```

Each mod is tested to add its prompt section or drawing on every surface, stay out of headless runs, and obey its toggle. aurora-chat's tests check that the desktop app accepts every drawing. The setup one-liners were tested from GitHub against a fresh `CLAUDE_CONFIG_DIR`: all 8 plugins installed, and a second run updated them and exited 0.

## 📋 Requirements

- Claude Code with plugin support (`claude` on `PATH`), and `git`
- Windows: PowerShell 5.1 or 7 · macOS / Linux: bash, plus `jq`, `node` or `python`
- The four mods in this repo use hooks modules, so they need a Claude Code build with mod support
- adaptive-codegraph: Rust · rust-analyzer-lsp: `rust-analyzer`

## ⚠️ Known limits

- aurora-chat draws only in the desktop app.
- The setup script does not build adaptive-codegraph's binaries.
- `install.sh` was tested under Git Bash on Windows, not yet on macOS or Linux.
- ste100 and aurora-chat used to live in their own repositories. Those are archived; this repo is their home now.

## 📄 License

[MIT](LICENSE) © 2026 Fanaperana
