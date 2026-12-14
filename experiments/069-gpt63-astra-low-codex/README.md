# EXP-069: Codex × gpt-6.3-astra (effort low) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-12-14, 판정 검증 — 3/3). 결과: [report.md](report.md). [실험 품질 규칙](../../docs/experiment-quality-rules.md)을 적용한다.

## 가설

- 가설 코드·문장: [M-61](../../hypotheses/catalog.md) — Codex CLI(`codex exec`, 0.177.4) 하네스에서 `gpt-6.3-astra`(effort low, PROMPT v2)는 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3).
- 질문 유형: **완주 가능성**. 사용자 지시(2026-12-14 "gpt 6.3 astra 를 effort low로 벤지마크 진행해줘")에 따른 실험이다. effort low는 사용자가 지정했다. 하네스는 OpenAI 모델의 정본 경로인 Codex를 쓴다(EXP-021 gpt-6-astra와 같은 경로).
- 주 지표: 완주 수. 보조 지표: 완주 iteration, 세션 시간, 토큰 대리지표(`usage_codex.py`, input은 캐시 포함·reasoning은 output 포함), API 단가 환산 비용(청구 비용 아님).
- 판정: 게이트 `pass`와 독립 재검증 2회 `13,154`가 모두 성립한 run을 완주로 센다. 3/3 **검증**, 1–2/3 **부분 검증**, 0/3 **기각**, 제공자·하네스 장애나 구독 사용량 한도로 끝난 run은 **run 단위 보류**.

## 조건

| 조건 | 모델·추론 설정 | 실행 도구 | 연결 | 원자료 |
|---|---|---|---|---|
| astra63low | `gpt-6.3-astra`, `model_reasoning_effort=low` | Codex CLI 0.177.4 | ChatGPT 구독 OAuth, 격리 `CODEX_HOME`(auth.json 최신본 + 빈 config.toml) | `runs/` |

- 모델 ID 확인: `gpt-6.3-astra`는 `~/.codex/models_cache.json`(2026-12-14 갱신)에 `display_name` "GPT-6.3-Astra"로 등록되어 있다. 지원 effort는 low·medium·high·xhigh·max·ultra·persistent이고 기본은 medium이다. 클라이언트 컨텍스트 창은 272,000(최대 872,000, 유효 95%)이다. API 문서 기준은 컨텍스트 1,050,000·입력 최대 922,000·출력 최대 128,000이다(2026-12-14 확인). 출시일은 2차 보도 기준 2026-12-11이다.
- 사양·단가 출처는 [runs/model-specs.json](runs/model-specs.json)에 있다.

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 정본과 같다(EN 정본 v2, Hurl 13파일·154 요청, 30 iteration, run당 20분, 정체 감시 300초). 순차 3 run, 다른 실험과 동시 실행하지 않는다.
- 비용: ChatGPT 구독 OAuth라 run별 실제 지출은 없다. 하네스 단가는 0으로 두고 `RUN_BUDGET_USD=1`·`EXP_BUDGET_USD=3`을 형식상 둔다(EXP-054와 같은 방식). API 환산(Standard 입력 $8·캐시 입력 $0.40·출력 $40/1M, 272K 초과 요청은 $16·$0.80·$60)은 보고 단계에서만 계산한다. 플랜별 구독 사용량 한도는 확인하지 못했다.
- 비교: 동시기 재측정 기준선은 없다. EXP-021(gpt-6-astra, effort medium, PROMPT v1, Codex 0.153.4)과는 모델·effort·PROMPT·CLI 버전이 모두 다르므로 차이를 조합 전체의 차이로만 서술한다.
- usage는 토큰 대리지표이며 청구 비용이 아니다. 응답 모델 필드와 effort가 조건과 일치하는지 세션 기록을 전수 확인한다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-12-14, "진행 (권장)") — [runs/preflight-report.md](runs/preflight-report.md)
- [x] 스모크 PASS (2026-12-14 22:33, 모델·effort low 확인) — [runs/phase0.md](runs/phase0.md)
