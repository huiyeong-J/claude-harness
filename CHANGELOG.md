# CHANGELOG

형식: [Keep a Changelog](https://keepachangelog.com/ko/1.1.0/). 플러그인 버전은 `plugins/harness/.claude-plugin/plugin.json`의 `version`과 맞춥니다.

## [0.2.1] - 2026-12-10
### Changed
- architect: 구성안에서 품질 모드를 매번 사용자가 선택(추천 모드 표시, "확정"만 하면 추천 모드). 요청에 모드를 적은 경우는 묻지 않음

## [0.2.0] - 2026-12-10
### Added
- `architect` 스킬(프로젝트 설계자): 유형·크기·품질 모드·완료 기준 판정 → 구성안 1장 → "확정" → 적용·기록·회고
- `CATALOG.md`, 프리셋 4종(coding, docs, life-ops, content), 라이브러리 5종(spec-writing, karpathy-guidelines, doc-quality, ops-safety, content-brief) — 선택될 때만 로드
- `library-intake` 스킬: 사용자 자료 검토·점수·변환·등록
- 품질 모드 lite/standard/max, 플러그인 설정 `quality_default`(Claude Code `/config`), 세션 시작 시 기본값·프로젝트 값 주입
- docs/USAGE.md
### Changed
- HARNESS.md: 품질 모드, architect 입구, "만들기 전 사다리", 결과물 끝 위험 한 줄
- planner: "단계 → 검증" 형식 / implementer: 외과적 수정 원칙 (Karpathy 가이드라인)
- orchestrate: 품질 모드별 검토 강도 / project-kickoff: architect의 적용 단계로 축소
- harness-update: karpathy 원본 추적, 계정 플러그인·라이브러리 사용률 점검
- 계정 지침: architect 시작, 품질 기본값 줄

## [0.1.0] - 2026-12-07
### Added
- 마켓플레이스 `huiyeong`, 플러그인 `harness`
- 핵심 규칙 `core/HARNESS.md` (SessionStart 훅으로 주입, compact 후 재주입)
- 훅: 위험 셸 명령 차단/확인, 비밀 파일 접근 차단, 세션 종료 로그
- 에이전트 6종: planner, researcher, explorer, implementer, critic, recorder
- 스킬: orchestrate, critical-review, project-log, harness-update, project-kickoff
- ECC(4adeee6)에서 선별한 스킬 5종: council, search-first, verification-loop, skill-scout, mcp-dependency-review
- 계정 지침, 설치 가이드, 커뮤니티 방식 검토
