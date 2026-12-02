# claude-mods

One repository for all of my [Claude Code](https://claude.com/claude-code) plugins and mods. It is a plugin marketplace plus a setup script: point a new Claude Code install at it, and it gets the same plugins as every other machine I use.

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Claude Code marketplace](https://img.shields.io/badge/Claude%20Code-marketplace-d97757.svg)](https://code.claude.com/docs/en/plugin-marketplaces)

## Set up a new machine

**Windows (PowerShell):**

```powershell
irm https://raw.githubusercontent.com/Fanaperana/claude-mods/main/setup/install.ps1 | iex
```

**macOS / Linux (bash):**

```bash
curl -fsSL https://raw.githubusercontent.com/Fanaperana/claude-mods/main/setup/install.sh | bash
```

Then restart Claude Code. The script installs 8 plugins at user scope, so they load in every session. On a fresh config on Windows 11, the one-liners above took 13 s (PowerShell) and 12 s (bash, under Git Bash).

To leave some out, or to skip the official plugins:

```powershell
.\setup\install.ps1 -Skip work-profile,hostinger
.\setup\install.ps1 -NoOfficial
```

```bash
./setup/install.sh --skip work-profile --skip hostinger
./setup/install.sh --no-official
```

The script is safe to run again: an installed plugin is updated instead.

### For Claude

If a user asks you to set up Claude Code from this repository:

1. Run the one-line command above for their shell. Do not install plugins one by one.
2. If it reports a failed plugin, show the error, and retry only that plugin with `claude plugin install <name>@<marketplace> --scope user`.
3. If they want `adaptive-codegraph` to work, its binaries must be built once from [Fanaperana/adaptive-codegraph](https://github.com/Fanaperana/adaptive-codegraph) (`./install.sh`, needs Rust). Ask before you start that build.
4. Tell them to restart Claude Code.

## What gets installed

| Plugin | What it does | Lives in |
| --- | --- | --- |
| [intent-check](intent-check) | Before Claude builds something, it restates your goal and waits for your yes. `/intent` | this repo |
| [work-profile](work-profile) | Claude works as a long-time senior partner with my defaults. Skills: brief, decide, climb. `/profile` | this repo |
| [ste100](ste100) | Answers in ASD-STE100 Simplified Technical English. `/ste` | this repo |
| [aurora-chat](aurora-chat) | Editor-style theme for the desktop app: markdown renderer, IDE palette, status bar. `/statusbar` | this repo |
| adaptive-codegraph | Code graph: call graph, impact analysis, repo map, code-aware search (MCP server) | [Fanaperana/adaptive-codegraph](https://github.com/Fanaperana/adaptive-codegraph) `plugin/` |
| codegraph-status | Status-line entry for the code graph, `/codegraph-status`, `/codegraph-reindex` | [Fanaperana/adaptive-codegraph](https://github.com/Fanaperana/adaptive-codegraph) `mods/codegraph-status` |
| rust-analyzer-lsp | Rust language server for Claude | Anthropic's [official marketplace](https://github.com/anthropics/claude-plugins-official) |
| hostinger | Hostinger hosting and email tools | Anthropic's [official marketplace](https://github.com/anthropics/claude-plugins-official) |

adaptive-codegraph stays in its own repository because it is a Rust tool first: the plugin calls binaries built from that repository.

## Requirements

- Claude Code with plugin support (`claude` on `PATH`)
- `git`
- Windows: PowerShell 5.1 or 7. macOS / Linux: bash, plus one of `jq`, `node` or `python` to read the plugin list
- For adaptive-codegraph only: Rust, to build its binaries

## Install one plugin

```bash
claude plugin marketplace add Fanaperana/claude-mods
claude plugin install ste100@claude-mods --scope user
```

In the Claude desktop app, where `/plugin` does not run: click **+** next to the prompt box, then **Plugins**, **Add marketplace** with `Fanaperana/claude-mods`, then **Add plugin**.

## How it works

```text
setup/install.ps1 / install.sh
  1. claude plugin marketplace add Fanaperana/claude-mods
  2. claude plugin marketplace add anthropics/claude-plugins-official
  3. read .claude-plugin/marketplace.json  ->  every plugin name
  4. claude plugin install <name>@claude-mods --scope user      (or update, if installed)
  5. claude plugin install rust-analyzer-lsp, hostinger @claude-plugins-official
```

[`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) is the only list of my plugins. A plugin in this repo uses a relative source (`./ste100`). A plugin in another repository uses a `git-subdir` source, so Claude Code fetches only that folder:

```json
{ "source": "git-subdir", "url": "https://github.com/Fanaperana/adaptive-codegraph.git", "path": "plugin" }
```

A `github` source does not accept a sub-folder path: Claude Code ignores `path` there and installs the repository root.

To add a plugin, put its folder in this repo (or in its own repository) and add one entry to `marketplace.json`. The setup scripts pick it up with no change.

## Project layout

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
├── aurora-chat/
├── LICENSE
└── README.md
```

## Tests

```bash
claude plugin validate .
claude plugin test intent-check
claude plugin test work-profile
claude plugin test ste100
claude plugin test aurora-chat
```

13 tests in total: each mod adds its prompt section or drawing on every surface, stays out of headless `claude -p` runs, and obeys its on/off command. aurora-chat's tests check that the desktop app accepts every drawing.

The setup one-liners were tested from GitHub against a fresh `CLAUDE_CONFIG_DIR`: all 8 plugins installed, and a second run updated them and exited 0.

## Known limits

- Mods with a hooks module (all four in this repo) need a Claude Code build with mod support. aurora-chat draws only in the desktop app.
- adaptive-codegraph needs its binaries; the script does not build them.
- `work-profile` is my own working profile. Fork it and edit `work-profile/hooks/rules.ts` to make it yours.
- `install.sh` was tested under Git Bash on Windows, not yet on macOS or Linux.

## License

[MIT](LICENSE) © 2026 Fanaperana
