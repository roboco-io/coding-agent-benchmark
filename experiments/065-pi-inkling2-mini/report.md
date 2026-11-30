# EXP-065 결과 보고: pi × Inkling 2 Mini (OpenRouter, PrimeIntellect) 완주 검증 (EN n=3)

- 실험일: 2026-11-30 (14:12–14:28 KST, 순차 3 run. 14:05 첫 기동은 하네스 결함 D-1로 약 45초 만에 중단)
- 가설: [M-56](../../hypotheses/catalog.md) — pi 0.87.1 × OpenRouter `thinkingmachines/inkling-2-mini`(PrimeIntellect fp4 고정, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3).
- 클라이언트: pi 0.87.1
- **판정: 검증** — 3/3 run이 iteration 1에서 완주했다(세션 3:49·4:20·6:12). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고, OpenRouter 청구액은 run당 $0.037–0.075로 공개 단가 환산값과 같았다.

> `ralph-model-benchmark` 스킬 `pi` 하네스를 적용했다. 설계는 [README.md](README.md)에 실행 전 고정했다. 첫 기동에서 파일 시스템 격리가 pi 정본 지속 지침 파일을 막는 하네스 결함(D-1)을 발견해 중단하고, 하네스를 고친 뒤 재승인·smoke를 거쳐 다시 실행했다. 공개 결과 3 run은 모두 수정 후 실행이며 지침이 실제로 주입됐다.

## 사전 기준 대조

| 주 지표·사전 기준 | 관측값·불확실성 | 충족 여부 | 판정 범위 |
|---|---|---|---|
| 게이트 통과 + 재검증 2회 13/13·154/154 | 3/3, 모두 iteration 1 | 충족 | 검증 (3/3) |
| 무개입 | 사람 개입 0, 정체·상한 종료 0 | 충족 | — |
| 비용 상한 run당 $1·실험 $3 | 청구 최대 $0.0745(en-3), 3 run 청구 합 $0.165 | 상한 미도달 | — |
| 제공자·모델 유지 | OpenRouter generation 194건 전수 `PrimeIntellect`, served `thinkingmachines/inkling-2-mini-20261120`. 세션 `thinkingLevel` 전수 `high` | 충족 | — |
| 지속 지침 주입 | 3 run 실행 로그에 지침 파일 읽기 실패 경고 0건, smoke가 격리 안에서 주입 확인 | 충족 | — |

## run별 결과

| run | 예산 내 합격 | 채점(게이트 / 재검증×2) | 세션 시간 | 커밋 | output | reasoning | 입력 / 캐시 읽기 | API 호출 | 최대 프롬프트 | 환산 비용 (= 청구) |
|---|---|---|---|---|---|---|---|---|---|---|
| ink2mini-en-1 | iter 1 | 13/154 · 13/154 ×2 | 3분 49초 | 3 | 39.1K | 10.7K | 38.5K / 2.14M | 58 | 70.1K | $0.037 |
| ink2mini-en-2 | iter 1 | 13/154 · 13/154 ×2 | 4분 20초 | 2 | 55.7K | 25.5K | 42.1K / 3.10M | 64 | 91.4K | $0.053 |
| ink2mini-en-3 | iter 1 | 13/154 · 13/154 ×2 | 6분 12초 | 4 | 68.9K | 32.1K | 112.1K / 4.27M | 72 | 108.5K | $0.075 |

- 세션 시간은 pi 세션 기록의 첫·마지막 타임스탬프 차이(iteration 1)다. 게이트 채점 시간은 포함하지 않는다.
- 커밋 수는 산출 리포의 전체 커밋 수다. output은 reasoning을 포함한다. OpenRouter generation의 `native_tokens_completion`이 pi usage output과 run마다 같으므로 추론 토큰은 출력에 들어 있고 출력 단가로 청구됐다.
- 환산 비용은 고정 제공자의 OpenRouter 공개 단가(100만 토큰당 입력 $0.06·출력 $0.24·캐시 읽기 $0.012, 캐시 쓰기 0, 2026-11-30 확인)로 계산한 값이며, OpenRouter generation API의 호출별 `total_cost` 합($0.0374·$0.0531·$0.0745)과 같다([runs/openrouter-generations.csv](runs/openrouter-generations.csv)). 계정 사용액은 실험 전후 $19.782 → $19.963(증가 $0.181)으로, 3 run 청구 합($0.165)에 중단 run(가드 추정 $0.007)·smoke 2회·사전 시험 호출이 더해진 값과 맞는다.
- 입력의 97–98%가 캐시 읽기였다(PrimeIntellect 엔드포인트의 프롬프트 캐시가 동작). 비용 가드의 마지막 추정값($0.034·$0.047·$0.070)은 30초 간격 표본이라 청구보다 약간 작다.
- 산출물: 3 run 모두 TypeScript + Fastify + Prisma(SQLite)를 썼다.

## 모델 유지·노출 설정

- 응답 모델: OpenRouter가 기록한 실제 처리 모델은 `thinkingmachines/inkling-2-mini-20261120`이다(194건 전수).
- 제공자 고정: [runs/pi-models.json](runs/pi-models.json)의 `openRouterRouting`(`only=[primeintellect/fp4]`, `allow_fallbacks=false`)이 적용됐고 다른 제공자로 넘어간 호출은 0이다. 같은 PrimeIntellect의 flex·fast 엔드포인트와 구분되는 표준 fp4 엔드포인트다. 단, generation 기록의 provider 이름만으로는 fp4·flex·fast 엔드포인트를 구분할 수 없다. 청구 단가가 fp4 단가와 일치하므로 fp4 엔드포인트로 본다.
- 노출: pi `-nc -ns -ne -np -na`로 상위 지침·스킬·확장을 노출하지 않았다. 에이전트 환경의 키는 `OPENROUTER_API_KEY`만 남겼다. 파일 시스템 격리(`PI_SANDBOX=on`) 아래에서 세션 기록이 하네스 경로를 참조한 건수는 0이다. 격리로 인한 거부는 `~/.gitignore_global` 읽기 경고(run당 10–15건)와 `/bin/ps` 실행 실패(en-3, 1건)뿐이며 동작에는 영향이 없었다(EXP-064 D-11과 같은 현상).

## 이탈·특이 사항

- **D-1 격리가 pi 정본 지속 지침 파일을 막음 (하네스 결함, 수정 후 재실행)**: 첫 기동(14:05:11) 직후 실행 로그에 `Warning: Could not read append system prompt file .../pi-persistence.md: Error: EPERM`이 나타났다. driver는 `PI_SANDBOX=on`이면 pi를 `sandbox-exec`로 실행하는데, 격리 프로필(`pi_env.sh`의 `pi_sandbox_profile`)이 홈 디렉터리 전체 읽기를 막고 자기 리포·세션·도구 경로만 허용하면서 하네스 디렉터리의 `pi-persistence.md`를 허용 목록에 넣지 않았다. pi는 경고만 내고 지침 없이 실행을 계속하므로 실행 조건이 설계와 달라진다. smoke의 지속 지침 탐침은 격리 밖에서 pi를 실행했기 때문에 이 결함을 잡지 못했다. 이상 징후 규칙에 따라 약 45초 만에 run을 멈췄다(가드 추정 $0.007, 원자료 [runs/aborted-d1/](runs/aborted-d1/)). 수정 내용: 격리 프로필에 `pi-persistence.md`(그리고 `PI_APPEND_SYSTEM_PROMPT`가 파일이면 그 파일)만 읽기 허용으로 추가했고, smoke 탐침을 실제 run과 같은 `pi_exec` 경로(격리 포함)로 실행하며 파일 읽기 경고를 실패로 처리하게 했다. 수정 후 API 호출 없이 격리 안에서 지침 파일 읽기는 허용되고 하네스 파일·`~/.zsh_secrets` 읽기는 거부되는 것을 확인했다. setup 재실행으로 승인이 초기화되어 사용자 재승인 후 smoke를 다시 통과하고 재기동했다.
- **같은 결함의 EXP-064 영향**: EXP-064의 격리 run 5개(mini45sb-en-1–5, 공개 en-4·5 포함) 실행 로그에도 같은 경고가 있다. 사용자 결정(2026-11-30)으로 재측정하지 않고 EXP-064 D-14로 기록했다.

## usage·집계 검증

- `usage_pi.py`(responseId dedup)로 집계했다. usage 누락 0이다. 결과는 [runs/usage-pi.csv](runs/usage-pi.csv)다.
- OpenRouter generation API 조회 194건, 조회 실패 0.
- 키 점검: 보관본 `redact_keys.py` 마스킹 0건이며 커밋 시 `check_staged_keys.py`가 검사한다.
- 원자료: [runs/](runs/) — metrics, `recheck.csv`, 로그(gzip), `sessions.tar.gz`(중단 run 세션 포함), `phase0.md`, `model-specs.json`, `pi-models.json`, `preflight-report.md`, `openrouter-generations.csv`, `PROMPT-en.md`(v2), `aborted-d1/`.

## 한계와 교란 변수

- 표본은 3 run, 과제는 1종이다. 3/3 완주는 관측 범위의 사실이며 일반적 성공률을 확정하지 않는다.
- OpenRouter 경유라 지연·처리량에는 라우터와 PrimeIntellect 인프라(fp4 양자화)가 함께 들어 있다. 다른 제공자나 원 정밀도 가중치로 측정한 결과는 없다.
- 파일 시스템 격리(`PI_SANDBOX=on`)를 켠 조건이다. 격리를 쓰지 않은 과거 pi 실험(EXP-029–063)과 비교할 때 격리 유무를 교란 변수로 적는다. 격리와 지속 지침이 함께 실제로 적용된 첫 실험이다(EXP-064 격리 run은 지침 미주입, D-1·EXP-064 D-14).
- 활성 3.4B 모델이 이 과제를 완주했다는 관측은 이 하네스·지침·과제 조합의 결과다. 다른 모델과의 속도·비용 우열은 모델·제공자·하네스 설정·시점이 함께 달라 판정하지 않는다.
