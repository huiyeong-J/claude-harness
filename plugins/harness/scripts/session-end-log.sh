#!/usr/bin/env bash
# SessionEnd: append one line to docs/SESSION_LOG.md if the project uses harness records.
# Costs no model tokens (SessionEnd output is not sent to Claude).
INPUT="$(cat)"
PROJ="${CLAUDE_PROJECT_DIR:-$PWD}"
LOG="$PROJ/docs/SESSION_LOG.md"
[ -f "$LOG" ] || exit 0

SID="$(printf '%s' "$INPUT" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)"
REASON="$(printf '%s' "$INPUT" | sed -n 's/.*"reason"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)"
WHEN="$(date '+%Y-%m-%d %H:%M')"
BRANCH="-"; CHANGED="-"; LAST="-"
if git -C "$PROJ" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  BRANCH="$(git -C "$PROJ" rev-parse --abbrev-ref HEAD 2>/dev/null)"
  CHANGED="$(git -C "$PROJ" status --porcelain 2>/dev/null | wc -l | tr -d ' ')"
  LAST="$(git -C "$PROJ" log -1 --format='%h %s' 2>/dev/null | cut -c1-60 | tr '|' '/')"
fi
printf '| %s | %s | %s | %s | %s | %s |\n' "$WHEN" "${SID:0:8}" "${REASON:--}" "$BRANCH" "$CHANGED" "$LAST" >> "$LOG"
exit 0
