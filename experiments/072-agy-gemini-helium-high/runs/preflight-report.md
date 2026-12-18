# 실행 전 점검 보고서 (preflight)

- 하네스: `/Users/dohyunjung/experiments/ralph-exp072` · HARNESS `agy` · 조건 1개 × 언어 1 × n=3 = run 3개
- 상한: run당 20분 · 비용 run당 $1 · 실험 $3 → **최악 총액 $3** (상한이 강제되는 경우)
- 적합성 기준: 입력 컨텍스트 256,000 이상 적합, 200,000 이상 주의, 미만 부적합. 근거: 과거 완주 run 최대 프롬프트 p50 96,524 · p90 152,713 · 최대 174,422 토큰 (61 run, 2026-10-10 측정)

| 조건 | 모델 | 제공자 | 컨텍스트 | 최대 출력 | 적합성 | 과금 | 입력/출력 단가(100만 토큰) | 구간 단가 | run당 추정 p50 / p90 |
|---|---|---|---|---|---|---|---|---|---|
| heliumhigh | `gemini-helium` | Google Gemini API (generativelanguage.googleapis.com), via Antigravity CLI agy 1.5.30 (Google 계정 구독 OAuth(authMethod=consumer, 키체인), 격리 HOME) | 1,048,576 | 65,536 | **적합** | subscription | $0/$0 | 없음 | $0.00 / $0.00 |

- run당 추정은 과거 완주 run의 총 입력(p50 2,217,287 · p90 8,278,631)과 출력(p50 31,102 · p90 63,420)에 캐시 할인 없이 단가를 곱한 값이다. 입력 단가는 최대 프롬프트 p90이 속한 구간을 적용했다. 완주하지 못하고 상한까지 도는 run은 이보다 클 수 있으며, 그 경우 비용 상한이 run을 멈춘다.
- 실험 전체 추정(p50 기준): $0.00 · p90 기준: $0.00
- 출처: `gemini-helium` 컨텍스트 Gemini API GET /v1beta/models/gemini-helium (inputTokenLimit 1048576, outputTokenLimit 65536, thinking true), 2026-12-19. agy models 목록에 gemini-helium-{low,medium,high,xhigh} 확인 2026-12-19. GA 2026-12-18 (https://aistudio.google.com/docs/changelog), 단가 Google 계정 구독(Antigravity) 실행 — run별 API 청구 없음. API 환산 단가(보고용, 하네스 상한 미적용): 입력 $1.50·캐시 $0.075·출력 $7.50 (https://aistudio.google.com/docs/pricing standard, output은 thinking 포함, 암시적 캐시만, 200K 구간 단가 표기 없음) (2026-12-19 확인)

다음 단계: 이 보고서를 사용자에게 보여 주고 AskUserQuestion으로 진행 여부를 묻는다. 사용자가 진행을 고른 경우에만 `bash approve.sh "<답변 원문>"`을 실행한다.
