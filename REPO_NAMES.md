# SettleSpan 저장소 구성

| 경로 | 서비스 이름 | 담당 범위 |
| --- | --- | --- |
| `project1` | `settlespan_payment` | 결제 승인·취소, 기대 원장, 이벤트 발행 |
| `project2` | `settlespan_settlement` | Kafka 소비, 승인·취소 원장 기록 |
| `project3` | `settlespan_observability` | 요청 추적, 지연·오류 경보 실험 |
| `workspace-meta` | `workspace-meta` | 초기화와 동기화 안내 |

복제 주소와 경로는 상위 저장소의 `.gitmodules`에서 관리합니다. 하위 저장소 이름이 바뀌어도 `project1`부터 `project3`까지의 경로는 유지합니다.
