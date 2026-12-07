---
name: project-log
description: Keep efficient project records — current status, decisions, changelog, session log — and write handoff summaries so work continues on any device. Use for "기록", "진행상황 정리", "인수인계", "체크포인트", "handoff", before /clear or ending a session, or when docs/PROGRESS.md exists and a milestone was reached.
---

# Project log

## Files (in the project's docs/; templates in ../project-kickoff/templates/docs/)
| File | Role | Rule |
|---|---|---|
| PROGRESS.md | where things stand now | overwrite; under 60 lines; first 40 lines are auto-loaded at session start |
| DECISIONS.md | why things are the way they are | append-only: date · decision · alternatives · reason |
| CHANGELOG.md | what shipped | Unreleased → Added/Changed/Fixed/Removed |
| SESSION_LOG.md | one line per session | written by the SessionEnd hook; never edit by hand |

Plain Markdown, no plugins required, so the folder also opens as an Obsidian vault and renders on GitHub mobile.

## When to update
- A milestone or plan step is done → PROGRESS (+ CHANGELOG if user-visible).
- A choice between alternatives was made → DECISIONS.
- Before /clear, /compact, switching device, or ending → PROGRESS "다음 할 일" must be accurate.

In Claude Code/Cowork delegate the edit to the **recorder** subagent with the facts to record. Record only what actually happened.

## Handoff summary (≤10 lines)
Use when a chat gets long, the topic changes, or the user moves device:
```
[인수인계] <project> — <date>
목표:
현재 상태:
완료:
결정(이유):
다음 할 일 (1~3):
열린 질문:
참고 파일/링크:
```

## In chat without file access
Produce the PROGRESS/DECISIONS text blocks for the user to paste, or save them to a connected app only if the user asks.
