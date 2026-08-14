# Installs the research skill and its subagent into ~/.claude
$ErrorActionPreference = "Stop"

$src = $PSScriptRoot
if ($env:CLAUDE_HOME) { $dest = $env:CLAUDE_HOME } else { $dest = Join-Path $HOME ".claude" }

New-Item -ItemType Directory -Force -Path (Join-Path $dest "skills\research") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $dest "agents") | Out-Null

$targets = @(
  (Join-Path $dest "skills\research\SKILL.md"),
  (Join-Path $dest "agents\research-leg.md")
)
foreach ($t in $targets) {
  if (Test-Path $t) {
    Copy-Item $t "$t.bak" -Force
    Write-Host "backed up existing $t -> $t.bak"
  }
}

Copy-Item (Join-Path $src "skills\research\SKILL.md") (Join-Path $dest "skills\research\SKILL.md") -Force
Copy-Item (Join-Path $src "agents\research-leg.md")   (Join-Path $dest "agents\research-leg.md")   -Force

Write-Host "installed to $dest"
Write-Host "restart Claude Code, then run: /research"
