#!/usr/bin/env bash
# Copies the canonical skills/ directory into .claude/skills and .agents/skills so
# Claude Code and Codex both see the same skill files. This project commits real
# copies (not symlinks) so a fresh `git clone` works with zero setup — run this
# script only after you've edited something under skills/ and want the two
# agent-facing copies refreshed to match.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CANONICAL="$ROOT/skills"

sync_copy() {
  local target="$1"
  rm -rf "$target"
  mkdir -p "$(dirname "$target")"
  cp -r "$CANONICAL" "$target"
  echo "Synced: $target"
}

sync_copy "$ROOT/.claude/skills"
sync_copy "$ROOT/.agents/skills"

echo ""
echo "Done. Canonical skills live in: $CANONICAL"
