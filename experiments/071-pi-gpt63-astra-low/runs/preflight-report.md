# 실행 전 점검 보고서 (preflight)

- 하네스: `/Users/dohyunjung/experiments/ralph-exp071` · HARNESS `pi` · 조건 1개 × 언어 1 × n=3 = run 3개
- 상한: run당 20분 · 비용 run당 $1 · 실험 $3 → **최악 총액 $3** (상한이 강제되는 경우)
- 적합성 기준: 입력 컨텍스트 256,000 이상 적합, 200,000 이상 주의, 미만 부적합. 근거: 과거 완주 run 최대 프롬프트 p50 96,524 · p90 152,713 · 최대 174,422 토큰 (61 run, 2026-10-10 측정)

| 조건 | 모델 | 제공자 | 컨텍스트 | 최대 출력 | 적합성 | 과금 | 입력/출력 단가(100만 토큰) | 구간 단가 | run당 추정 p50 / p90 |
|---|---|---|---|---|---|---|---|---|---|
| astra63low | `openai-codex/gpt-6.3-astra` | OpenAI openai-codex provider via pi 0.87.1 (ChatGPT 구독 OAuth, 사용자 정의 models.json 항목) | 272,000 | 128,000 | **적합** | subscription | $0/$0 | 없음 | $0.00 / $0.00 |

- run당 추정은 과거 완주 run의 총 입력(p50 2,217,287 · p90 8,278,631)과 출력(p50 31,102 · p90 63,420)에 캐시 할인 없이 단가를 곱한 값이다. 입력 단가는 최대 프롬프트 p90이 속한 구간을 적용했다. 완주하지 못하고 상한까지 도는 run은 이보다 클 수 있으며, 그 경우 비용 상한이 run을 멈춘다.
- 실험 전체 추정(p50 기준): $0.00 · p90 기준: $0.00
- 출처: `openai-codex/gpt-6.3-astra` 컨텍스트 Codex 클라이언트 ~/.codex/models_cache.json(2026-12-14 갱신): context_window 272000·max 872000·effective 95%. API 문서 https://developers.openai.com/api/docs/models/gpt-6.3-astra: 컨텍스트 1,050,000·입력 최대 922,000·출력 최대 128,000 (2026-12-14 확인), 단가 ChatGPT 구독 OAuth 실행 — run별 실제 지출 없음. API 환산 단가(보고용, 하네스 상한 미적용): Standard 입력 $8·캐시 입력 $0.40·출력 $40, 272K 초과 요청은 $16·$0.80·$60 (https://developers.openai.com/api/docs/pricing, 2026-12-14) (2026-12-14 확인)

다음 단계: 이 보고서를 사용자에게 보여 주고 AskUserQuestion으로 진행 여부를 묻는다. 사용자가 진행을 고른 경우에만 `bash approve.sh "<답변 원문>"`을 실행한다.
