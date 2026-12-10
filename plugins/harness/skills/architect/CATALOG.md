# CATALOG — what the architect can pick from

One line per item. Read this file whole; open an item's file only after selecting it.
Cost = context added when used: ● low (<1k tokens) ●● medium ●●● high (subagent runs or large files).
Where = C chat (web/desktop/mobile) · W Cowork · K Claude Code.
Kinds: **I** installed with the harness (already loaded) · **L** library (load/activate on demand) · **T** tool or connector in the user's account (check it is enabled in this session) · **P** separate plugin (install needs approval).

## Harness — installed (I)
| id | when | cost | where |
|---|---|---|---|
| orchestrate | run any L work by roles | ● | CWK |
| critical-review | re-examine question + draft before delivery | ● | CWK |
| project-log | records, checkpoints, handoff summary | ● | CWK |
| project-kickoff | create CLAUDE.md, settings, docs/ for a project folder | ● | WK |
| library-intake | the user brings a new skill/md/plugin to add | ● | CWK |
| harness-update | monthly review; add/remove tools | ●● | CWK |
| council | go/no-go and trade-off decisions (4 voices) | ●● | CWK |
| search-first | before writing code or a utility: find existing tools/packages | ●● | CWK |
| verification-loop | code: build, types, lint, tests, security grep, diff | ●● | K |
| skill-scout | before creating any new skill | ● | CWK |
| mcp-dependency-review | before approving an MCP config | ● | CWK |
| agents: planner, researcher, explorer, implementer, critic, recorder | roles (see orchestrate) | ●●● | WK |

## Library — on demand (L) — files in `library/`
| id | when | triggers | cost | where |
|---|---|---|---|---|
| spec-writing | every M/L project: done criteria, scope, non-goals | 요구사항, 완료 기준, 범위 | ● | CWK |
| karpathy-guidelines | coding: think first, simplicity, surgical changes, verify | 코드, 리팩터, 버그 | ● | CWK |
| doc-quality | documents: structure, evidence, tone, surgical revisions | 보고서, 기획서, 문서 수정 | ● | CWK |
| ops-safety | Todoist/Notion/calendar writes, bulk edits, shared projects | 할 일, 일정, 노션, 투두이스트 | ● | CWK |
| content-brief | slides, posters, SNS, thumbnails: brief before design | 슬라이드, 포스터, 썸네일, 콘텐츠 | ● | CWK |

## Account tools (T) — use only if present in this session
| id | when | where |
|---|---|---|
| GitHub (repo access in Claude Code / cloud sessions) | code, versioning, harness repo | K |
| Todoist connector | tasks, projects, reminders, shared projects | CWK |
| Notion connector | pages, databases, notes, shared docs | CWK |
| Canva connector + canva:* skills | editable designs, flyers, SNS posts, resizing, brand check | CW |
| claude.ai artifact types: Docs, Slides, Sheets, Design, Dashboard, Whiteboard | the default format for documents, decks, tables, designs in chat | C |
| docx / pptx / xlsx / pdf skills | only when the user names that file format | CWK |
| engineering:code-review, design:design-critique (plugins, if enabled) | extra review lenses | CWK |

## Separate plugins (P) — propose, don't install
| id | when | note |
|---|---|---|
| ponytail (huiyeong-J/ponytail) | coding projects where minimal code and cost tracking matter | needs Node.js; project scope; writes a per-turn CSV ledger unless turned off |
| superpowers (official directory) | trial on one coding project | overlaps orchestrate; evaluate via harness-update |
| rea (huiyeong-J/rea) | reverse-engineering binaries only | heavy; project scope only |
