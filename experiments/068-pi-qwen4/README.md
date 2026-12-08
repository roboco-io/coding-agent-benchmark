# EXP-068: pi × Qwen 4 (qwen4-max · qwen4-35b-a3b) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-12-08, 판정 M-59 검증 3/3 · M-60 검증 3/3). 결과: [report.md](report.md).

## 가설

- 가설 코드·문장: [M-59](../../hypotheses/catalog.md) — pi coding agent(`pi -p` 0.87.1)로 DashScope intl OpenAI 호환 엔드포인트에 직결한 `qwen4-35b-a3b`(thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3).
- 가설 코드·문장: [M-60](../../hypotheses/catalog.md) — 같은 조건에서 `qwen4-max`도 완주할 수 있다 (EN n=3).
- 질문 유형: **완주 가능성**. 사용자 지시(2026-12-08 "새로나온 qwen 4 로 벤치마크 진행해")에 따른 실험이다. 대상 모델(두 모델 모두)과 하네스(pi 직결)는 같은 날 사용자가 선택했다. DashScope Anthropic 호환 엔드포인트(`claude-direct`)는 EXP-042에서 `tool_result` 요청의 usage 누락이 있었으므로 쓰지 않는다.
- 판정(모델별): 게이트 통과와 독립 재검증 2회 일치(13/13·154/154)를 함께 충족한 run을 완주로 센다. **검증** 3/3, **부분 검증** 1–2/3, **기각** 0/3. 모델 외적 장애(제공자 장애·하네스 결함·비용 상한 도달)로 끝난 run은 **run 단위 보류**.
- 두 모델의 시간·토큰 비교는 n=3 기술 통계로만 적고 우열을 단정하지 않는다. EXP-045(qwen3.8-27b)와는 모델·pi 지속 지침·격리·PROMPT 버전(v1→v2)이 모두 달라 차이를 모델 세대로 귀속하지 않는다.

## 조건

| 조건 | pi 모델 ID | 제공자 | 입력 한도 / 최대 출력 | thinking |
|---|---|---|---|---|
| q4a3b | `dashscope/qwen4-35b-a3b` | DashScope intl 직결 (`https://dashscope-intl.aliyuncs.com/compatible-mode/v1`) | 983,616 / 262,144 (thinking) | high (`reasoning_effort: high`) |
| q4max | `dashscope/qwen4-max` | 같음 | 983,616 / 262,144 (thinking) | high |

- 모델 ID는 2026-12-08 `GET /compatible-mode/v1/models`에서 확인했고, 두 ID 모두 직접 호출에 응답했다(가짜 ID `qwen4-nonexistent-x`는 `model_not_found`). 입력 한도는 같은 날 110만 토큰 요청의 오류 메시지(`Range of input length should be [1, 983616]`)로 직접 측정했다.
- 출시: `qwen4-max` 2026-11-16(비공개 가중치), `qwen4-35b-a3b` 2026-12-04(Apache 2.0 오픈 웨이트, 활성 약 3B MoE). 출처는 Alibaba Cloud 모델 문서·보도(조사 결과, 2026-12-08).
- 단가(싱가포르, 100만 토큰당): `qwen4-max` 입력 $1.5·출력 $4.5, `qwen4-35b-a3b` 입력 $0.06·출력 $0.36, 둘 다 0–1M 단일 구간. 캐시 단가는 문서끼리 충돌하거나 기재가 없어 미확인이다. 비용 상한은 캐시 할인 없이(캐시 읽기 = 입력가) 보수 추정한다.
- `reasoning_effort` 허용값은 low·high·xhigh(기본 high)다. pi `thinkingLevelMap`에서 high→`high`로 명시한다. 2026-12-08 직접 호출에서 `completion_tokens`가 `reasoning_tokens`를 포함함을 확인했다.
- pi 0.87.1, 사용자 정의 `models.json`(`thinkingFormat: qwen`), `PI_PERSISTENCE=on`, `PI_SANDBOX=on`(`/tmp` 격리 포함), PROMPT EN 정본 v2.
- 설정 파일: [runs/pi-models.json](runs/pi-models.json), [runs/model-specs.json](runs/model-specs.json), [runs/bench.env](runs/bench.env).

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 정본과 같다(EN 정본 v2, Hurl 13파일, 30 iteration, run당 20분, 정체 감시 300초). 실행 순서는 q4a3b 3 run → q4max 3 run(순차).
- 비용 상한: `RUN_BUDGET_USD=6`, `EXP_BUDGET_USD=25` (사용자 승인 2026-12-08). preflight 추정은 q4a3b run당 p50 $0.14·p90 $0.52, q4max run당 p50 $3.47·p90 $12.70이다. q4max의 p90 run은 상한에 걸릴 수 있으며, 그렇게 멈춘 run은 run 단위 보류로 처리한다는 점을 사용자에게 알리고 승인받았다. 보고서: [runs/preflight-report.md](runs/preflight-report.md).
- usage는 `usage_pi.py`(responseId dedup)로 집계한다. 토큰 대리지표이며 청구 비용이 아니다. 청구액은 DashScope 콘솔·청구 내역으로 대조를 시도하고, 대조하지 못하면 "실제 청구 미확인"으로 적는다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-12-08, "run $6 · 실험 $25로 진행 (권장)")
- [x] 스모크 PASS (2026-12-08 22:11, sandbox 탐침 OWN-OK·지속 지침 탐침 일치) — [runs/phase0.md](runs/phase0.md)
