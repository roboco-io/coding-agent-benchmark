# EXP-073 결과 보고: Antigravity CLI × Gemini Helium (effort low, 구독 인증) 랄프 루프 완주 검증 (EN n=3)

- 실험일: 2026-12-19 (08:32–08:42 KST, 순차 3 run, EXP-072 직후)
- 가설: [M-65](../../hypotheses/catalog.md) — Antigravity CLI(agy) 1.6.1 × `gemini-helium`(effort low, Google 계정 구독 인증)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). 보조 질문: effort high(EXP-072)와 세션 시간·output·thinking 토큰이 어떻게 다른가.
- 클라이언트: Antigravity CLI (agy) 1.6.1
- **판정: 검증** — 3/3 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 전 run `authMethod=consumer`·요청 모델 `gemini-helium-low` 확인). 세션 3:19·2:51·2:49, thinking 2.2–3.3K로 high의 약 1/3이었으나 세션 시간은 짧아지지 않았다. API 환산 $0.37–0.49(실제 지출 없음).

## 사전 기준 대조

| 조건 | 사전 기준 | 관측 | 판정 |
|---|---|---|---|
| heliumlow | 3/3 완주 = 검증 | 3/3 iteration 1 완주 | 검증 |

## run별 결과

측정 방법과 단가는 [EXP-072](../072-agy-gemini-helium-high/report.md)와 같다.

| run | iteration | 세션 | planner 스텝 | input | cache read | output (thinking) | 커밋 | API 환산 |
|---|---|---|---|---|---|---|---|---|
| heliumlow-en-1 | 1 | 3:19 | 42 | 126,842 | 1,711,213 | 22,672 (2,828) | 2 | $0.49 |
| heliumlow-en-2 | 1 | 2:51 | 31 | 100,808 | 1,203,068 | 21,587 (2,202) | 1 | $0.40 |
| heliumlow-en-3 | 1 | 2:49 | 26 | 92,902 | 872,068 | 22,669 (3,264) | 1 | $0.37 |

세 run 모두 Fastify·Prisma·TypeScript 구성이었다(ts 파일 9–10개, high는 14–16개).

## effort high와 비교 (같은 하네스·같은 날 연속 실행, 관측값)

| 지표 | high (EXP-072) | low (EXP-073) |
|---|---|---|
| 세션 | 2:24–2:58 | 2:49–3:19 |
| output (thinking) | 26.7–29.4K (6.4–9.6K) | 21.6–22.7K (2.2–3.3K) |
| planner 스텝 | 23–27 | 26–42 |
| cache read | 0.94–1.15M | 0.87–1.71M |
| API 환산 | $0.41–0.46 | $0.37–0.49 |
| 커밋 | 5 | 1–2 |

effort를 low로 낮추자 thinking 토큰은 약 1/3로, output은 약 20% 줄었고 범위가 겹치지 않았다. 그러나 세션 시간은 줄지 않았고 범위가 겹쳤다(low 중앙값 2:51, high 2:31). API 환산 비용도 범위가 겹쳤다. low의 planner 스텝(모델 응답 횟수)과 캐시 읽기 입력이 run에 따라 high보다 많아서, 응답 1회당 생각이 줄어든 만큼을 응답 횟수가 상쇄한 것으로 보인다. 이 해석은 3 run씩의 관측에 근거한 것이다. low는 커밋을 1–2개만 남겨 작업을 잘게 나눠 기록하지 않았고, 코드 파일 수도 적었다. 두 실험은 같은 하네스·같은 날 연속 실행이라 effort 외 조건 차이는 작다.

## 이탈 (runs/deviations.md)

이탈은 없다. 노출·격리 확인 결과는 EXP-072와 같다(다른 run·하네스 경로와 `/tmp` 잔존 항목 참조 없음, 자격 증명 참조 없음, 한도 오류 없음).

## 한계와 교란 변수

- 조건당 3 run이다. 세션 시간 차이는 범위가 겹쳐 판정하지 않는다.
- 구독 실행이라 실제 청구액이 없고 토큰은 대리지표다.
- medium·xhigh·minimal은 시험하지 않았다.

## 결론

Gemini Helium은 effort low에서도 3/3 첫 iteration에 완주했다. low는 thinking과 output을 줄였지만 응답 횟수가 늘어 세션 시간과 API 환산 비용은 high와 겹쳤다. 이 과제에서는 effort를 낮춰도 시간·비용 이득이 관측되지 않았다.
