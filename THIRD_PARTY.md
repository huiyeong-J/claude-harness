# Third-party components

## Vendored (copied unmodified into plugins/harness/skills/)
| Skill | Source | Commit | License |
|---|---|---|---|
| council | affaan-m/ECC (via fork huiyeong-J/ECC) | 4adeee6 (2026-11-19) | MIT — licenses/ECC-MIT-LICENSE |
| search-first | 〃 | 〃 | 〃 |
| verification-loop | 〃 | 〃 | 〃 |
| skill-scout | 〃 | 〃 | 〃 |
| mcp-dependency-review | 〃 | 〃 | 〃 |
| library/karpathy-guidelines.md (architect library) | forrestchang/andrej-karpathy-skills (via fork huiyeong-J/andrej-karpathy-skills) | 2c60614 (2026-04-20) | MIT (declared in upstream README and SKILL.md frontmatter; upstream has no LICENSE file) |

Ideas adapted (not copied): ECC agent-sort (DAILY vs LIBRARY), lean context profile and skill-triggers (catalog design); ponytail's "ladder" and intensity levels (build ladder, quality modes).

To update: compare the fork/upstream at a newer commit, read the diff, then copy and bump this table (see the harness-update skill).

## Referenced, not vendored
| Repo | Fork | Status | Why |
|---|---|---|---|
| affaan-m/ECC | huiyeong-J/ECC @ 4adeee6 | 5 skills vendored; full plugin **not** installed | 72 agents + 328 skills would load their descriptions into every session; ECC's own README recommends a selective profile when context footprint matters |
| DietrichGebert/ponytail | huiyeong-J/ponytail @ ebd8654 | optional Claude Code plugin for coding projects | minimal-code discipline; hooks need Node.js; writes a per-turn CSV ledger by default |
| morluto/rea | huiyeong-J/rea @ 13fba27 | not installed | reverse-engineering MCP (binaries, runtime); unrelated to harness goals; install per project only when doing RE work |
