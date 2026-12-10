---
name: architect
description: Project designer — for a new project or a large (L) task, pick type, quality mode, done criteria, roles, skills, library items and tools from the catalog, show a one-page setup card, apply after "확정". Use for "프로젝트 시작", "설계해줘". Not for single M deliverables.
---

# Architect

Goal: the user brings a goal (and maybe files); you choose everything else so that quality is highest for the tokens spent. The user approves once.

## 1. Intake (read, don't ask yet)
- Read the request and any attached files. In a repo, have **explorer** summarise README, manifests, and existing CLAUDE.md/docs (≤20 lines).
- Size: S, or a single M deliverable (one letter, one document, one small change) → don't use this skill; follow HARNESS §1. A new project or L work → continue.
- If you cannot open CATALOG.md, presets/ or library/ here (e.g. chat without file access), say so in one line and build the card from the preset names in the table below and the installed skills only.
- Type: pick a primary preset, and a secondary one if the work clearly spans two.
  | Preset | Signals |
  |---|---|
  | `presets/coding.md` | code, app, script, automation code, repo, bug, API |
  | `presets/docs.md` | report, plan, proposal, guide, letter, research write-up, comparison |
  | `presets/life-ops.md` | Todoist, Notion, schedule, routine, tasks, reminders, shared projects |
  | `presets/content.md` | slides, poster, SNS post, thumbnail, video, Canva, visual design |
- Quality mode — first match wins: the user's words ("최고 퀄리티" → max, "가볍게/빨리" → lite) > `Quality:` line in the project CLAUDE.md > the user's default `${user_config.quality_default}` > standard. If that placeholder appears unreplaced (chat), use the account instructions' default, else standard. This gives the **recommended** mode; the user still chooses it on the card (§4) unless they named a mode in this request. Recommend max for irreversible or published work, lite for quick throwaway work.

## 2. Done criteria
Write 2–5 checkable criteria using `library/spec-writing.md`. A criterion must say how it will be checked (command, test, checklist, the user's review). Ask the user only what would be expensive to guess wrong — max 3 questions, each with options and a recommendation.

## 3. Select (read `CATALOG.md` + the chosen preset file only)
For each need, climb this ladder and stop at the first rung that holds:
1. Does it need to exist at all? (cut speculative scope)
2. Already loaded — installed harness skill, agent, or enabled plugin?
3. In the library — load or activate just that file.
4. An existing connector, artifact type, or built-in skill.
5. Only then something new → propose it via `library-intake` / `harness-update`; never install on your own.
Prefer fewer items. Every selected item needs a one-line reason tied to this project.

## 4. Present the setup card (one message, then stop)
```
[구성안] <프로젝트> — 유형: <preset>(+보조) / 크기: M|L
품질 선택: ① lite — 빠르고 저렴 ② standard — 균형 ③ max — 최고 품질, 비용 높음 → 추천: <mode> (<이유 한 줄>)
완료 기준: ① … ② … ③ …
역할: <agent(model) → …>  (채팅에서는 단계로 순차 진행)
켤 것: <installed skills> + 라이브러리: <items>  — 이유 한 줄씩
도구: <connectors / artifact types> (연결됨 | 연결 필요: 승인 필요)
안 쓰는 것: <notable item> — <why, one line>
프로젝트에 추가될 파일: <N개: CLAUDE.md, docs/…, .claude/skills/<id>/ …> (커밋 대상)
예상 비용: 낮음|중간|높음 · 기록: <docs/ path or "채팅 인수인계">
질문(있으면 ≤2, 품질 선택 포함 ≤3): …
→ 품질은 번호나 이름으로 답해 주세요. "확정"만 하시면 추천 모드로 진행합니다.
→ "확정" 하시면 적용합니다. 바꿀 항목만 말씀하셔도 됩니다.
```

## 5. Apply (after "확정")
- **Claude Code / Cowork with a project folder**
  - No CLAUDE.md or docs/ yet → run the `project-kickoff` steps, using answers already collected (don't re-ask).
  - Add/update in CLAUDE.md: `Preset: <name>` and `Quality: <mode>` lines (keep it under 60 lines).
  - Activate each selected library item for this project only: copy `${CLAUDE_PLUGIN_ROOT}/skills/architect/library/<id>.md` to `.claude/skills/<id>/SKILL.md` (Claude Code picks it up live; run `/reload-skills` if it doesn't appear).
  - Record the setup in docs/DECISIONS.md and the plan steps in docs/PROGRESS.md "다음 할 일".
- **Chat (web/mobile)**: read the selected library files now and follow them in this conversation. If the user works in a claude.ai Project, offer a ≤8-line block to paste into its instructions so the setup persists.
- Changing a connector, installing a plugin, or anything that writes outside the project → ask first.

## 6. Run
Hand over to `orchestrate` with the selected roles. Apply the quality mode:
| | lite | standard | max |
|---|---|---|---|
| Delegation | explorer only, if any | as the plan needs | as the plan needs |
| Review | self-check (`critical-review` S) | critic on L work | critic on M and L, plus `council` for key trade-offs |
| Facts | verify what the user relies on | verify current facts | researcher fact-checks every current claim |
| Verification | one acceptance check | all acceptance criteria | all criteria + `verification-loop` for code |
Every deliverable ends with one line: skipped / not verified / main risk.

## 7. Close
When the project or a milestone ends: update records, then a 3-line retrospective in DECISIONS.md — which selected items helped, which were unused, what was missing. Feed missing items to `library-intake` and unused ones to the next `harness-update`.
Activated copies in `.claude/skills/` don't follow later library updates: delete the unused ones, and when resuming an old project compare each copy with the current library file and offer to refresh it.
