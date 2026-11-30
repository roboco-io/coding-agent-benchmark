# EXP-066: pi × Inkling 2 Mini (OpenRouter, PrimeIntellect fast) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-11-30, 판정 검증 — 3/3). 결과: [report.md](report.md).

## 가설

- 가설 코드·문장: [M-57](../../hypotheses/catalog.md) — pi coding agent(`pi -p` 0.87.1)로 OpenRouter를 거쳐 `thinkingmachines/inkling-2-mini`를 PrimeIntellect **fast** 엔드포인트에 고정해 돌리면(thinking high, pi 정본 지속 지침, 파일 시스템 격리) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제).
- 질문 유형: **완주 가능성**. 사용자 지시(2026-11-30 "fast로도 벤치마크 진행해줘")로, 같은 날 실행한 EXP-065(같은 모델·같은 제공자의 표준 fp4 엔드포인트)와 엔드포인트만 바꾼 조건이다. 두 실험의 세션 시간·비용은 나란히 기록하되, 조건별 n=3이라 엔드포인트 간 속도 우열은 판정하지 않는다.
- 판정: 게이트 통과와 독립 재검증 2회 일치(13/13·154/154)를 함께 충족한 run을 완주로 센다. **검증** 3/3, **부분 검증** 1–2/3, **기각** 0/3. 모델 외적 장애(제공자 장애·하네스 결함·비용 상한 도달)로 끝난 run은 **run 단위 보류**.

## 조건

| 조건 | pi 모델 ID | 고정 제공자 | 컨텍스트 / 최대 출력 | thinking |
|---|---|---|---|---|
| ink2fast | `openrouter/thinkingmachines/inkling-2-mini` | PrimeIntellect (`primeintellect/fast`, 양자화 fp4) | 1,048,576 / 65,536 | high |

- EXP-065와의 차이는 OpenRouter 라우팅 대상 엔드포인트(`only=[primeintellect/fast]`, `allow_fallbacks=false`)와 단가뿐이다. pi·PROMPT·지침·격리·상한은 같다. fast 엔드포인트의 처리 방식(하드웨어·배치 설정 등)은 OpenRouter에 공개되어 있지 않고, 양자화는 fp4로 표준 엔드포인트와 같게 표시된다.
- 2026-11-30 OpenRouter `GET /api/v1/models/<id>/endpoints` 확인: 100만 토큰당 입력 $0.15·출력 $0.60·캐시 읽기 $0.03(표준 fp4의 2.5배). 같은 날 시험 호출 1건의 cost가 이 단가와 일치했다.
- 설정 파일: [runs/pi-models.json](runs/pi-models.json), [runs/model-specs.json](runs/model-specs.json), [runs/bench.env](runs/bench.env).

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 EXP-065와 같다(EN 정본 v2, Hurl 13파일, 30 iteration, run당 20분, 정체 감시 300초).
- 비용 상한: `RUN_BUDGET_USD=1.5`, `EXP_BUDGET_USD=4`. preflight 추정 run당 p50 $0.35·p90 $1.28. OpenRouter 잔여 크레딧 $15.04(2026-11-30 확인).
- usage는 `usage_pi.py`(responseId dedup)로 집계하고 OpenRouter generation 기록과 대조한다. 토큰 대리지표이며 청구 비용이 아니다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-11-30, "진행 (Recommended)")
- [x] 스모크 PASS — [runs/phase0.md](runs/phase0.md)
