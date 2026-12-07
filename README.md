# claude-harness

희영의 개인 Claude 작업 체계. 이 저장소 하나를 claude.ai 계정에 마켓플레이스로 추가하면 채팅(웹·데스크톱·모바일), Cowork, 모든 PC의 Claude Code에 같은 규칙이 적용됩니다. → 설치: [docs/INSTALL.md](docs/INSTALL.md)

Claude Code에서 직접 설치할 때(계정 동기화를 쓰지 않는 PC만): `/plugin install harness --marketplace huiyeong-J/claude-harness`

## 8가지 목표 → 구현 위치
| # | 목표 | 구현 |
|---|---|---|
| 1 | 역할 분담과 "머리" 역할 | `skills/orchestrate`, `agents/` 6종 (모델별 역할 배분) |
| 2 | 답하기 전 객관적 재검토 | `skills/critical-review`, `agents/critic`, `skills/council` |
| 3 | 토큰 효율 | `core/HARNESS.md` §4, 작업 크기(S/M/L) 분류, haiku 위임, 에이전트 출력 길이 제한, 최소 스킬 구성 |
| 4 | 스스로 비판적 사고 | `critical-review` (반례·반대 논거·사실 검증), `critic` |
| 5 | 최신 MCP·md·스킬 선별·업데이트 | `skills/harness-update` (점수표 + 승인), 월간 예약 작업 → `docs/updates/` |
| 6 | 하네스 md, 훅, 프로젝트 지침 md | `core/HARNESS.md`, `hooks/hooks.json` + `scripts/`, `skills/project-kickoff/templates/CLAUDE.md` |
| 7 | 경과 기록·업데이트 관리 | `skills/project-log`, `agents/recorder`, SessionEnd 로그 훅, `CHANGELOG.md` |
| 8 | 커뮤니티 방식 검토 | [docs/COMMUNITY-REVIEW.md](docs/COMMUNITY-REVIEW.md) |

## 구조
```
.claude-plugin/marketplace.json      마켓플레이스 "huiyeong"
plugins/harness/
  .claude-plugin/plugin.json         플러그인 "harness" (version 올려야 업데이트 반영)
  core/HARNESS.md                    세션 시작 시 주입되는 핵심 규칙 (60줄 이내)
  hooks/hooks.json, scripts/*.sh     훅 4개
  agents/                            planner, researcher, explorer, implementer, critic, recorder
  skills/                            자체 5개 + ECC 선별 5개
account/                             claude.ai 설정에 붙여넣을 지침
docs/                                설치 가이드, 커뮤니티 검토, 이 저장소 자체의 기록
THIRD_PARTY.md, licenses/            외부 구성요소 출처·라이선스
```

## 원칙
- 늘리기보다 줄이기: 설치된 스킬·MCP는 매 세션 컨텍스트 비용을 냅니다.
- 반드시 지켜야 하는 규칙만 훅으로, 나머지는 지침으로.
- 외부 도구는 점수표와 승인을 거쳐서만 들입니다.
