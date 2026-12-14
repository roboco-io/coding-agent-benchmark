# EXP-069 결과 보고: Codex × gpt-6.3-astra (effort low) 완주 검증 (EN n=3)

- 실험일: 2026-12-14 (22:33–22:42 KST, 순차 3 run)
- 가설: [M-61](../../hypotheses/catalog.md) — Codex CLI 0.177.4 × `gpt-6.3-astra`(effort low, ChatGPT 구독 OAuth)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3).
- 클라이언트: Codex CLI 0.177.4
- **판정: 검증** — 3/3 run이 iteration 1에서 완주했다(세션 2:55·2:39·2:39). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고, 사용량 한도·스트림 오류는 0건이었다. API 단가 환산 비용은 run당 $0.51–0.58이다(구독 OAuth 실행이라 실제 지출 없음).

> `ralph-model-benchmark` 스킬 `codex` 하네스를 적용했다. 설계는 [README.md](README.md)에 실행 전 고정했다. effort low는 사용자가 지정했다(모델 기본값은 medium).

## 사전 기준 대조

| 주 지표·사전 기준 | 관측값·불확실성 | 충족 여부 | 판정 범위 |
|---|---|---|---|
| 게이트 통과 + 재검증 2회 13/13·154/154 | 3/3, 모두 iteration 1 | 충족 | 검증 (3/3) |
| 무개입 | 사람 개입 0, 정체·상한 종료 0 | 충족 | — |
| 모델·effort 유지 | 세션 `turn_context` 3건 모두 `gpt-6.3-astra`·`low`, 세션 `cli_version` 모두 `0.177.4` | 충족 | — |
| 비용 | 구독 OAuth, run별 실제 지출 없음. 하네스 비용 가드는 단가 0으로 작동 | — | — |

## run별 결과

| run | 예산 내 합격 | 채점(게이트 / 재검증×2) | 세션 시간 | 커밋 | output | reasoning | 비캐시 입력 / 캐시 입력 | 모델 요청 | 최대 프롬프트 | API 환산 비용 |
|---|---|---|---|---|---|---|---|---|---|---|
| astra63low-en-1 | iter 1 | 13/154 · 13/154 ×2 | 2분 55초 | 7 | 5.5K | 61 | 24.0K / 377.6K | 21 | 26.7K | $0.56 |
| astra63low-en-2 | iter 1 | 13/154 · 13/154 ×2 | 2분 39초 | 8 | 5.4K | 24 | 27.7K / 354.8K | 20 | 25.4K | $0.58 |
| astra63low-en-3 | iter 1 | 13/154 · 13/154 ×2 | 2분 39초 | 6 | 5.2K | 47 | 20.6K / 327.9K | 18 | 27.0K | $0.51 |

- 세션 시간은 rollout 기록의 첫·마지막 타임스탬프 차이다. 게이트 채점 시간은 포함하지 않는다. orchestrator 로그의 run 시작–종료 구간(채점 포함)은 3:13·2:57·2:57이다.
- 토큰은 `usage_codex.py`가 rollout의 세션 누계에서 읽은 값이다. output은 reasoning을 포함한다. Codex 로그의 `tokens used`(29,454·33,052·25,874)는 비캐시 입력과 output의 합과 일치한다. 모델 요청 수는 rollout의 `token_count` 이벤트 수다.
- API 환산 비용은 Standard 단가(100만 토큰당 입력 $8·캐시 입력 $0.40·출력 $40, 272K 이하 구간, 2026-12-14 가격 페이지)를 곱한 추정값이다. 가격 페이지의 캐시 쓰기 단가는 rollout에 캐시 쓰기 필드가 없어 넣지 않았다. ChatGPT 구독 OAuth로 실행했으므로 run별 실제 지출은 없고, 구독 사용량 한도만 차감됐다.

## 관찰

세 run 모두 한 번의 `codex exec` 안에서 스펙 입수, 구현, 자체 확인, 커밋, 완료 선언을 마쳤다. 구현 스택은 세 run 모두 Fastify와 Prisma였고, 산출 소스는 약 17KB였다. output은 5.2K–5.5K 토큰이고 그중 reasoning은 24–61 토큰이었다. 즉 effort low에서 이 모델은 거의 추론 토큰 없이 코드를 썼다. 요청별 최대 프롬프트는 25.4K–27.0K로 클라이언트 컨텍스트 272,000의 10% 수준이었다.

## 같은 하네스의 과거 조건과의 병치 (우위 판정 없음)

| 실험 | 모델·effort | Codex CLI | PROMPT | 시간 | output | API 환산 비용 |
|---|---|---|---|---|---|---|
| EXP-021 | `gpt-6-astra`, medium | 0.153.4 | v1 | 7.1–7.6분 | 12.2–12.6K | $1.81–2.51 |
| EXP-054 | `gpt-6.1-terra`, medium | 0.164.0 | v2 | 1.7–2.2분 | 6.3–7.2K | $0.09–0.12 |
| EXP-069 | `gpt-6.3-astra`, low | 0.177.4 | v2 | 2.7–2.9분 | 5.2–5.5K | $0.51–0.58 |

세 실험은 모델, effort, CLI 버전, 실행 시점이 다르고(EXP-021은 PROMPT 버전도 다르다) 각각 n=3이다. EXP-054의 시간은 driver 로그 구간이고 이 실험의 시간은 세션 시간이라 산정 방식도 다르다. 그래서 이 표의 차이를 모델 세대나 effort의 효과로 귀속하지 않는다. effort의 효과를 보려면 같은 모델을 같은 시점에 medium 이상으로 재측정해야 한다.

## 이탈·특이 사항

세부는 [runs/deviations.md](runs/deviations.md)에 있다.

- **D-1 `codex exec` 승인 정책 기본값 차이**: Codex CLI 0.177.4의 run 로그 헤더는 `approval: on-request`였다. EXP-054(0.164.0)는 `approval: never`였다. 하네스 명령은 같다. 3 run에서 승인 요청·거절은 0건이었고 샌드박스는 이전과 같은 `danger-full-access`다. 결과에 준 영향은 관측되지 않았으나, 이전 Codex 실험과 비교할 때 조건 차이로 적는다.

## usage·집계 검증

- `usage_codex.py`: 3 run 모두 세션 파일 1개, usage 누락 0건([runs/usage.csv](runs/usage.csv)).
- 독립 재검증: [runs/recheck.csv](runs/recheck.csv) — 3 run × 2회 모두 `13,154`. 채점기는 `/opt/homebrew/bin/hurl` 8.1.0이다.
- 보관 전 `redact_keys.py` 마스킹 결과는 0건이고, 세션 아카이브에 `auth.json`은 없다.

## 한계와 교란 변수

- 표본은 3 run이고 과제는 1종이다. 3/3 완주는 관측 범위의 사실이며 일반적인 성공률을 확정하지 않는다.
- effort는 low 한 수준만 측정했다. 다른 effort의 결과는 이 실험에서 알 수 없다.
- 구독 OAuth 실행이므로 비용은 API 단가 환산이며 청구 비용이 아니다. 플랜별 구독 사용량 한도는 확인하지 못했다.
- 출시일(2026-12-11)은 2차 보도 기준이다.
