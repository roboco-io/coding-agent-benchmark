# EXP-070: Codex × gpt-6.3-astra (effort medium) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-12-15, 판정 검증 — 3/3). 결과: [report.md](report.md). [실험 품질 규칙](../../docs/experiment-quality-rules.md)을 적용한다.

## 가설

- 가설 코드·문장: [M-62](../../hypotheses/catalog.md) — Codex CLI(`codex exec`, 0.177.4) 하네스에서 `gpt-6.3-astra`(effort medium, PROMPT v2)는 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3).
- 질문 유형: **완주 가능성**, 보조로 **effort 비교**. 사용자가 EXP-069(effort low) 다음 작업으로 effort medium 비교 실험을 골랐다(2026-12-15). 하네스·CLI 버전·PROMPT·과제는 EXP-069와 같고 `model_reasoning_effort`만 다르다. medium은 이 모델의 Codex 기본 effort다.
- 주 지표: 완주 수. 보조 지표: 완주 iteration, 세션 시간, 토큰 대리지표(`usage_codex.py`, input은 캐시 포함·reasoning은 output 포함), API 단가 환산 비용(청구 비용 아님).
- 판정: 게이트 `pass`와 독립 재검증 2회 `13,154`가 모두 성립한 run을 완주로 센다. 3/3 **검증**, 1–2/3 **부분 검증**, 0/3 **기각**, 제공자·하네스 장애나 구독 사용량 한도로 끝난 run은 **run 단위 보류**.
- effort 비교의 한계: 조건당 n=3이고 실행 날짜가 하루 다르다(EXP-069는 2026-12-14). 따라서 low와 medium의 차이는 관측된 범위로만 서술하고, 범위가 겹치면 차이를 주장하지 않는다.

## 조건

| 조건 | 모델·추론 설정 | 실행 도구 | 연결 | 원자료 |
|---|---|---|---|---|
| astra63med | `gpt-6.3-astra`, `model_reasoning_effort=medium` | Codex CLI 0.177.4 | ChatGPT 구독 OAuth, 격리 `CODEX_HOME`(auth.json 최신본 + 빈 config.toml) | `runs/` |

- 모델 ID 확인: `~/.codex/models_cache.json`(2026-12-15 07:05 갱신)에 `gpt-6.3-astra`가 있고, 지원 effort에 medium이 있으며 기본값이 medium이다. 컨텍스트 창은 272,000이다.
- 승인 정책: EXP-069와 조건을 맞추려고 하네스 명령을 바꾸지 않는다. 따라서 `codex exec`의 승인 정책은 EXP-069와 같은 0.177.4 기본값(`on-request`)이다. 이 값을 `never`로 고정할지는 ROADMAP의 미결 항목이며 이 실험에서는 정하지 않는다.
- 사양·단가 출처는 [runs/model-specs.json](runs/model-specs.json)에 있다(EXP-069에서 2026-12-14에 확인한 값을 그대로 쓴다).

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 정본과 같다(EN 정본 v2, Hurl 13파일·154 요청, 30 iteration, run당 20분, 정체 감시 300초). 순차 3 run, 다른 실험과 동시 실행하지 않는다.
- 비용: ChatGPT 구독 OAuth라 run별 실제 지출은 없다. 하네스 단가는 0으로 두고 `RUN_BUDGET_USD=1`·`EXP_BUDGET_USD=3`을 형식상 둔다(EXP-054·069와 같은 방식). API 환산(Standard 입력 $8·캐시 입력 $0.40·출력 $40/1M, 272K 초과 요청은 $16·$0.80·$60)은 보고 단계에서만 계산한다. 플랜별 구독 사용량 한도는 확인하지 못했다.
- 비교 기준선: EXP-069(effort low, 2026-12-14, 세션 2:39–2:55, output 5.2–5.5K, reasoning 24–61 토큰).
- usage는 토큰 대리지표이며 청구 비용이 아니다. 응답 모델 필드와 effort가 조건과 일치하는지 세션 기록을 전수 확인한다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-12-15, "진행 (권장)") — [runs/preflight-report.md](runs/preflight-report.md)
- [x] 스모크 PASS (2026-12-15 07:08, 모델·effort medium 확인) — [runs/phase0.md](runs/phase0.md)
