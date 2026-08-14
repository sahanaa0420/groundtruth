#!/usr/bin/env bash
# Installs the research skill and its subagent into ~/.claude
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${CLAUDE_HOME:-$HOME/.claude}"

mkdir -p "$DEST/skills/research" "$DEST/agents"

for f in "$DEST/skills/research/SKILL.md" "$DEST/agents/research-leg.md"; do
  if [ -e "$f" ]; then
    cp "$f" "$f.bak"
    echo "backed up existing $f -> $f.bak"
  fi
done

cp "$SRC/skills/research/SKILL.md" "$DEST/skills/research/SKILL.md"
cp "$SRC/agents/research-leg.md"   "$DEST/agents/research-leg.md"

echo "installed to $DEST"
echo "restart Claude Code, then run: /research"
