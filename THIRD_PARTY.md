# Third-party components

## Vendored (copied unmodified into plugins/harness/skills/)
| Skill | Source | Commit | License |
|---|---|---|---|
| council | affaan-m/ECC (via fork huiyeong-J/ECC) | 4adeee6 (2026-11-19) | MIT — licenses/ECC-MIT-LICENSE |
| search-first | 〃 | 〃 | 〃 |
| verification-loop | 〃 | 〃 | 〃 |
| skill-scout | 〃 | 〃 | 〃 |
| mcp-dependency-review | 〃 | 〃 | 〃 |

To update: compare the fork/upstream at a newer commit, read the diff, then copy and bump this table (see the harness-update skill).

## Referenced, not vendored
| Repo | Fork | Status | Why |
|---|---|---|---|
| affaan-m/ECC | huiyeong-J/ECC @ 4adeee6 | 5 skills vendored; full plugin **not** installed | 72 agents + 328 skills would load their descriptions into every session; ECC's own README recommends a selective profile when context footprint matters |
| DietrichGebert/ponytail | huiyeong-J/ponytail @ ebd8654 | optional Claude Code plugin for coding projects | minimal-code discipline; hooks need Node.js; writes a per-turn CSV ledger by default |
| morluto/rea | huiyeong-J/rea @ 13fba27 | not installed | reverse-engineering MCP (binaries, runtime); unrelated to harness goals; install per project only when doing RE work |
