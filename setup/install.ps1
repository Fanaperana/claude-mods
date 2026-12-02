<#
.SYNOPSIS
  Installs every plugin in the claude-mods marketplace, plus the official plugins listed below.

.DESCRIPTION
  1. Adds (or refreshes) the claude-mods marketplace.
  2. Installs each plugin that .claude-plugin/marketplace.json lists, at user scope.
  3. Installs the official plugins in $Official from Anthropic's marketplace.
  Safe to run again: plugins that are already installed are updated instead.

.EXAMPLE
  irm https://raw.githubusercontent.com/Fanaperana/claude-mods/main/setup/install.ps1 | iex

.EXAMPLE
  .\setup\install.ps1 -Skip work-profile -NoOfficial
#>
param(
  # Marketplace to add: a GitHub "owner/repo", a git URL, or a local folder.
  [string]$Source = 'Fanaperana/claude-mods',
  # Plugin names to leave out.
  [string[]]$Skip = @(),
  # Do not install the official plugins.
  [switch]$NoOfficial
)

$ErrorActionPreference = 'Stop'
$Marketplace = 'claude-mods'
# Official plugins from Anthropic's marketplace that this setup also uses.
$Official = @('rust-analyzer-lsp', 'hostinger')

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  throw 'The claude CLI is not on PATH. Install Claude Code first: https://claude.com/claude-code'
}

function Invoke-Claude([string[]]$ArgList) {
  $out = & claude @ArgList 2>&1 | Out-String
  return @{ Ok = ($LASTEXITCODE -eq 0); Text = $out.Trim() }
}

# 1. Marketplace
Write-Host "==> Adding marketplace $Source"
$r = Invoke-Claude @('plugin', 'marketplace', 'add', $Source)
if (-not $r.Ok) {
  # Already added: refresh it instead.
  $r = Invoke-Claude @('plugin', 'marketplace', 'update', $Marketplace)
  if (-not $r.Ok) { throw "Could not add or update the marketplace:`n$($r.Text)" }
}

if (-not $NoOfficial) {
  # A fresh Claude Code does not know this marketplace yet.
  Write-Host '==> Adding marketplace anthropics/claude-plugins-official'
  $r = Invoke-Claude @('plugin', 'marketplace', 'add', 'anthropics/claude-plugins-official')
  if (-not $r.Ok) { $null = Invoke-Claude @('plugin', 'marketplace', 'update', 'claude-plugins-official') }
}

# 2. Read the plugin list from the marketplace manifest
if (Test-Path -LiteralPath $Source -PathType Container) {
  $manifest = Join-Path $Source '.claude-plugin/marketplace.json'
} else {
  $configDir = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
  $manifest = Join-Path $configDir "plugins/marketplaces/$Marketplace/.claude-plugin/marketplace.json"
}
if (-not (Test-Path -LiteralPath $manifest)) { throw "Marketplace manifest not found at $manifest" }
$names = (Get-Content -Raw -LiteralPath $manifest | ConvertFrom-Json).plugins.name

$targets = @($names | ForEach-Object { "$_@$Marketplace" })
if (-not $NoOfficial) { $targets += $Official | ForEach-Object { "$_@claude-plugins-official" } }
$targets = $targets | Where-Object { ($_ -split '@')[0] -notin $Skip }

# 3. Install or update each plugin
$failed = @()
foreach ($id in $targets) {
  Write-Host "==> $id"
  $r = Invoke-Claude @('plugin', 'install', $id, '--scope', 'user')
  if (-not $r.Ok) {
    $first = $r.Text
    $r = Invoke-Claude @('plugin', 'update', $id, '--scope', 'user')
    if (-not $r.Ok) { $r.Text = "$first`n$($r.Text)" }
  }
  if ($r.Ok) { Write-Host '    ok' } else { Write-Host "    FAILED: $($r.Text)"; $failed += $id }
}

Write-Host ''
if ($targets -match '^adaptive-codegraph@') {
  Write-Host 'Note: adaptive-codegraph also needs its binaries. Build them once from'
  Write-Host '      https://github.com/Fanaperana/adaptive-codegraph (./install.sh, needs Rust).'
}
if ($failed.Count) {
  # Not `exit`: under `irm | iex` that would close the user's PowerShell window.
  $global:LASTEXITCODE = 1
  Write-Error "Failed: $($failed -join ', ')"
  return
}
$global:LASTEXITCODE = 0
Write-Host "Installed $($targets.Count) plugins. Restart Claude Code to load them."
