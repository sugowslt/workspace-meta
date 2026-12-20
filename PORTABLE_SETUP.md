# Laptop/Desktop Sync Guide

## 목표
- 데스크탑/노트북에서 `SettleSpan`를 거의 동일한 상태로 사용
- 프로젝트별 독립 레포 구조 유지 + 상위 폴더 구조 고정
- 매 세션 시작 전에 같은 메타 문서를 읽고 동일 맥락으로 작업

## 1) 동기화 전략 (권장 아키텍처)

### 기본 구조
- 상위 워크스페이스: `SettleSpan` (슈퍼 레포)
- 하위 독립 레포(서브모듈):
  - `project1` -> `kotlin-payment-core-api`
  - `project2` -> `kotlin-order-settlement-async`
  - `project3` -> `kotlin-backend-observability-lab`
  - `workspace-meta` -> `workspace-meta`

### 왜 이 구조인가
- `project1/2/3`는 이력/이슈/포트폴리오를 분리 유지
- `SettleSpan`는 폴더 레이아웃을 고정 관리
- `workspace-meta`를 같이 버전 관리해 AI 컨텍스트 손실 최소화

## 2) 최초 1회 셋업

### 데스크탑(기준 환경)
1. `SettleSpan`를 Git 초기화(아직 없으면)
2. 하위 폴더를 서브모듈로 등록

예시 명령:
```powershell
cd <parent>
git clone https://github.com/sugowslt/SettleSpan.git SettleSpan
cd SettleSpan
git submodule add https://github.com/sugowslt/kotlin-payment-core-api.git project1
# project2, project3, workspace-meta도 레포 생성 후 동일하게 add
git commit -m "chore: 멀티 디바이스 작업용 서브모듈 구조 추가"
git push
```

### 노트북(추가 환경)
```powershell
git clone https://github.com/sugowslt/SettleSpan.git SettleSpan
cd SettleSpan
git submodule update --init --recursive
```

## 3) 개발 도구 설치 (양쪽 동일)

### 개발 도구 설치
- JDK 17 (Temurin)
- Git
- VS Code
- Docker Desktop
- IntelliJ IDEA Community
- Postman
- DBeaver

### VS Code 권장
- Settings Sync 로그인 활성화 (확장/설정 동기화)
- 같은 워크스페이스 폴더 구조 유지: `SettleSpan/project1`, `project2`, `project3`, `workspace-meta`

## 4) 일상 동기화 루틴

### A 기기에서 작업 후
1. `projectX`에서 **한국어 짧은 커밋 메시지로** `commit/push`
2. `workspace-meta` 변경이 있으면 해당 레포도 **한국어 짧은 커밋 메시지로** `commit/push`
3. `SettleSpan`(슈퍼 레포)에서 submodule 포인터를 **한국어 짧은 커밋 메시지로** `commit/push`

### B 기기에서 이어서 작업 전
```powershell
cd SettleSpan
git pull
git submodule update --init --recursive
```

주의:
- 같은 파일을 양쪽에서 동시에 수정하지 않기
- 충돌 발생 시 항상 최신 의도 확인 후 수동 병합

## 5) 실행 확인 (project1)
- `cd project1`
- `./gradlew test` (Windows: `.\gradlew.bat test`)
- 필요 시 실행: `.\gradlew.bat bootRun --args="--server.port=8081"`

## 6) AI 대화 컨텍스트 복원
중요:
- Copilot 채팅 자체 히스토리는 장치 간 100% 동일 복제가 어려울 수 있음
- 대신 아래 파일들을 항상 최신으로 유지하면 사실상 같은 맥락으로 재시작 가능
  - `workspace-meta/AI_PROFILE.md`
  - `workspace-meta/AI_CONTEXT.md`
  - `workspace-meta/ENVIRONMENT_BASELINE.md`
  - `workspace-meta/SESSION_LOG.md`
  - `workspace-meta/WORKSTATE.md`
  - `workspace-meta/REPO_NAMES.md`
  - `workspace-meta/WORKSPACE_ORGANIZATION.md`
  - `project1/week1-issues.md` (또는 현재 진행 프로젝트의 issues 문서)

## 7) 시작 프롬프트 템플릿 (노트북 첫 대화)
"먼저 workspace-meta/AI_PROFILE.md, workspace-meta/AI_CONTEXT.md, workspace-meta/.copilot-instructions.md 읽고,
workspace-meta/ENVIRONMENT_BASELINE.md, workspace-meta/SESSION_LOG.md, workspace-meta/WORKSTATE.md도 함께 읽어서
현재 상태를 요약한 뒤 project1/week1-issues.md 기준으로 다음 이슈부터 이어서 진행해줘"

## 8) 동기화 체크리스트
- [ ] SettleSpan(super repo) 최신 pull 완료
- [ ] project1 최신 pull 완료
- [ ] project2/project3(해당 시) 최신 pull 완료
- [ ] workspace-meta 최신본 반영 (핵심)
- [ ] `./gradlew test` 통과
- [ ] 다음 작업 이슈 확인 (`week1-issues.md`)
- [ ] `WORKSPACE_META_SYNC_POLICY.md` 기준으로 `WORKSTATE.md`/`SESSION_LOG.md` 최신화 확인

