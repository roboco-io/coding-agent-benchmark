# EXP-067: pi × Upstage Solar Mini 4.5 (정식 출시판) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-12-05, 판정 검증 — 3/3). 결과: [report.md](report.md). 2026-12-04 실행은 하네스 결함·중단·네트워크 문제로 참고 자료가 됐다([runs/deviations.md](runs/deviations.md)).

## 가설

- 가설 코드·문장: [M-58](../../hypotheses/catalog.md) — pi coding agent(`pi -p` 0.87.1)로 Upstage OpenAI 호환 엔드포인트에 직결한 정식 출시판 Solar Mini 4.5(`solar-mini-4-5-261203`, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3).
- 질문 유형: **완주 가능성**. 사용자 지시(2026-12-04 "solar 4.5 mini가 정식 출시되었어. pi 에이전트로 벤치마크해줘")에 따른 실험이며, ROADMAP의 "정식 Solar Mini 4.5 측정" 항목에 해당한다. EXP-064는 preview 모델(`solar-mini-4-5-preview`)을 측정했고, 공개 run 2개는 지속 지침이 주입되지 않은 조건(EXP-064 D-14)·run 상한 40분이었다. 이 실험은 모델 스냅숏, 지속 지침 주입 여부, run 상한이 EXP-064와 다르므로 두 실험의 시간·토큰 차이를 모델 변화로 귀속하지 않는다.
- 판정: 게이트 통과와 독립 재검증 2회 일치(13/13·154/154)를 함께 충족한 run을 완주로 센다. **검증** 3/3, **부분 검증** 1–2/3, **기각** 0/3. 모델 외적 장애(제공자 장애·하네스 결함·비용 상한 도달)로 끝난 run은 **run 단위 보류**.

## 조건

| 조건 | pi 모델 ID | 제공자 | 컨텍스트 / 최대 출력 | thinking |
|---|---|---|---|---|
| mini45 | `upstage/solar-mini-4-5-261203` | Upstage 직결 (`https://api.upstage.ai/v1`, OpenAI 호환 chat/completions) | 512,000 / 128,000 | high |

- 모델 ID는 2026-12-04 `GET /v1/models`에서 확인했다. 별칭 `solar-mini-4-5`와 날짜 스냅숏 `solar-mini-4-5-261203`(created 20261203)이 있으며, 재현성을 위해 스냅숏 ID를 쓴다. 같은 날 직접 호출에서 응답 `model` 필드는 `solar-mini-4-5-261203`이었다. `solar-mini-4-5-preview` 요청도 같은 스냅숏으로 라우팅된다(모델 문서 기재, 응답 `model` 필드로 확인). contributor 변형은 없다(`solar-mini-4-5-contributor` 요청은 400).
- 사양·단가 출처는 Upstage 모델 문서(https://console.upstage.ai/docs/models/solar-mini-4-5.md, 2026-12-04 확인)다. 정가는 100만 토큰당 입력 $0.10·출력 $0.40·캐시 읽기 $0.01이고, 실행 시점에는 90% 프로모션 할인가($0.01·$0.04·$0.001)가 적용된다. 프로모션 종료일은 문서에 없다. 비용 상한과 공개 환산 비용은 EXP-064와 같이 **정가**로 계산한다.
- pi 0.87.1, 사용자 정의 `models.json`(`thinkingFormat: openai`), `PI_PERSISTENCE=on`, `PI_SANDBOX=on`, PROMPT EN 정본 v2.
- 설정 파일: [runs/pi-models.json](runs/pi-models.json), [runs/model-specs.json](runs/model-specs.json), [runs/bench.env](runs/bench.env).

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 정본과 같다(EN 정본 v2, Hurl 13파일, 30 iteration, run당 20분, 정체 감시 300초).
- 비용 상한: `RUN_BUDGET_USD=1`, `EXP_BUDGET_USD=3` (정가 기준 추정). 추정치는 [runs/preflight-report.md](runs/preflight-report.md).
- usage는 `usage_pi.py`(responseId dedup)로 집계한다. output은 추론 토큰을 포함한다(2026-12-04 직접 호출에서 `completion_tokens`가 `reasoning_tokens`를 포함함을 확인). 토큰 대리지표이며 청구 비용이 아니다. Upstage 청구액 조회 수단은 확인하지 못했으므로 대조하지 못하면 "실제 청구 미확인"으로 적는다.
- HTTP 429 처리(사전 등록): Upstage 한도 헤더는 4,000 RPM·1.5M TPM이고 EXP-064에서 Mini run에 429가 0–100건 발생했다. 429는 pi 세션의 assistant `errorMessage`로만 센다. 완주 판정은 429 유무와 무관하게 게이트·재검증으로 한다. 세션 시간은 기록값과 429 대기 제외값(429를 받은 요청 시작부터 다음 요청 시작까지의 합을 뺀 값, EXP-064와 같은 산식)을 함께 적는다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-12-04, "진행 (Recommended)")
- [x] 스모크 PASS (2026-12-04 07:36, sandbox 탐침 OWN-OK·지속 지침 탐침 일치) — [runs/phase0.md](runs/phase0.md)
