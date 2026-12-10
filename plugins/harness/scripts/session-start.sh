#!/usr/bin/env bash
# SessionStart: print harness core rules, the quality mode settings and, if present, the project's current status.
# Plain stdout on SessionStart is added to Claude's context. Keep total output small.
ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
PROJ="${CLAUDE_PROJECT_DIR:-$PWD}"

cat "$ROOT/core/HARNESS.md" 2>/dev/null
echo

valid() { case "$1" in lite|standard|max) return 0 ;; *) return 1 ;; esac; }

Q="${CLAUDE_PLUGIN_OPTION_QUALITY_DEFAULT:-}"
if valid "$Q"; then
  echo "Default quality mode (user setting): $Q"
else
  echo "Default quality mode: not set here — use the account instructions' default if present, else standard"
fi

if [ -f "$PROJ/CLAUDE.md" ]; then
  PQ="$(grep -m1 -iE '^[-* ]*Quality:' "$PROJ/CLAUDE.md" | sed 's/.*:[[:space:]]*//' | tr -d '\r' | tr 'A-Z' 'a-z' | awk '{print $1}')"
  valid "$PQ" && echo "Project quality mode (CLAUDE.md, overrides default): $PQ"
fi

PROGRESS="$PROJ/docs/PROGRESS.md"
if [ -f "$PROGRESS" ]; then
  echo
  echo "## Project status (docs/PROGRESS.md, first 40 lines)"
  head -n 40 "$PROGRESS"
fi
exit 0
