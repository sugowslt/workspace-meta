# Workspace-Meta Sync Policy (Always-On)

기준일: 2026-03-02

목적: 데스크탑/노트북 어디서 작업하더라도 `workspace-meta`가 항상 최신 상태를 유지하고, 진행 현황이 즉시 공유되도록 강제한다.

## 1) 절대 원칙
- `workspace-meta`는 작업 기록의 단일 기준(source of truth)으로 사용한다.
- 작업 시작 전 반드시 필독 파일을 읽고 시작한다.
- 작업 종료 시 반드시 상태 문서를 최신화한 뒤 공유(커밋/푸시)한다.
- 모든 커밋 메시지는 한국어로, 짧고 자연스럽게 작성한다. 길게 설명하기보다 변경 내용을 바로 알 수 있게 적는다.
- 코드/설정/운영 흐름 변경 시 README에 변경점뿐 아니라 트러블슈팅(증상/원인/해결/선택 이유)도 상세히 남긴다.
- 위 절차를 수행하지 않으면 작업을 “완료”로 선언하지 않는다.

## 2) 작업 시작 전 필수(Pre-Work)
아래 파일을 순서대로 읽는다.
1. `MEMORY_BOOTSTRAP.md`
2. `USER_MASTER_PROFILE.md`
3. `AI_CONTEXT.md`
4. `WORKSTATE.md`
5. `SESSION_LOG.md`
6. `.copilot-instructions.md`
7. `WORKSPACE_META_SYNC_POLICY.md`

시작 보고 형식(필수)
- 현재 상태 3~5줄
- 이번 세션 목표 1줄
- 종료 시 업데이트할 문서 목록 1줄

## 3) 작업 종료 후 필수(Post-Work)
아래 3개를 항상 최신화한다.
- `WORKSTATE.md`: 현재 완료 상태/다음 작업/기준일
- `SESSION_LOG.md`: 날짜, 기기, 완료 작업, 검증, 다음 시작점
- 필요 시 관련 기준 문서(`AI_CONTEXT.md`, `ENVIRONMENT_BASELINE.md`) 동기화

종료 보고 형식(필수)
- 수정 파일
- 검증 결과
- 다음 시작점

## 4) 공유/동기화 절차(필수)
1. `workspace-meta` 커밋/푸시
2. 슈퍼 레포(`SettleSpan`)에서 submodule 포인터 커밋/푸시
3. 다음 기기에서 `git pull` + `git submodule update --init --recursive`

## 5) 빠른 체크리스트
- [ ] 시작 전 필독 7개 완료
- [ ] 작업 종료 후 `WORKSTATE.md` 업데이트
- [ ] 작업 종료 후 `SESSION_LOG.md` 업데이트
- [ ] 커밋 메시지 한국어/간결 작성 확인
- [ ] README 트러블슈팅 상세 기록 확인
- [ ] `workspace-meta` push 완료
- [ ] 슈퍼 레포 포인터 push 완료
