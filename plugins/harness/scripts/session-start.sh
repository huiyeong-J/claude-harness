#!/usr/bin/env bash
# SessionStart: print harness core rules and, if present, the project's current status.
# Plain stdout on SessionStart is added to Claude's context. Keep total output small.
ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
PROJ="${CLAUDE_PROJECT_DIR:-$PWD}"

cat "$ROOT/core/HARNESS.md" 2>/dev/null

PROGRESS="$PROJ/docs/PROGRESS.md"
if [ -f "$PROGRESS" ]; then
  echo
  echo "## Project status (docs/PROGRESS.md, first 40 lines)"
  head -n 40 "$PROGRESS"
fi
exit 0
