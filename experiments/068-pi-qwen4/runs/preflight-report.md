# 실행 전 점검 보고서 (preflight)

- 하네스: `/Users/dohyunjung/experiments/ralph-exp068` · HARNESS `pi` · 조건 2개 × 언어 1 × n=3 = run 6개
- 상한: run당 20분 · 비용 run당 $6 · 실험 $25 → **최악 총액 $25** (상한이 강제되는 경우)
- 적합성 기준: 입력 컨텍스트 256,000 이상 적합, 200,000 이상 주의, 미만 부적합. 근거: 과거 완주 run 최대 프롬프트 p50 96,524 · p90 152,713 · 최대 174,422 토큰 (61 run, 2026-10-10 측정)

| 조건 | 모델 | 제공자 | 컨텍스트 | 최대 출력 | 적합성 | 과금 | 입력/출력 단가(100만 토큰) | 구간 단가 | run당 추정 p50 / p90 |
|---|---|---|---|---|---|---|---|---|---|
| q4a3b | `dashscope/qwen4-35b-a3b` | DashScope intl (dashscope-intl.aliyuncs.com/compatible-mode/v1, OpenAI 호환) | 983,616 | 262,144 | **적합** | api | $0.06/$0.36 | 없음 | $0.14 / $0.52 |
| q4max | `dashscope/qwen4-max` | DashScope intl (dashscope-intl.aliyuncs.com/compatible-mode/v1, OpenAI 호환) | 983,616 | 262,144 | **적합** | api | $1.5/$4.5 | 없음 | $3.47 / $12.70 |

- run당 추정은 과거 완주 run의 총 입력(p50 2,217,287 · p90 8,278,631)과 출력(p50 31,102 · p90 63,420)에 캐시 할인 없이 단가를 곱한 값이다. 입력 단가는 최대 프롬프트 p90이 속한 구간을 적용했다. 완주하지 못하고 상한까지 도는 run은 이보다 클 수 있으며, 그 경우 비용 상한이 run을 멈춘다.
- 실험 전체 추정(p50 기준): $10.83 · p90 기준: $39.67
- 출처: `dashscope/qwen4-35b-a3b` 컨텍스트 직접 측정 2026-12-08 (입력 110만 토큰 요청의 오류 메시지 'Range of input length should be [1, 983616]'), 최대 출력은 https://www.alibabacloud.com/help/en/model-studio/qwen4-35b-a3b (thinking 256K), 단가 https://www.alibabacloud.com/help/en/model-studio/qwen4-35b-a3b (싱가포르, 0-1M 단일 구간). 캐시 적중가 $0.003은 context-cache 문서와 충돌해 미확인 — 비용 상한은 캐시 할인 없음(입력가)으로 보수 추정 (2026-12-08 확인); `dashscope/qwen4-max` 컨텍스트 직접 측정 2026-12-08 (입력 110만 토큰 요청의 오류 메시지 'Range of input length should be [1, 983616]'), 최대 출력은 https://www.alibabacloud.com/help/en/model-studio/qwen4-max (thinking 262,144), 단가 https://www.alibabacloud.com/help/en/model-studio/model-pricing (싱가포르 International, thinking·non-thinking 동일, 0-1M 단일 구간). 캐시 단가는 문서 미기재 — 비용 상한은 캐시 할인 없음(입력가)으로 보수 추정 (2026-12-08 확인)

다음 단계: 이 보고서를 사용자에게 보여 주고 AskUserQuestion으로 진행 여부를 묻는다. 사용자가 진행을 고른 경우에만 `bash approve.sh "<답변 원문>"`을 실행한다.
