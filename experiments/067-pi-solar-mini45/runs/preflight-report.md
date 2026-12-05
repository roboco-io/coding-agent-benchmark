# 실행 전 점검 보고서 (preflight)

- 하네스: `/Users/dohyunjung/experiments/ralph-exp067` · HARNESS `pi` · 조건 1개 × 언어 1 × n=3 = run 3개
- 상한: run당 20분 · 비용 run당 $1 · 실험 $6 → **최악 총액 $3** (상한이 강제되는 경우)
- 적합성 기준: 입력 컨텍스트 256,000 이상 적합, 200,000 이상 주의, 미만 부적합. 근거: 과거 완주 run 최대 프롬프트 p50 96,524 · p90 152,713 · 최대 174,422 토큰 (61 run, 2026-10-10 측정)

| 조건 | 모델 | 제공자 | 컨텍스트 | 최대 출력 | 적합성 | 과금 | 입력/출력 단가(100만 토큰) | 구간 단가 | run당 추정 p50 / p90 |
|---|---|---|---|---|---|---|---|---|---|
| mini45u | `upstage/solar-mini-4-5-261203` | Upstage OpenAI 호환 chat/completions (https://api.upstage.ai/v1, Bearer UPSTAGE_API_KEY), pi 사용자 정의 models.json. GET /v1/models에 solar-mini-4-5(별칭)·solar-mini-4-5-261203(created 20261203) 존재, 응답 model 필드 solar-mini-4-5-261203 (2026-12-04 확인). solar-mini-4-5-preview 요청도 같은 스냅숏으로 라우팅됨(응답 model 필드로 확인). contributor 변형(solar-mini-4-5-contributor)은 400 invalid model로 없음 | 512,000 | 128,000 | **적합** | api | $0.1/$0.4 | 없음 | $0.23 / $0.85 |

- run당 추정은 과거 완주 run의 총 입력(p50 2,217,287 · p90 8,278,631)과 출력(p50 31,102 · p90 63,420)에 캐시 할인 없이 단가를 곱한 값이다. 입력 단가는 최대 프롬프트 p90이 속한 구간을 적용했다. 완주하지 못하고 상한까지 도는 run은 이보다 클 수 있으며, 그 경우 비용 상한이 run을 멈춘다.
- 실험 전체 추정(p50 기준): $0.70 · p90 기준: $2.56
- 출처: `upstage/solar-mini-4-5-261203` 컨텍스트 https://console.upstage.ai/docs/models/solar-mini-4-5.md (2026-12-04 확인, 512K / 128K, 34B·활성 3B, 2026-12-03 출시), 단가 https://console.upstage.ai/docs/models/solar-mini-4-5.md (2026-12-04 확인). 비용 상한·공개 환산은 정가 $0.10/$0.40/$0.01을 적용한다(EXP-064와 같은 방식). 실행 시점 실제 적용 단가는 90% 프로모션 할인가 $0.01/$0.04/$0.001이며 종료일은 문서에 없음. completion_tokens가 reasoning_tokens를 포함함을 직접 호출로 확인(2026-12-04: completion 28, reasoning 23, total = prompt + completion). 한도 헤더 4,000 RPM·1.5M TPM (2026-12-04 확인)

다음 단계: 이 보고서를 사용자에게 보여 주고 AskUserQuestion으로 진행 여부를 묻는다. 사용자가 진행을 고른 경우에만 `bash approve.sh "<답변 원문>"`을 실행한다.
