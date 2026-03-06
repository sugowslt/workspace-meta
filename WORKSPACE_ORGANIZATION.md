# Workspace Organization Rules

이 워크스페이스는 "루트 최소화 + 목적별 폴더 분리"를 기본 원칙으로 유지합니다.

## 1) 루트 폴더 규칙
- 루트에는 프로젝트 폴더와 메타 폴더만 둡니다.
- 허용: `project1/`, `project2/`, `project3/`, `workspace-meta/`
- 루트에 단일 문서/임시 파일 생성 금지 (필요 시 즉시 적절한 하위 폴더로 이동)

## 2) 메타 문서 규칙
- AI/컨텍스트/템플릿/리포 메모는 `workspace-meta/`에만 저장합니다.
- 예: `AI_PROFILE.md`, `AI_CONTEXT.md`, `.copilot-instructions.md`, `REPO_NAMES.md`

## 3) 각 프로젝트 폴더 규칙
- 공통 코드: `src/`
- 빌드 관련: `build.gradle.kts`, `settings.gradle.kts`, `gradle/`, `gradlew*`
- 문서: `README.md`, `activity-plan.md`, `week*-issues.md`, 설계 문서(`domain-scope.md`, `erd-draft.md`)
- 임시 테스트 파일(`place`, `tmp*`)은 작업 후 즉시 삭제

## 4) 새 파일 정리 원칙
- 같은 성격 파일이 2개 이상 생기면 폴더로 묶습니다.
- 예:
  - 설계 문서 다수 -> `docs/`
  - 운영/스크립트 다수 -> `scripts/`
  - 부하 테스트 자료 다수 -> `perf/`

## 5) 작업 종료 체크
- 루트에 불필요 단일 파일이 남지 않았는지 확인
- 프로젝트 폴더에 임시 파일이 남지 않았는지 확인
- 커밋 대상 변경이 기능/설정/API에 영향 있으면 README 상세 업데이트 반영
- 커밋 메시지가 한국어 상세 규칙을 만족하는지 확인
- 트러블슈팅 발생 시 README 또는 관련 문서에 증상/원인/해결/선택 이유 기록
- 새 규칙이 필요하면 이 문서에 즉시 반영
