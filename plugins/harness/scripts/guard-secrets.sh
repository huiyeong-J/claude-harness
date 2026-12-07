#!/usr/bin/env bash
# PreToolUse(Read|Edit|Write): keep secret files out of context.
INPUT="$(cat)"
FP="$(printf '%s' "$INPUT" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)"
[ -z "$FP" ] && exit 0
BASE="${FP##*/}"; BASE="${BASE##*\\}"

case "$BASE" in
  .env.example|.env.sample|.env.template) exit 0 ;;
  .env|.env.*|*.pem|*.key|id_rsa|id_ed25519|credentials.json|.npmrc|.pypirc|secrets.*)
    echo "harness guard: '$BASE' looks like a secrets file; not reading or writing it. Ask the user for the specific non-secret value you need." >&2
    exit 2 ;;
esac
exit 0
