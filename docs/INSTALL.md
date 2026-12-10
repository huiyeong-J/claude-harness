# 설치·적용 가이드

전체 그림: 이 저장소 하나가 **플러그인 마켓플레이스**입니다. claude.ai 계정에 한 번 추가하면 웹·데스크톱·모바일 채팅과 Cowork에 적용되고, 같은 계정으로 로그인한 모든 PC의 Claude Code에도 자동 동기화됩니다.

| 구성 요소 | 채팅(웹·데스크톱·모바일) | Cowork | Claude Code |
|---|---|---|---|
| 스킬 (architect, orchestrate, critical-review, project-log, library-intake, harness-update, project-kickoff + ECC 5종) | ✅ | ✅ | ✅ |
| 서브에이전트 6종 (planner·researcher·explorer·implementer·critic·recorder) | ✗ (스킬이 순차 단계로 대체) | ✅ | ✅ |
| 훅 (핵심 규칙 주입, 위험 명령 차단, 비밀파일 보호, 세션 로그) | ✗ | ✅ | ✅ |
| 계정 지침 (account/instructions-for-claude.md) | ✅ | ✅ | ✗ (훅이 HARNESS.md로 대체) |

## 1단계 — claude.ai 계정에 마켓플레이스 추가 (1회)
1. claude.ai 또는 데스크톱 앱 → **Customize → Plugins** → **Add → Add marketplace**
2. `huiyeong-J/claude-harness` 입력 → 목록에서 **harness** 추가
3. 비공개 저장소가 보이지 않으면 Claude GitHub 앱이 이 저장소에 접근할 수 있는지 확인하세요. 그래도 안 되면 대안으로 `plugins/harness` 폴더를 zip으로 묶어 **Add → Upload plugin**으로 올립니다(이 경우 자동 업데이트는 되지 않음).

## 2단계 — 계정 지침 교체 (1회)
설정 → **Instructions for Claude**에 `account/instructions-for-claude.md`의 코드 블록을 붙여넣습니다. 이 프로젝트에는 `account/project-instructions.md`를 추가합니다.

## 3단계 — 각 PC의 Claude Code 확인
- Claude Code **v2.1.273 이상**, claude.ai 계정으로 로그인(API 키 로그인은 동기화 안 됨)하면 1단계 플러그인이 시작 시 자동으로 들어옵니다. `/plugin`에서 harness가 보이면 정상입니다.
- **같은 플러그인을 `/plugin marketplace add`로 또 설치하지 마세요.** 두 번 로드되어 규칙이 중복 주입됩니다.
- **Windows:** 훅은 bash 스크립트라 [Git for Windows](https://git-scm.com/download/win)가 필요합니다. 설치 후 Claude Code를 다시 시작하세요.
- 확인: 새 세션에서 `/context` → 하네스 규칙이 보이는지, `/hooks` → harness 훅 4개가 보이는지 확인합니다.

## 4단계 — 프로젝트마다
프로젝트 폴더에서 Claude Code를 열고 목표를 말하거나 `/harness:architect`를 실행 → 구성안 1장 → "확정" → CLAUDE.md, docs/ 기록, 필요한 라이브러리 항목이 자동으로 만들어집니다. 이후 세션은 docs/PROGRESS.md 앞부분을 자동으로 읽고 시작합니다. 자세한 사용법: [USAGE.md](USAGE.md)

## 5단계 — 모바일에서 저장소 작업(Claude Code 클라우드 세션)
클라우드 세션은 PC에 설치한 플러그인을 읽지 않습니다. 해당 프로젝트의 `.claude/settings.json`에 `templates/settings.cloud.json` 내용을 병합해 커밋하세요. 비공개 저장소를 클라우드 환경이 복제하지 못하면 플러그인이 빠진 채 시작하므로, 그때는 저장소 접근 권한을 확인합니다.

## 선택 — fork한 저장소
| 저장소 | 권장 | 방법 |
|---|---|---|
| ponytail | 코딩 프로젝트에서만 | `claude plugin marketplace add huiyeong-J/ponytail` → 프로젝트 폴더에서 `claude plugin install ponytail@ponytail --scope project`. Node.js 필요. 기본값으로 턴마다 CSV 기록(`~/.config/ponytail/`)을 남기며 `/config`에서 끌 수 있음 |
| ECC 전체 | 비권장 | 필요한 스킬 5개는 이미 포함. 더 필요하면 harness-update로 개별 검토 |
| rea | 필요할 때만 | 역공학 작업을 하는 프로젝트에서 공식 안내(`npx rea-agents setup`)대로 프로젝트 범위로만 설치 |

## 선택 — 옵시디언 / 노션
- **옵시디언(무료, MCP 불필요):** 이 저장소나 프로젝트 저장소를 PC에 clone → 옵시디언에서 폴더를 vault로 열기 → 커뮤니티 플러그인 *Obsidian Git*으로 자동 pull/push. 기록이 순수 Markdown이라 그대로 보입니다.
- **노션:** 이미 연결되어 있습니다. 인수인계 요약을 공유용으로 올리고 싶을 때만 "노션에 저장해줘"라고 요청하세요. 원본은 GitHub에 둡니다.

## 선택 — PC에 하네스 저장소 받아 두기 (내 자료 등록용)
`library-intake`로 만든 항목을 저장소에 반영하려면 PC에 한 번 clone해 둡니다.
```powershell
git clone https://github.com/huiyeong-J/claude-harness $HOME\claude-harness
```
이후 그 폴더에서 `claude`를 열고 "라이브러리에 추가해줘"라고 요청합니다. 사용법은 [USAGE.md](USAGE.md)를 참고하세요.

## 품질 모드 기본값
Claude Code에서 `/config` → harness의 **품질 모드 기본값**(lite / standard / max)을 고릅니다. 채팅·모바일은 계정 지침의 `Default quality mode` 줄을 바꿉니다.

## 업데이트 받기
플러그인은 `plugin.json`의 `version`에 고정됩니다. 새 버전을 push하면 claude.ai에서 마켓플레이스를 다시 동기화(또는 Claude Code 재시작)할 때 반영됩니다. 매월 예약 작업이 `docs/updates/`에 점검 보고서를 올리며, 승인한 항목만 반영합니다.
