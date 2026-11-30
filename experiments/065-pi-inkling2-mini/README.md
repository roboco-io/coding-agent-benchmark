# EXP-065: pi × Inkling 2 Mini (OpenRouter) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-11-30, 판정 검증 — 3/3). 결과: [report.md](report.md).

## 가설

- 가설 코드·문장: [M-56](../../hypotheses/catalog.md) — pi coding agent(`pi -p` 0.87.1)로 OpenRouter를 거쳐 `thinkingmachines/inkling-2-mini`(PrimeIntellect fp4 고정, thinking high, pi 정본 지속 지침, 파일 시스템 격리)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제).
- 질문 유형: **완주 가능성**. Inkling 2 Mini는 OpenRouter 설명상 전체 26.4B·활성 3.4B인 오픈 웨이트 MoE로, 이 리포에서 측정한 모델 중 활성 파라미터가 가장 작은 축에 속한다. 다른 실험과의 속도·토큰 우열은 판정하지 않는다(모델·제공자·PROMPT·하네스 설정 교락).
- 판정: 게이트 통과와 독립 재검증 2회 일치(13/13·154/154)를 함께 충족한 run을 완주로 센다. **검증** 3/3, **부분 검증** 1–2/3, **기각** 0/3. 모델 외적 장애(제공자 장애·하네스 결함·비용 상한 도달)로 끝난 run은 **run 단위 보류**.

## 조건

| 조건 | pi 모델 ID | 고정 제공자 | 컨텍스트 / 최대 출력 | thinking |
|---|---|---|---|---|
| ink2mini | `openrouter/thinkingmachines/inkling-2-mini` | PrimeIntellect (`primeintellect/fp4`, 양자화 fp4) | 1,048,576 / 65,536 | high |

- 모델 ID·제공자·단가는 2026-11-30 OpenRouter `GET /api/v1/models/<id>/endpoints`로 확인했다(모델 등록 2026-11-21). 제공자 6개 중 DeepInfra는 tools 미지원이라 제외했고, OpenRouter 기본 표시가와 같은 PrimeIntellect fp4를 사용자 선택으로 고정했다(`openRouterRouting only=[primeintellect/fp4]`, `allow_fallbacks=false`). 같은 날 시험 호출 1건에서 응답 provider가 PrimeIntellect였고 청구 cost가 아래 단가와 일치했다.
- pi 0.87.1에는 이 모델 정의가 없어, 내장 OpenRouter `thinkingmachines/inkling-small` 정의(thinkingFormat `openrouter`)를 바탕으로 [runs/pi-models.json](runs/pi-models.json)을 만들었다. 입력은 text만 둔다.
- PROMPT는 정본 v2(EN)다. pi 정본 지속 지침(`PI_PERSISTENCE=on`)과 파일 시스템 격리(`PI_SANDBOX=on`, EXP-064 도입)를 켠다. 격리를 켜지 않은 과거 pi 실험과 비교할 때 격리 유무를 교란 변수로 적는다.
- 키는 `~/.zsh_secrets`의 `OPENROUTER_API_KEY`만 노출한다(`PI_KEEP_ENV`).
- 사양·단가는 [runs/model-specs.json](runs/model-specs.json): 100만 토큰당 입력 $0.06·출력 $0.24·캐시 읽기 $0.012, 구간 단가 없음.

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 EXP-053과 같다(EN 정본 v2, Hurl 13파일, 30 iteration).
- 상한은 run당 20분(`MAX_SEC=1200`), 정체 감시 300초다.
- 비용 상한: `RUN_BUDGET_USD=1`, `EXP_BUDGET_USD=3`. preflight 추정 run당 p50 $0.14·p90 $0.51, 실험 p50 $0.42·p90 $1.54. OpenRouter 잔여 크레딧 약 $5.22(2026-11-30 확인).
- usage는 `usage_pi.py`(responseId dedup)로 집계하고, OpenRouter generation 기록과 대조한다(EXP-049·053 방식). 토큰 대리지표이며 청구 비용이 아니다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-11-30, "진행 (Recommended)")
- [x] 스모크 PASS (2026-11-30 14:05, sandbox 탐침 OWN-OK·지속 지침 탐침 일치)
