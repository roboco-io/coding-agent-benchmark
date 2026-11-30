# EXP-066 결과 보고: pi × Inkling 2 Mini (OpenRouter, PrimeIntellect fast) 완주 검증 (EN n=3)

- 실험일: 2026-11-30 (15:06–15:17 KST, 순차 3 run)
- 가설: [M-57](../../hypotheses/catalog.md) — pi 0.87.1 × OpenRouter `thinkingmachines/inkling-2-mini`(PrimeIntellect fast 엔드포인트 고정, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3).
- 클라이언트: pi 0.87.1
- **판정: 검증** — 3/3 run이 iteration 1에서 완주했다(세션 2:37·4:18·3:14). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고, OpenRouter 청구액은 run당 $0.101–0.224로 fast 공개 단가 환산값과 같았다.

> `ralph-model-benchmark` 스킬 `pi` 하네스를 적용했다. 설계는 [README.md](README.md)에 실행 전 고정했다. 같은 날 실행한 [EXP-065](../065-pi-inkling2-mini/report.md)(표준 fp4 엔드포인트)와 OpenRouter 엔드포인트·단가만 다르다.

## 사전 기준 대조

| 주 지표·사전 기준 | 관측값·불확실성 | 충족 여부 | 판정 범위 |
|---|---|---|---|
| 게이트 통과 + 재검증 2회 13/13·154/154 | 3/3, 모두 iteration 1 | 충족 | 검증 (3/3) |
| 무개입 | 사람 개입 0, 정체·상한 종료 0 | 충족 | — |
| 비용 상한 run당 $1.5·실험 $4 | 청구 최대 $0.224(en-2), 3 run 청구 합 $0.440 | 상한 미도달 | — |
| 제공자·모델 유지 | OpenRouter generation 212건 전수 `PrimeIntellect`, served `thinkingmachines/inkling-2-mini-20261120`, 청구 단가가 fast 단가와 일치. 세션 `thinkingLevel` 전수 `high` | 충족 | — |
| 지속 지침 주입 | 3 run 실행 로그에 지침 파일 읽기 실패 경고 0건, smoke가 격리 안에서 주입 확인 | 충족 | — |

## run별 결과

| run | 예산 내 합격 | 채점(게이트 / 재검증×2) | 세션 시간 | 커밋 | output | reasoning | 입력 / 캐시 읽기 | API 호출 | 최대 프롬프트 | 환산 비용 (= 청구) |
|---|---|---|---|---|---|---|---|---|---|---|
| ink2fast-en-1 | iter 1 | 13/154 · 13/154 ×2 | 2분 37초 | 2 | 34.3K | 12.7K | 53.5K / 2.42M | 56 | 75.8K | $0.101 |
| ink2fast-en-2 | iter 1 | 13/154 · 13/154 ×2 | 4분 18초 | 4 | 59.2K | 25.2K | 62.0K / 5.96M | 95 | 108.8K | $0.224 |
| ink2fast-en-3 | iter 1 | 13/154 · 13/154 ×2 | 3분 14초 | 4 | 42.5K | 18.8K | 42.9K / 2.76M | 61 | 77.8K | $0.115 |

- 세션 시간은 pi 세션 기록의 첫·마지막 타임스탬프 차이(iteration 1)다. 게이트 채점 시간은 포함하지 않는다.
- output은 reasoning을 포함한다. OpenRouter generation의 `native_tokens_completion`이 pi usage output과 run마다 같으므로 추론 토큰은 출력 단가로 청구됐다.
- 환산 비용은 fast 엔드포인트 공개 단가(100만 토큰당 입력 $0.15·출력 $0.60·캐시 읽기 $0.03, 2026-11-30 확인)로 계산한 값이며, OpenRouter generation API의 호출별 `total_cost` 합($0.1014·$0.2235·$0.1146)과 같다([runs/openrouter-generations.csv](runs/openrouter-generations.csv)). 계정 사용액은 실험 전후 $19.963 → $20.404(증가 $0.440)로 3 run 청구 합과 smoke를 더한 값과 맞는다.
- en-2는 호출 수(95)와 캐시 읽기(5.96M)가 다른 두 run의 약 2배였고, 그만큼 비용도 약 2배였다. 비용 가드의 마지막 추정값($0.091·$0.209·$0.106)은 30초 간격 표본이라 청구보다 약간 작다.
- 산출물: 3 run 모두 TypeScript + Fastify + Prisma를 썼다.

## 표준 fp4 엔드포인트(EXP-065)와의 병치 (우위 판정 없음)

| 조건 | 실험·시점 | 엔드포인트 | 단가(입력/출력, 100만 토큰) | 세션 시간 | output | 청구액 |
|---|---|---|---|---|---|---|
| ink2mini | EXP-065, 2026-11-30 14:12–14:28 | `primeintellect/fp4` | $0.06 / $0.24 | 3:49 / 4:20 / 6:12 (중앙값 4:20) | 39.1 / 55.7 / 68.9K | $0.037 / $0.053 / $0.075 |
| ink2fast | EXP-066, 2026-11-30 15:06–15:17 | `primeintellect/fast` | $0.15 / $0.60 | 2:37 / 4:18 / 3:14 (중앙값 3:14) | 34.3 / 59.2 / 42.5K | $0.101 / $0.224 / $0.115 |

두 실험은 같은 날 약 40분 간격으로, 엔드포인트와 단가만 바꿔 실행했다. fast 조건의 세션 시간 중앙값은 3:14로 표준 조건의 4:20보다 짧았지만, 범위가 겹치고(2:37–4:18 대 3:49–6:12) 조건별 3 run이라 엔드포인트의 속도 차이를 검증한 것은 아니다. 세션 시간에는 모델 생성 시간뿐 아니라 도구 실행 시간과 호출 수가 들어가며, 호출 수와 output도 run마다 크게 다르다. run당 청구액은 fast가 표준의 약 2–4배였다(단가 2.5배에 run별 토큰 차이가 더해진 결과).

## 모델 유지·노출 설정

- 응답 모델: OpenRouter가 기록한 실제 처리 모델은 `thinkingmachines/inkling-2-mini-20261120`이다(212건 전수, EXP-065와 같다).
- 제공자 고정: [runs/pi-models.json](runs/pi-models.json)의 `openRouterRouting`(`only=[primeintellect/fast]`, `allow_fallbacks=false`)이 적용됐다. generation 기록의 provider 이름(`PrimeIntellect`)만으로는 fp4·flex·fast 엔드포인트를 구분할 수 없지만, 호출별 청구액이 fast 단가와 일치하므로 fast 엔드포인트로 본다.
- 노출: pi `-nc -ns -ne -np -na`로 상위 지침·스킬·확장을 노출하지 않았다. 에이전트 환경의 키는 `OPENROUTER_API_KEY`만 남겼다. 파일 시스템 격리 아래에서 세션 기록이 하네스 경로를 참조한 건수는 0이다. 격리로 인한 거부는 `~/.gitignore_global` 읽기 경고(run당 11–15건)와 `/bin/ps` 실행 실패(en-1, 1건)뿐이며 동작에는 영향이 없었다.

## 이탈·특이 사항

- 없음. smoke는 첫 시도에 PASS했고, EXP-065 D-1 수정 후 경로로 지속 지침 주입을 확인했다.

## usage·집계 검증

- `usage_pi.py`(responseId dedup)로 집계했다. usage 누락 0이다. 결과는 [runs/usage-pi.csv](runs/usage-pi.csv)다.
- OpenRouter generation API 조회 212건, 조회 실패 0.
- 키 점검: 보관본 `redact_keys.py` 마스킹 0건이며 커밋 시 `check_staged_keys.py`가 검사한다.
- 원자료: [runs/](runs/) — metrics, `recheck.csv`, 로그(gzip), `sessions.tar.gz`, `phase0.md`, `model-specs.json`, `pi-models.json`, `preflight-report.md`, `openrouter-generations.csv`, `PROMPT-en.md`(v2).

## 한계와 교란 변수

- 표본은 3 run, 과제는 1종이다. 3/3 완주는 관측 범위의 사실이며 일반적 성공률을 확정하지 않는다.
- fast 엔드포인트가 표준 엔드포인트와 어떻게 다른지(하드웨어, 배치, 우선순위)는 공개되어 있지 않다. 이번 관측으로 fast의 처리량 이점을 확인한 것은 아니다.
- 파일 시스템 격리(`PI_SANDBOX=on`) 조건이다. 격리를 쓰지 않은 과거 pi 실험과 비교할 때 격리 유무를 교란 변수로 적는다.
