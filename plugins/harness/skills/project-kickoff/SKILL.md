---
name: project-kickoff
description: Create the project files for the harness — a lean CLAUDE.md, .claude/settings.json with secret-file deny rules, and docs/ records. Normally run by the architect after "확정"; use directly only when the user asks just for these files (/project-kickoff).
---

# Project kickoff

Templates live next to this file: `${CLAUDE_PLUGIN_ROOT}/skills/project-kickoff/templates/`.

## 1. Ask (skip anything the architect already collected; otherwise one message, max 3 questions, with a recommended default each)
1. 목적 — what the project is for, in one line, and what "done" looks like.
2. 검증 명령 — the test/build/lint command (or "none yet").
3. 금지·주의 — folders, files, or actions Claude must never touch.

Skip anything you can read from the repo (package.json, pyproject, README).

## 2. Create (never overwrite an existing file — merge or ask)
- `CLAUDE.md` from templates/CLAUDE.md. Keep it under 60 lines: commands, conventions, gotchas — only what Claude can't learn from the code. Procedures go into skills, not here.
- `.claude/settings.json` from templates/settings.json (deny rules for secrets). Add a project Stop hook for the check command only if the user wants it enforced.
- `docs/PROGRESS.md`, `docs/DECISIONS.md`, `docs/CHANGELOG.md`, `docs/SESSION_LOG.md` from templates/docs/.
- Add `CLAUDE.local.md` to .gitignore.

## 3. Confirm
List created files (one line each) and the first 3 items of "다음 할 일". Record the kickoff in DECISIONS.md.

## Optional: enforce the check with a Stop hook
Only on request. Add to `.claude/settings.json`:
```json
{"hooks":{"Stop":[{"hooks":[{"type":"command","command":"<check command> 1>&2 || exit 2"}]}]}}
```
Exit code 2 sends Claude back to fix failures before finishing.

## Optional: cloud sessions (Claude Code on the web / mobile)
Cloud sessions don't load plugins installed on a PC. To load the harness there, merge `templates/settings.cloud.json` into `.claude/settings.json`. Skip this on machines where the harness already arrives through the claude.ai account, to avoid loading it twice.
