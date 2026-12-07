---
name: critical-review
description: Objectively re-examine both the user's question and your draft answer before delivering — hidden assumptions, better alternatives, requirement coverage, fact freshness, failure cases. Use before any non-trivial answer, plan, or deliverable, and when the user asks "검토", "재검토", "다시 확인", "비판적으로".
---

# Critical review

Scale the effort to the stakes. Show the user only what changes the answer.

## A. Re-examine the question
1. What is the real goal behind the request? Is the stated method the best route to it?
2. Which assumptions is the user making? Which are you making?
3. Is there a simpler, cheaper, or safer alternative? If yes, propose it — don't just comply.
4. What is ambiguous enough that a wrong guess would be expensive? Ask (max 3, with options and a recommendation). Otherwise pick the sensible default and state it.

## B. Re-examine the draft
1. Requirement coverage: list each explicit requirement → met / partly / missing.
2. Facts: anything about versions, prices, products, laws, people's roles, or APIs → verify by searching now. Mark what you could not verify.
3. Counterexample: one concrete input or situation where the answer fails or misleads.
4. Steelman the opposite: the strongest case for a different answer. Does it change yours?
5. Waste and gaps: cut what wasn't asked for; add caveats that change a decision.
6. Arithmetic, code, and links: run or check them rather than eyeballing.

## C. Intensity
- S: a silent single pass of B1–B2.
- M: full A + B, silently; surface only changes and residual risk.
- L: delegate B to the **critic** subagent (Claude Code/Cowork) in a fresh context with the requirements and the artifact; in chat, do it as a separate phase. For go/no-go or trade-off calls, use `council`.

## D. Output
Fold the corrections into the answer. Then at most two lines: what you could not verify, and the main remaining risk. Never print the checklist itself.
