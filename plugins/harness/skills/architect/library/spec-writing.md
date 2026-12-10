---
name: spec-writing
description: Turn a request into checkable done criteria, scope and non-goals before any build. Use at the start of every M/L project or when the user says "완료 기준", "요구사항 정리", "범위".
---

# Spec writing

Weak criteria ("make it good") force constant clarification; strong ones let the work loop until verified.

## Produce (≤15 lines)
1. **목표** — one sentence: who gets what, and why it matters.
2. **완료 기준** — 2–5 items, each `<observable result> — 확인: <how>`.
   - Code: a test or command and its expected output.
   - Document: audience can <decide/do X>; sections present; sources for every current fact; length.
   - Routine/ops: the state after the change, checked against an example (next 3 dates, a sample page).
   - Content: formats and sizes per channel; facts checked against the source; rendered result viewed.
3. **범위 밖** — what will deliberately not be done now.
4. **가정** — what you assumed; mark the ones the user must confirm.
5. **위험** — the one thing most likely to make this fail.

## Rules
- If two readings of the request are plausible, show both; don't pick silently.
- Vague words ("빠르게", "깔끔하게", "최고") → turn into a measurable check or ask once.
- Keep criteria the user can verify without you.
