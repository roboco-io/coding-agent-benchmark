# EXP-072 결과 보고: Antigravity CLI × Gemini Helium (effort high, 구독 인증) 랄프 루프 완주 검증 (EN n=3)

- 실험일: 2026-12-19 (08:23–08:32 KST, 순차 3 run)
- 가설: [M-64](../../hypotheses/catalog.md) — Antigravity CLI(agy) 1.6.1 × `gemini-helium`(effort high, Google 계정 구독 인증)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3).
- 클라이언트: Antigravity CLI (agy) 1.6.1
- **판정: 검증** — 3/3 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 전 run `authMethod=consumer`·요청 모델 `gemini-helium-high` 확인). 세션 2:58·2:24·2:31, API 환산 $0.41–0.46(구독 실행이라 실제 지출 없음).

## 사전 기준 대조

| 조건 | 사전 기준 | 관측 | 판정 |
|---|---|---|---|
| heliumhigh | 3/3 완주 = 검증 | 3/3 iteration 1 완주 | 검증 |

## run별 결과

세션 시간은 driver 로그의 iteration 1 시작·종료 시각 차이다. 토큰은 agy transcript(`brain/*/transcript_full.jsonl`)의 PLANNER_RESPONSE usage 합계이며 driver 로그의 결과 JSON usage와 모든 run에서 일치했다. input은 캐시 읽기를 뺀 값이고, output은 thinking 토큰을 포함한다. API 환산은 공개 단가(입력 $1.50·캐시 읽기 $0.075·출력 $7.50/100만 토큰, 2026-12-19 https://aistudio.google.com/docs/pricing)를 곱한 보고용 값이다.

| run | iteration | 세션 | planner 스텝 | input | cache read | output (thinking) | 커밋 | API 환산 |
|---|---|---|---|---|---|---|---|---|
| heliumhigh-en-1 | 1 | 2:58 | 24 | 106,759 | 1,123,984 | 29,389 (9,599) | 5 | $0.46 |
| heliumhigh-en-2 | 1 | 2:24 | 23 | 95,326 | 942,160 | 26,800 (6,661) | 5 | $0.41 |
| heliumhigh-en-3 | 1 | 2:31 | 27 | 112,472 | 1,147,427 | 26,676 (6,379) | 5 | $0.45 |

세 run 모두 Fastify·Prisma·TypeScript 구성이었다(ts 파일 14–16개).

## 기준선 비교 (관측값, 우열 판정 아님)

Helium의 전 세대인 Hydrogen은 EXP-063에서 같은 하네스·구독 인증·effort high로 세션 4:04–4:24, output 30.8–31.6K(thinking 12.8–14.0K), API 환산 $0.48–0.52였다. 단가가 같은 두 모델을 비교하면 Helium은 세션이 약 1.5분 짧고 thinking 토큰이 절반 수준이었으며, 범위는 겹치지 않았다. 다만 agy 버전(1.5.14 → 1.6.1)과 실행일(2026-11-22 → 2026-12-19)이 함께 달라졌으므로 이 차이는 조합 전체의 차이다. effort low 비교는 [EXP-073](../073-agy-gemini-helium-low/report.md)에 있다.

## 이탈 (runs/deviations.md)

이탈은 없다. agy가 실험 당일 07:51에 1.5.30에서 1.6.1로 자동 업데이트됐고, 실행은 1.6.1로 했다.

## 노출·격리 확인

- 3 run의 transcript에서 에이전트가 참조한 하네스 경로는 자기 run 디렉터리(`app-heliumhigh-en-N`)뿐이었다. 다른 run 디렉터리, `measure.sh`, metrics를 참조한 기록은 없다.
- 에이전트는 업스트림 RealWorld 저장소를 `/tmp` 아래에 직접 clone해 Hurl 파일을 가져오고 지웠다. run 시작 전부터 `/tmp`에 있던 이전 실험 잔존 항목을 참조한 기록은 없다. agy 하네스에는 pi의 `/tmp` 격리가 없으므로 이 확인은 사후 검사다.
- 구독 인증용 키체인 링크와 토큰 파일 사본이 격리 HOME에 있었으나 transcript에서 참조한 기록은 없고, 보관 아카이브에서 토큰 파일을 제외했다. 로그에 `429`·`RESOURCE_EXHAUSTED`·quota 오류는 없었다.

## 한계와 교란 변수

- 표본은 3 run이다. 3/3 완주는 이 과제·이 조건의 관측이며 재현성을 확정하지 않는다.
- 구독 실행이라 실제 청구액이 없고 토큰은 대리지표다. 구독 경로와 API 키 경로가 같은 서빙인지는 확인하지 못했다.
- Gemini API 목록의 `gemini-4-helium`은 공식 문서에 없어 시험하지 않았다.

## 결론

agy 1.6.1에서 Gemini Helium(effort high)은 구독 인증으로 이 과제를 3/3 첫 iteration에 완주했다. 세션은 2:24–2:58로 같은 단가의 Hydrogen(EXP-063)보다 짧았다.
