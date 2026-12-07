#!/usr/bin/env bash
# PreToolUse(Bash): block catastrophic commands, ask before risky ones.
# Reads the hook JSON from stdin. No jq dependency (works in Git Bash on Windows).
INPUT="$(cat)"
# Pull the "command" value; JSON escapes are left as-is, which is fine for pattern checks.
CMD="$(printf '%s' "$INPUT" | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(\([^"\\]\|\\.\)*\)".*/\1/p' | head -n 1)"
[ -z "$CMD" ] && exit 0

block() { echo "harness guard: blocked — $1. Ask the user to run it themselves if it is really intended." >&2; exit 2; }
ask() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"harness guard: %s"}}\n' "$1"
  exit 0
}

# Hard blocks
echo "$CMD" | grep -Eq 'rm[[:space:]]+(-[a-zA-Z]*[rR][a-zA-Z]*[[:space:]]+)+(/|~|\$HOME|/\*|\.\./?)([[:space:]]|$|;|&)' && block "recursive delete of root, home, or parent directory"
echo "$CMD" | grep -Eq '(^|[;&|[:space:]])(mkfs(\.[a-z0-9]+)?|format[[:space:]]+[a-zA-Z]:)([[:space:]]|$)' && block "disk format"
echo "$CMD" | grep -Eq 'dd[[:space:]].*of=/dev/' && block "raw write to a device"
echo "$CMD" | grep -Eq '(curl|wget|iwr|Invoke-WebRequest)[^|]*\|[[:space:]]*(sudo[[:space:]]+)?(sh|bash|zsh|python3?|iex|Invoke-Expression)([[:space:]]|$)' && block "piping a download straight into a shell"
echo "$CMD" | grep -Eq 'git[[:space:]]+push([[:space:]].*)?[[:space:]](--force|-f)([[:space:]]|$)' && block "git push --force (use --force-with-lease after confirming)"

# Ask first
echo "$CMD" | grep -Eq 'git[[:space:]]+reset[[:space:]]+--hard' && ask "git reset --hard discards uncommitted work"
echo "$CMD" | grep -Eq 'git[[:space:]]+clean[[:space:]]+-[a-zA-Z]*f' && ask "git clean deletes untracked files"
echo "$CMD" | grep -Eq 'git[[:space:]]+push[[:space:]].*--force-with-lease' && ask "force push (with lease)"
echo "$CMD" | grep -Eq '(^|[;&|[:space:]])(npm|pnpm|yarn|bun)[[:space:]]+(publish)([[:space:]]|$)' && ask "publishing a package"
exit 0
