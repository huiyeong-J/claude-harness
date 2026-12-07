# CHANGELOG

형식: [Keep a Changelog](https://keepachangelog.com/ko/1.1.0/). 플러그인 버전은 `plugins/harness/.claude-plugin/plugin.json`의 `version`과 맞춥니다.

## [0.1.0] - 2026-12-07
### Added
- 마켓플레이스 `huiyeong`, 플러그인 `harness`
- 핵심 규칙 `core/HARNESS.md` (SessionStart 훅으로 주입, compact 후 재주입)
- 훅: 위험 셸 명령 차단/확인, 비밀 파일 접근 차단, 세션 종료 로그
- 에이전트 6종: planner, researcher, explorer, implementer, critic, recorder
- 스킬: orchestrate, critical-review, project-log, harness-update, project-kickoff
- ECC(4adeee6)에서 선별한 스킬 5종: council, search-first, verification-loop, skill-scout, mcp-dependency-review
- 계정 지침, 설치 가이드, 커뮤니티 방식 검토
