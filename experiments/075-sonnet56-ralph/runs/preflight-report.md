# 실행 전 점검 보고서 (preflight)

- 하네스: `/Users/dohyunjung/experiments/ralph-exp075` · HARNESS `claude-native` · 조건 1개 × 언어 1 × n=3 = run 3개
- 상한: run당 20분 · 비용 run당 $1 · 실험 $3 → **최악 총액 $3** (상한이 강제되는 경우)
- 적합성 기준: 입력 컨텍스트 256,000 이상 적합, 200,000 이상 주의, 미만 부적합. 근거: 과거 완주 run 최대 프롬프트 p50 96,524 · p90 152,713 · 최대 174,422 토큰 (61 run, 2026-10-10 측정)

| 조건 | 모델 | 제공자 | 컨텍스트 | 최대 출력 | 적합성 | 과금 | 입력/출력 단가(100만 토큰) | 구간 단가 | run당 추정 p50 / p90 |
|---|---|---|---|---|---|---|---|---|---|
| sonnet56r | `claude-sonnet-5-6` | Anthropic via Claude Code native (구독 OAuth, apiKeySource=none) | 1,000,000 | 128,000 | **적합** | subscription | $0/$0 | 없음 | $0.00 / $0.00 |

- run당 추정은 과거 완주 run의 총 입력(p50 2,217,287 · p90 8,278,631)과 출력(p50 31,102 · p90 63,420)에 캐시 할인 없이 단가를 곱한 값이다. 입력 단가는 최대 프롬프트 p90이 속한 구간을 적용했다. 완주하지 못하고 상한까지 도는 run은 이보다 클 수 있으며, 그 경우 비용 상한이 run을 멈춘다.
- 실험 전체 추정(p50 기준): $0.00 · p90 기준: $0.00
- 출처: `claude-sonnet-5-6` 컨텍스트 GET https://api.anthropic.com/v1/models/claude-sonnet-5-6 (2026-12-22): max_input_tokens 1000000, max_tokens 128000, created_at 2026-12-21, thinking adaptive만 지원, effort low·medium·high·xhigh·max, 단가 Claude 구독 OAuth 실행 — run별 실제 지출 없음. API 환산 단가(보고용, 하네스 상한 미적용): 입력 $2·출력 $10·캐시 읽기 $0.10·캐시 쓰기 5m $2.50·1h $4, 장문맥 구간 단가 없음 (https://platform.claude.com/docs/en/about-claude/pricing, 2026-12-22) (2026-12-22 확인)

다음 단계: 이 보고서를 사용자에게 보여 주고 AskUserQuestion으로 진행 여부를 묻는다. 사용자가 진행을 고른 경우에만 `bash approve.sh "<답변 원문>"`을 실행한다.
