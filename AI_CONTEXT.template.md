# Project AI Context Template

> 새 프로젝트 시작 시 복사해서 `AI_CONTEXT.md`로 사용하세요.
> 이 파일은 **프로젝트별 정보**를 담습니다.

---

## Project Overview

- Project Name: {{PROJECT_NAME}}
- Repository Type: Portfolio / Side Project / Practice
- Current Phase: {{PHASE}}
- Target Completion: {{TARGET_DATE}}
- Deployment Plan: {{DEPLOYMENT_PLAN}} (예: "코드는 배포 가능 수준, 실제 배포는 미실시")

## Why This Project

- Goal 1: {{GOAL_1}}
- Goal 2: {{GOAL_2}}
- Goal 3: {{GOAL_3}}

## Target Role Alignment

- Target Roles: {{TARGET_ROLES}} (예: Python Backend / Data Engineer)
- This project should prove:
  - {{PROOF_1}}
  - {{PROOF_2}}
  - {{PROOF_3}}

## Tech Stack (Current)

- Frontend: {{FRONTEND_STACK}}
- Backend: {{BACKEND_STACK}}
- Data/Infra: {{DATA_INFRA_STACK}}
- Test/Quality: {{QUALITY_STACK}}

## Architecture Rules

- Rule 1: Service Layer or Adapter pattern 유지
- Rule 2: Provider/환경변수로 구현체 전환 가능해야 함
- Rule 3: UI/Store/Service 관심사 분리

## Definition of Done (DoD)

- [ ] 기능 동작 확인
- [ ] lint/type-check/test/build 통과
- [ ] README 상세 업데이트
- [ ] 트러블슈팅 발생 시 README/문서에 증상-원인-해결-선택 이유 기록
- [ ] 커밋 메시지 한국어 상세 작성
- [ ] 다음 단계가 문서에 반영됨

## Environment Switch (Example)

```dotenv
# mock / http / supabase 등
VITE_API_PROVIDER={{API_PROVIDER}}
VITE_API_BASE_URL={{API_BASE_URL}}
```

## What AI Must Do

1. 먼저 `AI_PROFILE.md` + 이 파일(`AI_CONTEXT.md`)을 읽고 작업 시작
2. 요구사항이 모호하면 구현 가능한 최소범위를 제안
3. 코드 수정 후 검증 결과를 반드시 보고
4. 프로젝트 목적(포트폴리오/학습/운영)을 벗어나지 않기

## What AI Must Avoid

- 불필요한 대규모 리팩토링
- 검증 없는 “완료” 선언
- 요구되지 않은 기능 확장
