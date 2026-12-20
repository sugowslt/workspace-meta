# 100% 동일 작업환경 동기화 가이드 (Desktop ↔ Laptop)

## 현재 상태 (2026-02-17)
- `SettleSpan` 루트: 슈퍼 레포 초기화 완료
- `project1`: 서브모듈 등록 완료 (`kotlin-payment-core-api`)
- `project2`: 서브모듈 등록 완료 (`kotlin-order-settlement-async`)
- `project3`: 서브모듈 등록 완료 (`kotlin-backend-observability-lab`)
- `workspace-meta`: 서브모듈 등록 완료 (`workspace-meta`)

## 목표 상태
- `SettleSpan` = 슈퍼 레포 (구조 고정)
- `project1`, `project2`, `project3`, `workspace-meta` = 각각 독립 레포(서브모듈)
- 어느 기기든 `SettleSpan` 하나 clone + submodule update로 동일 구조 복원

---

## 1) GitHub에 먼저 준비할 레포
필요 레포:
1. SettleSpan (슈퍼 레포)
2. kotlin-payment-core-api (이미 있음)
3. kotlin-order-settlement-async
4. kotlin-backend-observability-lab
5. workspace-meta

---

## 2) 데스크탑에서 1회 설정 (복붙)

### A. workspace-meta 독립 레포 초기화 + 원격 연결
```powershell
cd C:\SettleSpan\workspace-meta
git init
git branch -M main
git add .
git commit -m "docs: workspace-meta 초기 컨텍스트 문서 등록"
# 아래 URL은 실제 생성한 repo로 교체
git remote add origin <workspace-meta-repo-url>
git push -u origin main
```

### B. project2 / project3 레포 생성 후 연결
(각 폴더별로 init/commit/remote/push 수행)

### C. SettleSpan(슈퍼 레포)에서 서브모듈 등록 완료
```powershell
cd C:\SettleSpan
# project1은 이미 등록됨
# 아래 두 줄은 project2/project3 원격이 생긴 뒤 실행
git submodule add <project2-repo-url> project2
git submodule add <project3-repo-url> project3

# workspace-meta도 원격 생긴 뒤 등록
git submodule add <workspace-meta-repo-url> workspace-meta

git add .gitmodules project1 project2 project3 workspace-meta
git commit -m "chore: SettleSpan 워크스페이스 서브모듈 구조 구성"

# 슈퍼 레포 원격 연결
git remote add origin https://github.com/sugowslt/SettleSpan.git
git push -u origin main
```

---

## 3) 노트북에서 복제 (복붙)
```powershell
git clone https://github.com/sugowslt/SettleSpan.git SettleSpan
cd SettleSpan
git submodule update --init --recursive
```

이렇게 하면 폴더 구조와 각 프로젝트 상태가 데스크탑과 동일하게 복원됩니다.

---

## 4) 일상 루틴 (양기기 공통)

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

## 5) 충돌 방지 규칙
- 같은 파일을 양기기에서 동시에 수정하지 않기
- 세션 종료 시 `workspace-meta/SESSION_LOG.md` 업데이트
- 세션 종료 시 `workspace-meta/WORKSTATE.md`도 함께 업데이트
- 기능 변경 커밋은 반드시 README 업데이트 포함
- 기능/설정/운영 변경 시 README에 트러블슈팅을 상세 기록
- `workspace-meta/WORKSPACE_META_SYNC_POLICY.md` 체크리스트 준수
