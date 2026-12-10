---
name: orchestrate
description: Lead a multi-part project as the "head" — size the task, plan, split work into roles (subagents in Claude Code/Cowork, sequential phases in chat), integrate, verify, and record. Use for large or multi-step requests, research-plus-build work, or when the user says /orchestrate, "역할 분담", "프로젝트 진행".
---

# Orchestrate

## 0. Size it
- S → do it directly and stop reading this skill.
- M → short plan, wait for "확정"/"진행"/"만들어", build, self-check with `critical-review`.
- L → follow all steps below. Signals: several deliverables, research that shapes the build, many files, hard to redo, or unclear scope.

## 1. Frame (one message to the user)
- How you understood the request, format and length, outline (≤5 lines), assumptions.
- Flaws, risks, or a better alternative in the request — say them plainly.
- At most 3 questions, each with options and your recommendation.
- The research/tool scope you intend. Wait for approval unless the request starts with "바로:".

## 2. Plan
Claude Code/Cowork: delegate to **planner** with the goal, constraints, and files. Chat: write the plan yourself in the same shape (goal, non-goals, steps with owner, acceptance criteria, risks).

## 3. Assign roles
| Role | Model | Use when |
|---|---|---|
| explorer | haiku | locating code or files |
| researcher | sonnet | current facts, sources, comparisons |
| implementer | sonnet | one scoped build step |
| critic | opus | independent review before delivery |
| recorder | haiku | updating docs/ records |
| main thread | — | integration, decisions, anything small |

Handoff contract — every delegation states: goal, inputs (paths/links), constraints, output format, and a length cap. Run independent steps in parallel. Do not delegate work that is faster to do inline; every subagent costs its own tokens and returns text into your context.

For parallel code changes on separate parts, consider subagents with `isolation: worktree` so edits don't collide.

In chat (no subagents): run the same roles as sequential phases, label each phase in one line, and keep intermediate notes out of the reply.

## 4. Integrate
Merge results yourself. Resolve conflicts between role outputs explicitly; never paste raw subagent reports to the user.

## 5. Verify
- Run the acceptance criteria. Code: `verification-loop` or the project's test/build command.
- Review depth follows the quality mode (see `architect` §6): lite = self-check; standard = **critic** on L work; max = critic on M and L plus `council` for key trade-offs. The critic reviews against the original requirements in a fresh context. Fix [치명]/[중요] items before delivery.
- Contested decisions with several valid paths: `council`.
- End the deliverable with one line: skipped / not verified / main risk.

## 6. Record and report
- If docs/ exists: **recorder** (or `project-log`) updates PROGRESS, DECISIONS, CHANGELOG.
- Report: outcome, deliverable, open risks (1–2 lines), one next step. No recap of the process.
- Long session or topic change: offer a ≤10-line handoff summary and suggest /clear or a new chat.
