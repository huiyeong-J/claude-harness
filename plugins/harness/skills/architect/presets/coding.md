# Preset: coding (apps, scripts, automation code)

## Default setup
- Roles (the quality-mode table in architect §6 overrides this): planner(opus) → explorer(haiku) → implementer(sonnet, one step each) → critic(opus) → recorder(haiku). M work: skip planner, main thread plans.
- Skills: search-first (before new code), verification-loop (before "done").
- Library: spec-writing, karpathy-guidelines (activate in the project).
- Tools: GitHub when the code lives in a repo. Proposals only: ponytail for long-running codebases.

## Done criteria pattern
- Behaviour: "<input> → <expected output>", checked by a test or a command.
- Quality gate: the project's test/build/lint command passes; no new warnings.
- Scope: list what is explicitly out (features, platforms).

## Watch-outs
- Ask for the check command up front; without one, write the first test before the feature.
- Secrets: never in code or commits; use .env (blocked from reading) and ask for values.
- Destructive git or shell steps are guarded; don't route around the guard.
- New dependency → justify in one line (why not stdlib/existing).
- For parallel edits on separate parts, use subagents with `isolation: worktree`.
