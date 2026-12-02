#!/usr/bin/env bash
# Installs every plugin in the claude-mods marketplace, plus the official plugins listed below.
#
#   curl -fsSL https://raw.githubusercontent.com/Fanaperana/claude-mods/main/setup/install.sh | bash
#   ./setup/install.sh --skip work-profile --no-official
#   ./setup/install.sh --source /path/to/local/claude-mods
#
# Safe to run again: plugins that are already installed are updated instead.
set -euo pipefail

SOURCE="Fanaperana/claude-mods"   # GitHub owner/repo, git URL or local folder
MARKETPLACE="claude-mods"
OFFICIAL=(rust-analyzer-lsp hostinger) # from Anthropic's claude-plugins-official marketplace
SKIP=()
NO_OFFICIAL=0

while [ $# -gt 0 ]; do
  case "$1" in
    --source) SOURCE="$2"; shift 2 ;;
    --skip) SKIP+=("$2"); shift 2 ;;
    --no-official) NO_OFFICIAL=1; shift ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

command -v claude >/dev/null || { echo "The claude CLI is not on PATH. Install Claude Code first: https://claude.com/claude-code" >&2; exit 1; }

# 1. Marketplace
echo "==> Adding marketplace $SOURCE"
if ! out=$(claude plugin marketplace add "$SOURCE" 2>&1); then
  out=$(claude plugin marketplace update "$MARKETPLACE" 2>&1) || { echo "Could not add or update the marketplace:"; echo "$out"; exit 1; }
fi

if [ "$NO_OFFICIAL" -eq 0 ]; then
  # A fresh Claude Code does not know this marketplace yet.
  echo "==> Adding marketplace anthropics/claude-plugins-official"
  claude plugin marketplace add anthropics/claude-plugins-official >/dev/null 2>&1 ||
    claude plugin marketplace update claude-plugins-official >/dev/null 2>&1 || true
fi

# 2. Read the plugin list from the marketplace manifest
if [ -d "$SOURCE" ]; then
  manifest="$SOURCE/.claude-plugin/marketplace.json"
else
  manifest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/plugins/marketplaces/$MARKETPLACE/.claude-plugin/marketplace.json"
fi
[ -f "$manifest" ] || { echo "Marketplace manifest not found at $manifest" >&2; exit 1; }

# Try each JSON reader; a command can exist and still fail (the Windows "python3" store stub).
names=$(jq -r '.plugins[].name' "$manifest" 2>/dev/null) ||
names=$(node -e 'for (const p of JSON.parse(require("fs").readFileSync(process.argv[1], "utf8")).plugins) console.log(p.name)' "$manifest" 2>/dev/null) ||
names=$(python3 -c 'import json,sys; print("\n".join(p["name"] for p in json.load(open(sys.argv[1]))["plugins"]))' "$manifest" 2>/dev/null) ||
names=$(python -c 'import json,sys; print("\n".join(p["name"] for p in json.load(open(sys.argv[1]))["plugins"]))' "$manifest" 2>/dev/null) ||
{ echo "Need jq, node or python to read $manifest" >&2; exit 1; }
names=$(printf '%s\n' "$names" | tr -d '\r')

all=()
for n in $names; do all+=("$n@$MARKETPLACE"); done
if [ "$NO_OFFICIAL" -eq 0 ]; then for n in "${OFFICIAL[@]}"; do all+=("$n@claude-plugins-official"); done; fi
targets=()
for id in "${all[@]}"; do
  for s in "${SKIP[@]+"${SKIP[@]}"}"; do [ "$s" = "${id%@*}" ] && continue 2; done
  targets+=("$id")
done

# 3. Install or update each plugin
failed=()
for id in "${targets[@]}"; do
  echo "==> $id"
  if first=$(claude plugin install "$id" --scope user 2>&1) || out=$(claude plugin update "$id" --scope user 2>&1); then
    echo "    ok"
  else
    echo "    FAILED: $first"; echo "    $out"; failed+=("$id")
  fi
done

echo
case " ${targets[*]} " in *" adaptive-codegraph@"*)
  echo "Note: adaptive-codegraph also needs its binaries. Build them once from"
  echo "      https://github.com/Fanaperana/adaptive-codegraph (./install.sh, needs Rust)." ;;
esac
if [ ${#failed[@]} -gt 0 ]; then echo "Failed: ${failed[*]}"; exit 1; fi
echo "Installed ${#targets[@]} plugins. Restart Claude Code to load them."
