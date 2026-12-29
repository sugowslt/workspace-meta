# 100% 동일 작업환경 동기화 가이드 (Desktop ↔ Laptop)

## 저장소 구성
- `SettleSpan` 루트: 슈퍼 레포 초기화 완료
- `project1`: 서브모듈 등록 완료 (`settlespan_payment`)
- `project2`: 서브모듈 등록 완료 (`settlespan_settlement`)
- `project3`: 서브모듈 등록 완료 (`settlespan_observability`)
- `workspace-meta`: 서브모듈 등록 완료 (`workspace-meta`)

## 목표 상태
- `SettleSpan` = 슈퍼 레포 (구조 고정)
- `project1`, `project2`, `project3`, `workspace-meta` = 각각 독립 레포(서브모듈)
- 어느 기기든 `SettleSpan` 하나 clone + submodule update로 동일 구조 복원

---

## 1) 새 기기에서 복제
```powershell
git clone https://github.com/sugowslt/SettleSpan.git SettleSpan
cd SettleSpan
git submodule update --init --recursive
```

이렇게 하면 폴더 구조와 각 프로젝트 상태가 데스크탑과 동일하게 복원됩니다.

---

## 2) 일상 루틴 (양기기 공통)

### 작업 시작 전
1. `cd SettleSpan`
2. `git pull`
3. `git submodule update --init --recursive`
4. `project1` 기준 `./gradlew test` 확인
5. `workspace-meta/USER_MASTER_PROFILE.md`, `WORKSTATE.md`, `SESSION_LOG.md` 읽기

### 작업 후
1. 작업한 하위 레포에서 한국어 짧은 커밋 메시지로 commit/push
2. `workspace-meta` 수정했다면 한국어 짧은 커밋 메시지로 commit/push
3. 마지막에 `SettleSpan`(슈퍼 레포)에서 submodule 포인터를 한국어 짧은 커밋 메시지로 commit/push

---

## 3) 충돌 방지 규칙
- 같은 파일을 양기기에서 동시에 수정하지 않기
- 세션 종료 시 `workspace-meta/SESSION_LOG.md` 업데이트
- 세션 종료 시 `workspace-meta/WORKSTATE.md`도 함께 업데이트
- 기능 변경 커밋은 반드시 README 업데이트 포함
- 기능/설정/운영 변경 시 README에 트러블슈팅을 상세 기록
- `workspace-meta/WORKSPACE_META_SYNC_POLICY.md` 체크리스트 준수
