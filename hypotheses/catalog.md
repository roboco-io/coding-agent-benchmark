# 가설 카탈로그

상태: `미실험` → `진행중` → `검증` / `기각` / `보류` / `기준 미달`

## S축 — 워크플로 전략

| 코드 | 가설 | 상태 | 실험 |
|------|------|------|------|
| S-01 | Plan-then-execute(계획→아토믹 태스크 분할→태스크별 새 세션 병렬 구현, 문서 기반 컨텍스트 연속성)가 Ralph loop(골 지정 후 자율 루프)보다 동일 과제에서 토큰을 적게 쓴다 | 기각 (관측 범위 한정: 대리지표 8.27배, 채점 정본 불일치) | [EXP-001](../experiments/001-ralph-vs-plan-then-execute/report.md) |
| S-02 | PTE의 컨텍스트를 스킬 공식 권고(문서 200줄 이하 분할, 스킬 메커니즘으로 필요한 것만 로드)로 구조화하면 EXP-001 PTE 대비 billable이 유의미하게(30%↑) 줄어든다 | 기준 미달 (정정: 22.45% 감소 < 사전 30%; 검증 철회) | [EXP-003](../experiments/003-pte-skills/report.md) |
| S-03 | 단일 세션 ralph에 도메인 계약 스킬을 제공하면 스펙 탐색·시행착오가 줄어 스킬 없는 ralph 대비 billable이 감소한다 | 보류 (정정: 평균 +2.81%, 스킬 run 범위 959; 효과 없음 결론 철회) | [EXP-004](../experiments/004-ralph-skills/report.md) |

## L축 — 언어

| 코드 | 가설 | 상태 | 실험 |
|------|------|------|------|
| L-01 | 동일 과제를 전 파이프라인(프롬프트+산출 문서·주석·커밋·보고) 영어로 진행하면 한국어 대비 billable 토큰이 유의미하게 적다 | 보류 (정정: 평균 차 2,142 < 최대 조건 내 범위 23,033) | [EXP-002](../experiments/002-korean-vs-english/report.md) |
| L-02 | qwen3.8-max·kimi-k3(직결)는 한국어 정본 프롬프트(전 산출물 한국어 지시) 조건에서도 랄프 루프로 RealWorld 백엔드를 상한 30 iter 안에 무개입 완주할 수 있다 (각 n=3, 완주율 판정·과금 배제) | 검증 (6/6 iter 1 완주 — 게이트+재검증 일치, 커밋·README 전수 한국어·언어 이탈 0. qwen은 ko에서 +48% 느림(방향성 기록), kimi는 en 변동 범위 내) | [EXP-017](../experiments/017-ko-condition/report.md) |
| L-03 | 네이티브 Opus 4.8·Opus 5(Claude Code)와 gpt-5.6-sol(Codex CLI)은 한국어 정본 프롬프트 조건에서도 랄프 루프로 RealWorld 백엔드를 상한 iter 안에 무개입 완주할 수 있다 (각 n=3, 완주율 판정·과금 배제) | 검증 (9/9 iter 1 완주 — 게이트+재검증 일치, 커밋·README 전수 한국어·언어 이탈 0, 영어권 모델 포함. 시간·커밋·output 전부 EN 분포와 겹침 — qwen ko +48%는 예외 사례로 판명. 언어 반전 누적 15/15 iter 1) | [EXP-019](../experiments/019-ko-native-codex/report.md) |

## M축 — 모델 백엔드

| 코드 | 가설 | 상태 | 실험 |
|------|------|------|------|
| M-01 | Claude Code 백엔드를 Upstage Solar Pro 3로 교체하면 동일 과제(RealWorld 백엔드)를 무개입 완주할 수 있고, 완주 시 총비용(USD)이 Opus 대비 유의미하게(50%↓) 낮다 | 보류 (solar-1 미완주·조기중단 — 허락-대기·컨텍스트 초과 반복, 테스트 0회. 연동 스택 자체는 검증) | [EXP-005](../experiments/005-solar-pro3-backend/report.md) |
| M-02 | Claude Code 백엔드를 Upstage Solar Open 2로 교체하면 동일 과제를 무개입 완주할 수 있고, 완주 시 총비용(USD)이 Opus 대비 유의미하게 낮다 | 보류 (0/2 완주 — open2-2는 15 iter 소진, 독립 검증 3/13 파일. 자율 TDD 루프는 확립. usage·병목 서사는 EXP-007에서 정정) | [EXP-006](../experiments/006-solar-open2-backend/report.md) |
| M-03 | EXP-006(Solar Open 2) 미완주는 수렴 속도 단일 병목이 아니라 복수 실패 요인(모델 행동 결함·실험 환경 오염·계측 왜곡)의 중첩이다 | 검증 (usage 3.07배 과대 계상 정정 — 실측 ~$3.8 < Opus $6.41, superpowers 훅·글로벌 CLAUDE.md 오염이 3/13 iteration 잠식, 선언-실행 탈락·thinking 폭주·과제 이탈 환각 실증) | [EXP-007](../experiments/007-solar-open2-autopsy/report.md) |
| M-04 | 오염 제거(격리 설정)·무교란·상한 30 iter 조건에서 solar-open2는 랄프 루프로 RealWorld 백엔드(Hurl 154/154)를 무개입 완주할 수 있다 (과금 배제 — 완주 여부 단일 판정) | 검증 (iteration 10/30에서 완주 — 게이트 13/13·154/154 + 독립 재검증 2회 일치, 커밋 4회 이행. EXP-006 상한 안쪽 완주라 결정 변수는 오염 제거·무교란) | [EXP-008](../experiments/008-solar-open2-clean-run/report.md) |
| M-05 | Opus 5는 EXP-002 en 조건(영문 프롬프트·기본 환경)의 랄프 루프에서 단일 세션 완주를 재현하고, Opus 4.x 기준선(en 6–7분·API 38–54회) 대비 동등 이상의 효율을 보인다 | 부분 검증 (n=3: 3/3 iteration 1 완주·9–12분·커밋 6–7. 효율 조항 미충족 확정 — 원인은 서빙 아닌 산출량 +62%의 일관 프로파일 변화로 판별) | [EXP-009](../experiments/009-opus5-ralph-en/report.md) |
| M-06 | 완전 동일 조건(동일 시점·하네스·프롬프트, 교차 순서 각 n=3)에서 Opus 5의 산출량 확대 프로파일(output·커밋 ↑)이 Opus 4.8 대비 재현되고 양 모델 모두 단일 세션 완주를 유지한다 | 검증 (완주 6/6 iter 1. output 29.6–37.1K vs 41.1–47.9K·커밋 1–2 vs 4–8 분포 비겹침 — 산출량 확대 프로파일은 시점 아티팩트 아닌 실재 세대 특성) | [EXP-010](../experiments/010-opus48-vs-opus5/report.md) |
| M-07 | Codex CLI(`codex exec`) 하네스에서 gpt-5.6-sol(effort medium)은 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter 안에 무개입 완주할 수 있다 (과금 배제 — 완주 단일 판정) | 검증 (iteration 1/30 완주 — 게이트 13/13·154/154 + 독립 재검증 2회 일치, 단일 세션 5분 46초·커밋 3회·개입 0) | [EXP-011](../experiments/011-codex-gpt56-sol/report.md) |
| M-08 | Claude Code 백엔드를 ccr로 gpt-5.6-sol에 연결하면(effort medium) 동일 조건에서 RealWorld 백엔드를 상한 30 iter 안에 무개입 완주할 수 있다 (선행 게이트 통과: OpenAI API 키 스모크 200) | 검증 (iteration 11/30 완주 — 게이트 13/13·154/154 + 독립 재검증 2회 일치, 58분·커밋 11회. 각주: iter 2 스트림 스톨 1건 하네스 수준 복구) | [EXP-012](../experiments/012-ccr-gpt56-sol/report.md) |
| M-09 | Claude Code를 DashScope Anthropic 호환 엔드포인트로 qwen3.8-max에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드를 상한 30 iter 안에 무개입 완주할 수 있다 (과금 배제 — 완주 단일 판정. 선행 게이트 통과: intl 엔드포인트 스모크 200) | 검증 (iteration 1/30 완주 — 게이트 13/13·154/154 + 독립 재검증 2회 일치, 15분 5초·커밋 4회·개입 0. 직결 스택 트러블슈팅 0건, 세션 jsonl usage 정상 기록) | [EXP-013](../experiments/013-qwen38max-direct/report.md) |
| M-10 | Claude Code를 Moonshot Anthropic 호환 엔드포인트로 kimi-k3에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드를 상한 30 iter 안에 무개입 완주할 수 있다 (과금 배제 — 완주 단일 판정. 선행 게이트 통과: 국제판 엔드포인트 스모크 200) | 검증 (iteration 1/30 완주 — 게이트 13/13·154/154 + 독립 재검증 2회 일치, 21분 18초·커밋 4회·개입 0. EXP-013 하네스 env 3요소 치환만으로 동작 — 직결 방법 재사용성 확인) | [EXP-014](../experiments/014-kimi-k3-direct/report.md) |
| M-11 | Claude Code를 Upstage Anthropic 호환 엔드포인트로 solar-open2에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드를 상한 30 iter 안에 무개입 완주할 수 있다 (과금 배제 — 완주 단일 판정. 선행 게이트 통과: Bearer 스모크 200, x-api-key는 401) | 검증 (iteration 2/30 완주 — 직접 재채점 2회 13/13·154/154 일치, 58분 15초·커밋 2회. 각주: measure v3 포트 탐지 오검 1건이 정당 완주를 기각 → v4 수정·EXP-010 선례 적용. iter 1 tool call 텍스트 유출 1건은 루프가 흡수) | [EXP-015](../experiments/015-solar-open2-direct/report.md) |
| M-12 | EXP-011/013/014 세 조건(Codex×gpt-5.6-sol, qwen3.8-max 직결, kimi-k3 직결)의 무개입 완주는 재현된다 — 각 조건 추가 2 run(총 n=3) 전부 30 iter 내 게이트+재검증 완주 (과금 배제 — 완주율 단일 판정, 순차·교차 실행) | 검증 (추가 6 run 전부 완주 — 게이트 + 재검증 각 2회 일치, 원 run 포함 각 조건 3/3·합산 9/9, 8/9는 iter 1. 완주 외 지표는 run 간 변동 큼 — kimi 21분→7분대. measure v4 무오검 6연속) | [EXP-016](../experiments/016-n3-replication/report.md) |
| M-13 | EXP-015의 solar-open2 직결 무개입 완주는 재현된다 — 추가 2 run(총 n=3) 전부 30 iter 내 게이트(measure v4)+재검증 완주 (과금 배제 — 완주율 단일 판정, 순차 실행) | 보류 (검증 불가 — 실험 개시 시점에 Upstage가 Anthropic 호환 `/v1/messages`와 solar-open2 hosted API를 회수. solar-pro4 사전 접근만 chat/completions로 존속, 직결 불가. EXP-015가 마지막 시점 기록) | [EXP-018](../experiments/018-solar-n3-replication/report.md) |
| M-14 | Claude Code를 Upstage Anthropic 호환 엔드포인트로 solar-pro4에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드를 상한 30 iter 안에 무개입 완주할 수 있다 (n=3, 완주율 판정·과금 배제. 선행 게이트: 2026-08-19 `/v1/messages` 복구·스모크 200 확인) | 검증 (3/3 완주·재검증 각 2회 일치, 신고 iter 3→2→1. 단 pro4-1은 게이트 오검(@hurl/cli shim이 Hurl 가림, 하네스 귀책)으로 루프 연장 — 소급 재채점으로 유효 iter 3·4:18:23 확정. 전 run 캐시 0, 유효 시간 119–258분로 직결 최장 프로파일) | [EXP-020](../experiments/020-solar-pro4-direct/report.md) |
| M-15 | Codex CLI(`codex exec`) 하네스에서 gpt-6-astra(effort medium)는 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter 안에 무개입 완주할 수 있다 (n=3, 완주율 판정·과금 배제. GPT-6 계열은 단일 모델 — Anthropic 호환 엔드포인트 부재로 Codex 하네스가 유일 정합 경로) | 검증 (3/3 iter 1 완주 — 게이트 + 재검증 각 2회 일치, 세션 7분대·커밋 3–4회·개입 0. measure v4+hurl 절대 경로로 오검 0건. 시간은 sol 대비 +23–32%로 "1.9x 고속" 미재현 — 속도 서사는 판단 유보) | [EXP-021](../experiments/021-gpt6-astra-codex/report.md) |
| M-17 | Claude Code 네이티브 하네스에서 Fable 5.1(`claude-fable-5-1`, thinking 기본값)은 EN 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration 안에 무개입 완주할 수 있다 (n=3, 완주율 판정·과금 배제. 보조: output·커밋·시간 프로파일을 EXP-010 Opus 5와 병치) | 검증 (3/3 iter 1 완주 — 게이트 + 재검증 각 2회 일치, 6.2–7.8분·output 28.7–35.8K·커밋 2–4. 시간·output이 Opus 5 분포 아래·Opus 4.8과 겹침 — 산출량 확대는 세대 아닌 Opus 5 고유 프로파일로 재해석) | [EXP-023](../experiments/023-fable51-ralph/report.md) |
| M-18 | Claude Code를 DeepSeek Anthropic 호환 엔드포인트로 `deepseek-flash`(V4.1-Flash)·`deepseek-v4-pro`에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter·4h 안에 무개입 완주할 수 있다 (EN·KO 정본 각 n=3, 완주율 판정·과금 배제) | 검증 (12/12 iter 1 완주 — 4조건 각 3/3, 게이트+재검증 각 2회 일치, 모델 필드 전수 유지. Flash EN 4.6–6.0분·run당 약 $0.1로 전 조건 최속 대역, Pro 12–16분·약 $0.5. 관측값이며 우위 확정 아님) | [EXP-025](../experiments/025-deepseek-direct/report.md) |
| M-19 | Claude Code 네이티브 하네스에서 Opus 5.5(`claude-opus-5-5`, thinking 기본값)는 EN·KO 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration·4h 안에 무개입 완주할 수 있다 (EN·KO 각 n=3, 완주율 판정·과금 배제) | 검증 (6/6 iter 1 완주 — EN·KO 각 3/3, 게이트+재검증 각 2회 일치, 모델 필드 전수 유지. 세션 4.0–8.4분(5/6 run이 약 4분)·output 18.6–28.2K로 네이티브 최단·최저 대역, Opus 5 확대 프로파일 미재현. 관측값이며 우위 확정 아님) | [EXP-026](../experiments/026-opus55-ralph/report.md) |
| M-20 | Codex CLI(`codex exec`) 하네스에서 gpt-6-sol·gpt-6-luna(effort medium)는 각각 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter·4h 안에 완주할 수 있다 (각 n=3, 완주율 판정·과금 배제. `gpt-6-earth`는 존재하지 않는 ID로 제외, astra는 M-15 인용) | 검증 (sol 3/3·luna 3/3 iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치. sol 4.8–5.2분·output 약 11K, luna 5.4–10.0분·output 13.4–21.5K. 채점 인프라 행 1건(D-1)은 판정 무영향. 관측값이며 우위 확정 아님) | [EXP-027](../experiments/027-gpt6-sol-luna-codex/report.md) |
| M-21 | Claude Code 네이티브 하네스에서 Sonnet 5(`claude-sonnet-5`, thinking 기본값)는 EN·KO 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration·4h 안에 무개입 완주할 수 있다 (EN·KO 각 n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3·KO 3/3 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치. 5 run iter 1, en-1은 에이전트가 작업을 나눠 iter 3 완주(반려 없음). 세션 11.2–16.8분·output 57.6–73.7K로 Opus 5.5·Fable 5.1보다 길고 많음. 관측값이며 우위 확정 아님) | [EXP-028](../experiments/028-sonnet5-ralph/report.md) |
| M-22 | pi coding agent(`pi -p` v0.87.1)를 제공자 OpenAI 호환 엔드포인트에 직결해 `kimi-k3`·`qwen3.8-max`·`deepseek-flash`(thinking pi 기본값)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter·4h 안에 완주할 수 있다 (EN 각 n=3, 완주율 판정·과금 배제) | 검증 (kimi·qwen·flash 각 3/3 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치. 8 run iter 1, qwen-en-1은 포트 3000 외부 점유 교란으로 iter 5 기록·iter 1 코드 재채점 통과. 세션 flash 1.9–4.1분(D-3 재실행 반영)·kimi 9.5–9.9분·qwen 15.6–29.0분) | [EXP-029](../experiments/029-pi-openweight/README.md) |
| M-23 | pi coding agent(`pi -p` v0.87.1)로 `anthropic/claude-opus-5-5`(Anthropic API 키 직결)·`openai-codex/gpt-6-sol`(ChatGPT OAuth)을 돌리면(thinking pi 기본값) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter·4h 안에 완주할 수 있다 (EN 각 n=3, 완주율 판정·과금 배제) | 검증 (opus 3/3·sol 3/3 전 run iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치, thinking 전 run `medium`. 세션 opus 3.1–4.9분·sol 4.2–5.6분으로 네이티브 기준선 EXP-026·EXP-027과 범위가 겹침, output은 pi 쪽이 낮음(opus 16.6–19.8K, sol 7.0–8.6K). 에이전트·API 경로가 함께 달라 조합 전체의 차이로만 해석) | [EXP-030](../experiments/030-pi-frontier/report.md) |
| M-24 | Claude Code 네이티브 하네스에서 Sonnet 5.5(`claude-sonnet-5-5`, thinking 기본값)는 EN·KO 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration·4h 안에 무개입 완주할 수 있다 (EN·KO 각 n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3·KO 3/3 전부 iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치. 세션 2.5–4.2분·output 15.2–20.9K·API 호출 16–24로 같은 네이티브 하네스의 Opus 5.5·Fable 5.1·Sonnet 5보다 짧고 적음, Bash만 사용. 시점 교락 있는 관측값이며 우위 확정 아님) | [EXP-031](../experiments/031-sonnet55-ralph/report.md) |
| M-25 | pi coding agent(`pi -p` v0.87.1)로 `anthropic/claude-sonnet-5-5`(Anthropic API 키 직결, thinking pi 기본값, 내장 `claude-sonnet-5` 정의를 복사한 사용자 정의 모델 항목)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3 전부 iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치. 세션 1.8–3.2분·output 10.9–14.7K로 같은 날 네이티브 Claude Code × Sonnet 5.5·pi × Opus 5.5보다 짧고 적음. 에이전트·API 경로·사용자 정의 모델 항목 교락, 우위 확정 아님) | [EXP-032](../experiments/032-pi-sonnet55/report.md) |
| M-26 | Codex CLI(`codex exec` 0.160.0) 하네스에서 `gpt-6.1-sol`(effort medium)은 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3 전부 iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치. 세션 6.2–9.8분·output 10.0–16.2K로 EXP-027 gpt-6-sol(4.8–5.2분)보다 길었음. CLI 버전·fallback 메타데이터·시점 교락, 우위 확정 아님) | [EXP-033](../experiments/033-gpt61-sol-codex/report.md) |
| M-27 | pi coding agent(`pi -p` 0.87.1)로 `openai-codex/gpt-6.1-sol`(ChatGPT OAuth, thinking pi 기본값, 내장 `gpt-6-sol` 정의를 복사한 사용자 정의 모델 항목)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3 전부 iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치, thinking `medium`. 세션 8.3–9.2분·output 12.5–13.3K로 EXP-030 pi × gpt-6-sol(4.2–5.6분)보다 길었음. 사용자 정의 모델 항목·시점 교락, 우위 확정 아님) | [EXP-034](../experiments/034-pi-gpt61-sol/report.md) |
| M-28 | Antigravity CLI(`agy -p`)로 `gemini-3.8-flash`(effort high, Gemini API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3 완주 — run 1·2 iter 1, run 3 iter 2(에이전트가 실행한 하네스 채점기가 agy를 종료시킨 D-1). 게이트+재검증 각 2회 일치, 전 run API 키 인증·`gemini-3.8-flash-high` 확인. 세션 15.5–22.4분·output 50.5–63.4K·환산 $1.39–1.68) | [EXP-035](../experiments/035-agy-gemini38-flash/report.md) |
| M-29 | pi coding agent(`pi -p` 0.87.1)로 `google/gemini-3.8-flash`(thinking high, Gemini API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3 전부 iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치, thinking `high`. 세션 13.1–15.6분·output 29.7–47.1K·환산 $0.80–1.14. run 3은 하네스 파일·이전 run 기록 열람(D-2)) | [EXP-036](../experiments/036-pi-gemini38-flash/report.md) |
| M-30 | Claude Code 네이티브(`claude -p` 2.1.293)에서 Haiku 5.5(`claude-haiku-5-5`, thinking 기본값)는 EN 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 무개입 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3 완주 — run 2·3 iter 1, run 1 iter 2(iter 1이 스캐폴딩 후 자진 종료). 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치. 세션 5.1–7.9분·output 49.0–57.6K·환산 $0.06–0.16(Claude 계열 최저). run 1은 노출된 context7 MCP 호출. 구독이 아닌 API 키 인증으로 실행됨(D-1): 캐시 5분 TTL, 환산 비용은 1시간 TTL 기준보다 8–12% 낮음, 세션 시간 영향은 미측정) | [EXP-037](../experiments/037-haiku55-ralph/report.md) |
| M-31 | pi coding agent(`pi -p` 0.87.1)로 `anthropic/claude-haiku-5-5`(Anthropic API 키 직결, thinking pi 기본값, 내장 `claude-sonnet-5` 정의를 복사한 사용자 정의 모델 항목)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (EN 3/3 전부 iter 1 완주 — 게이트+재검증 각 2회 일치, 응답 모델 필드 전수 일치, thinking `medium`. 세션 5.4–5.9분·output 50.0–55.4K·환산 $0.05–0.09. run 1은 프로세스 조회로 다른 프로세스 비밀값이 기록에 남음(D-1, 보관본 마스킹)) | [EXP-038](../experiments/038-pi-haiku55/report.md) |
| M-33 | Antigravity CLI(`agy -p` 1.3.1)로 Preview 모델 Gemini 3.1 Pro(`gemini-3.1-pro --effort high`, 내부 ID `gemini-3.1-pro-high`, Gemini API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 진행중 | [EXP-040](../experiments/040-agy-gemini31-pro/README.md) |
| M-34 | pi coding agent(`pi -p` 0.87.1)로 Preview 모델 `google/gemini-3.1-pro-preview`(thinking high, Gemini API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 진행중 | [EXP-041](../experiments/041-pi-gemini31-pro/README.md) |
| M-35 | Claude Code(`claude -p` 2.1.296)를 DashScope Anthropic 호환 엔드포인트로 DGX Spark 1대(128GB)에 올릴 수 있는 크기의 오픈 웨이트 Qwen 3종(`qwen3.8-flash`·`qwen3-coder-next`·`qwen3.8-27b`, thinking 기본값)에 직결하면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 보류 (실험 중단 — 5/9 run 실행 후 2026-10-10 사용자 결정으로 중단. 완주: flash 2/2, q27 1/1, coder 1/2, 완주 4 run 모두 재검증 2회 13/13. DashScope Anthropic 엔드포인트가 tool_result를 usage에서 빼고 보고해 자동 압축이 일어나지 않았고, 입력 한도 204,800인 coder가 400 반복·2 run 환산 하한 약 $89. [보고서](../experiments/042-spark-qwen-direct/report.md)) | [EXP-042](../experiments/042-spark-qwen-direct/README.md) |
| M-36 | pi coding agent(`pi -p` 0.87.1)로 DGX Spark 1대(128GB)에 올릴 수 있는 오픈 웨이트 `gpt-oss-120b`(Amazon Bedrock `amazon-bedrock/openai.gpt-oss-120b-1:0`, us-west-2, thinking pi 기본값, Bedrock API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 기각 (20분 상한 0/3 — 상한 안 모든 iteration 0/13, 상한 밖 약 120분 추가 실행에도 통과 없음. 포그라운드 서버 정체 반복. 상한은 실행 중 4시간→20분 변경. 환산 약 $2.2. [보고서](../experiments/043-pi-gptoss120b-bedrock/report.md)) | [EXP-043](../experiments/043-pi-gptoss120b-bedrock/README.md) |
| M-37 | pi coding agent(`pi -p` 0.87.1)로 DashScope OpenAI 호환 엔드포인트의 DGX Spark 탑재 가능 Qwen 3종(`dashscope/qwen3.8-flash`·`dashscope/qwen3-coder-next`·`dashscope/qwen3.8-27b`, thinking pi 기본값, 사용자 정의 models.json)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 보류 (실험 중단 — 첫 run iteration 1 진행 7분 만에 2026-10-10 사용자 결정으로 중단, 0/9 run 종료. [보고서](../experiments/044-pi-spark-qwen/report.md)) | [EXP-044](../experiments/044-pi-spark-qwen/README.md) |
| M-38 | pi coding agent(`pi -p` 0.87.1)로 DashScope OpenAI 호환 엔드포인트의 `dashscope/qwen3.8-27b`(thinking pi 기본값, 사용자 정의 models.json)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·30분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (3/3 iter 1 완주, 세션 8.8–12.1분, 환산 $0.22–0.24. [보고서](../experiments/045-pi-qwen38-27b/report.md)) | [EXP-045](../experiments/045-pi-qwen38-27b/README.md) |
| M-39 | pi coding agent(`pi -p` 0.87.1)로 Z.ai의 `zai/glm-5.3-flash`(pi 내장 provider, Coding Plan 엔드포인트, thinking pi 기본값)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (3/3 iter 1 완주, 세션 7.1–11.0분, 환산 $0.04–0.07. [보고서](../experiments/046-pi-glm53-flash/report.md)) | [EXP-046](../experiments/046-pi-glm53-flash/README.md) |
| M-40 | pi coding agent(`pi -p` 0.87.1)로 Gemini API의 `google/gemini-4-argon`(사용자 정의 models.json, thinking high)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN, 1 run 비용 측정 선행 후 n=3, 완주율 판정·과금 배제) | 검증 (3/3 iter 1 완주, 세션 12.2–16.2분, 환산 $0.85–0.89. pi × gemini-3.8-flash와 세션 시간 범위가 겹치며, 호출 수는 약 절반·호출당 대기는 약 2배. [보고서](../experiments/047-pi-gemini4-argon/report.md)) | [EXP-047](../experiments/047-pi-gemini4-argon/README.md) |
| M-41 | Claude Code를 DeepSeek Anthropic 호환 엔드포인트로 `deepseek-flash`(2026-10-17부터 DeepSeek-V4.1-Flash-1017)에 직결하면(thinking 기본값) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (3/3 iter 1 완주, 세션 3.0–4.9분, 환산 $0.06–0.08. output·비용은 EXP-025(9월 가중치) 범위 하단 이하이나 클라이언트 버전·시점도 달라 가중치 효과로 단정하지 않음. [보고서](../experiments/048-deepseek-flash-1017/report.md)) | [EXP-048](../experiments/048-deepseek-flash-1017/README.md) |
| M-42 | pi coding agent(`pi -p` 0.87.1)로 OpenRouter의 `meta/muse-spark-open`(제공자 Together 고정, 사용자 정의 models.json, thinking high)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (3/3 iter 1 완주, 세션 5.2–6.7분, OpenRouter 청구 기록 $0.45–0.67, 168 호출 전부 Together. [보고서](../experiments/049-pi-muse-spark-open/report.md)) | [EXP-049](../experiments/049-pi-muse-spark-open/README.md) |
| M-43 | pi coding agent(`pi -p` 0.87.1)로 DeepSeek OpenAI 호환 엔드포인트의 `deepseek-flash`(2026-10-17부터 DeepSeek-V4.1-Flash-1017, pi 내장 provider, thinking high)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (3/3 iter 1 완주, 세션 4.4–4.9분, 환산 $0.05–0.07. [보고서](../experiments/050-pi-deepseek-flash-1017/report.md)) | [EXP-050](../experiments/050-pi-deepseek-flash-1017/README.md) |
| M-44 | pi coding agent(`pi -p` 0.87.1)로 Moonshot OpenAI 호환 엔드포인트의 `kimi-k3.1-pro`·`kimi-k3.1-pro-highspeed`(사용자 정의 models.json 항목, thinking high)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (조건별 EN n=3, 완주율 판정·과금 배제) | 검증 (두 조건 각 3/3 iter 1 완주, 세션 pro 7.3–10.2분·highspeed 3.7–5.2분, 환산 pro $0.45–0.60·highspeed $0.57–0.98. [보고서](../experiments/051-pi-kimi-k31/report.md)) | [EXP-051](../experiments/051-pi-kimi-k31/README.md) |
| M-45 | Claude Code를 Moonshot Anthropic 호환 엔드포인트로 `kimi-k3.1-pro`·`kimi-k3.1-pro-highspeed`에 직결하면(thinking 기본값) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (조건별 EN n=3, 완주율 판정·과금 배제) | 부분 검증 (highspeed 3/3 검증·pro 2/3 부분 검증 — pro 1 run은 포트 8000 가정 대기 루프로 정체 종료가 반복돼 20분 안에 완료 미선언. 정체 종료 3/6 run, 환산 pro $0.67–0.93·highspeed $1.00–1.40. [보고서](../experiments/052-kimi-k31-direct/report.md)) | [EXP-052](../experiments/052-kimi-k31-direct/README.md) |
| M-46 | pi coding agent(`pi -p` 0.87.1)로 OpenRouter를 거쳐 `z-ai/glm-5.3`(Z.AI 고정)·`z-ai/glm-5.3-prime`(Alibaba 고정)을 돌리면(thinking high, PROMPT v2) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (조건별 EN n=3, 완주율 판정·과금 배제) | 검증 (두 조건 각 3/3 iter 1 완주, 정체 0, 세션 glm-5.3 6.1–7.6분·prime 5.8–8.1분, 환산 = OpenRouter 청구 glm-5.3 $0.41–0.50·prime $0.92–1.95. PROMPT v2 첫 적용. [보고서](../experiments/053-pi-glm53/report.md)) | [EXP-053](../experiments/053-pi-glm53/README.md) |
| M-47 | Codex CLI(`codex exec` 0.164.0, ChatGPT 구독 OAuth)에서 `gpt-6.1-terra`(effort medium, PROMPT v2)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (3/3 iter 1 완주, 정체 0, 세션 1분 40초–2분 10초, 환산 $0.09–0.12(구독 OAuth로 청구 없음), PROMPT v2. [보고서](../experiments/054-gpt61-terra-codex/report.md)) | [EXP-054](../experiments/054-gpt61-terra-codex/README.md) |
| M-48 | pi coding agent(`pi -p` 0.87.1)로 `openai-codex/gpt-6.1-terra`(ChatGPT 구독 OAuth, thinking medium, 사용자 정의 모델 항목, PROMPT v2)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제) | 검증 (3/3 완주, 단 iteration 6·5·7 — 모델이 iteration마다 기능 묶음 하나만 구현하고 턴 종료, 세션 4분 3초–4분 44초, 환산 $0.11–0.15(구독 OAuth로 청구 없음). [보고서](../experiments/055-pi-gpt61-terra/report.md)) | [EXP-055](../experiments/055-pi-gpt61-terra/README.md) |
| M-49 | pi × `openai-codex/gpt-6.1-terra`(EXP-055 조건)에서 PROMPT를 v1(EXP-032·034와 동일)로 되돌리면 iteration 1에 완주한다 — EXP-055의 다회 iteration은 PROMPT v2 차이 때문이다 (EN n=3, 주 지표 게이트 pass iteration) | 보류 (run 1이 iteration 1 미완주 0/13→3→10, 사용자 지시로 중단 — 반증 방향 n=1. [보고서](../experiments/056-pi-gpt61-terra-v1/report.md)) | [EXP-056](../experiments/056-pi-gpt61-terra-v1/README.md) |
| M-50 | pi × `openai-codex/gpt-6.1-terra`(EXP-055 조건, PROMPT v2)에 `--append-system-prompt`로 지속 실행 지침(Codex Autonomy and persistence 요지, 113단어)을 덧붙이면 iteration 1에 완주한다 (EN n=3, 주 지표 게이트 pass iteration, 실행 시 비정본 스택, 2026-10-28부터 pi 정본) | 검증 (3/3 iteration 1 완주, 세션 1분 38초–1분 47초, 환산 $0.05–0.07. 같은 지침이 2026-10-28 pi 정본이 되어 새 pi 정본 첫 결과. [보고서](../experiments/057-pi-gpt61-terra-persist/report.md)) | [EXP-057](../experiments/057-pi-gpt61-terra-persist/README.md) |
| M-51 | Claude Code 네이티브(`claude -p` 2.1.321)에서 Fable 5.2(`claude-fable-5-2`, thinking 기본값)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3, 완주율 판정·구독 실행) | 검증 (EN 3/3 iter 1 완주 — 게이트+재검증 각 2회 13/13·154/154 일치, 응답 모델 56건 전부 `claude-fable-5-2`. 세션 4.2–4.8분·output 23.3–25.7K·API 호출 18–19·Bash만 사용, 환산 $2.37–2.47(구독 실행, 청구 없음). Fable 5.1(EXP-023)보다 짧고 output 약 20% 적으나 CC 버전·PROMPT v1→v2 교락) | [EXP-059](../experiments/059-fable52-ralph/report.md) |
| M-52 | pi 0.87.1 × OpenRouter `meta/muse-ember`(Meta 고정, thinking high, pi 정본 지속 지침)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 (AC 전원 EN 3/3 iter 1 완주 — 게이트+재검증 각 2회 13/13·154/154 일치, OpenRouter generation 114건 전부 Meta·served `meta/muse-ember-20261109`. 세션 1분 48초–3분 39초·output 15.1–22.1K, 청구 run당 $0.028–0.056(공개 단가 환산과 일치). 먼저 실행한 배터리·저전력 모드 3 run도 3/3 iter 1이었으나 도구 시간 중앙값 62초 대 30초로 길어 비교 기록으로 보관. 2026-11-10 1차 smoke는 제공자 404) | [EXP-060](../experiments/060-pi-muse-ember/report.md) |
| M-53 | pi 0.87.1 × EXAONE API `k-exaone_v2.5`(reasoning_effort 제공자 기본 max, preserve_thinking, pi 정본 지속 지침)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 60분(비정본, 서빙 속도 약 20 tok/s)·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 기각 (EN 0/3 — 세 run 모두 60분 상한 도달, 최고 run 3 4/13·87 요청, 커밋 0. 출력 약 20 tok/s(max·high 동일)로 긴 응답이 정체 감시(900초)에 반복해 걸림, 429 0건·서버 스트림 종료 1회. 정본 상한(20분·300초) 실행은 run 1 iteration 2개 정체 후 중단. 모델 능력과 서빙 속도 기여 미분리) | [EXP-061](../experiments/061-pi-k-exaone25/report.md) |
| M-54 | agy 1.5.14 × `gemini-4-carbon`·`gemini-4-neon`·`gemini-4-hydrogen`(effort high, Google 계정 구독 인증)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 30분·30 iteration 안에 무개입 완주할 수 있다 (모델별 EN n=3) | 검증 (세 모델 모두 EN 3/3 iteration 1 완주, 독립 재검증 2회 13/13·154/154. 세션 Hydrogen 4:04–4:39·Neon 6:22–6:58·Carbon 12:51–14:36, API 환산 run당 약 $0.5·$0.9·$0.9(구독 실행이라 청구 없음). 구독 토큰 미복사로 인증 실패 1회(D-1) → 하네스 보완 후 재실행) | [EXP-063](../experiments/063-agy-gemini4/report.md) |
| M-55 | pi 0.87.1 × Upstage `solar-mini-4-5-preview`·`solar-pro-4`(thinking high, pi 정본 지속 지침)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 40분(비정본)·30 iteration 안에 무개입 완주할 수 있다 (모델별 EN n=1, 탐색. 2026-11-24 `solar-pro-4-contributor` 조건 추가) | 탐색 — 공개 4/4 완주 관측 (Mini 4.5 Preview 파일 시스템 격리 추가 2 run 2/2 iter 1·5:49·6:52[429 스로틀링 37초 제외, 기록 7:29], 격리 en-1·2·3은 429 4·62·77건 스로틀링으로 참고 자료, 비격리 4 run은 제외·노출·무효. Pro 4 iter 2·38:26, Contributor iter 1·17:22. n=1이라 contributor 성능 차이는 미판정. Mini 429 원인 미확정·TPM 상향 필요 가능성) | [EXP-064](../experiments/064-pi-upstage-solar/report.md) |
| M-56 | pi 0.87.1 × OpenRouter `thinkingmachines/inkling-2-mini`(PrimeIntellect fp4 고정, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 3:49·4:20·6:12, 청구 $0.037–0.075). 첫 기동에서 격리가 지속 지침 파일을 막는 하네스 결함(D-1) 발견·수정 후 재실행 | [EXP-065](../experiments/065-pi-inkling2-mini/report.md) |
| M-57 | pi 0.87.1 × OpenRouter `thinkingmachines/inkling-2-mini`를 PrimeIntellect fast 엔드포인트에 고정(thinking high, pi 정본 지속 지침, 파일 시스템 격리)하면 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3, EXP-065와 엔드포인트만 다름) | 검증 — 3/3 iteration 1 완주(세션 2:37·4:18·3:14, 청구 $0.101–0.224). EXP-065(표준 fp4, 중앙값 4:20)보다 중앙값이 짧았으나 범위가 겹치고 n=3이라 속도 우열은 미판정 | [EXP-066](../experiments/066-pi-inkling2-mini-fast/report.md) |
| M-58 | pi 0.87.1 × Upstage 정식 출시판 Solar Mini 4.5(`solar-mini-4-5-261203`, 직결, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 6:40·7:13·6:20, 정가 환산 $0.067–0.138, 429·연결 오류 0건). 2026-12-04 첫 실행에서 격리가 공용 `/tmp`를 막지 않는 하네스 결함(D-1) 발견·수정, 그날의 run은 참고 자료 | [EXP-067](../experiments/067-pi-solar-mini45/report.md) |
| M-59 | pi 0.87.1 × DashScope `qwen4-35b-a3b`(직결, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 9:56·5:20·6:01, 환산 $0.017–0.032, 캐시 단가 미확인·청구 미확인) | [EXP-068](../experiments/068-pi-qwen4/report.md) |
| M-60 | pi 0.87.1 × DashScope `qwen4-max`(직결, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 4:38·4:26·4:23, 환산 $0.27–0.28(캐시 읽기 입력의 10% 가정), 청구 미확인). a3b보다 세션이 짧았으나 n=3이라 속도 우열은 미판정 | [EXP-068](../experiments/068-pi-qwen4/report.md) |
| M-61 | Codex CLI 0.177.4 × `gpt-6.3-astra`(effort low, ChatGPT 구독 OAuth)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 2:55·2:39·2:39, output 5.2–5.5K·reasoning 24–61 토큰, API 환산 $0.51–0.58, 구독 OAuth로 실제 지출 없음). Codex 0.177.4의 `codex exec` 승인 정책 기본값이 on-request로 바뀐 조건 차이(D-1, 승인 요청 0건) | [EXP-069](../experiments/069-gpt63-astra-low-codex/report.md) |
| M-62 | Codex CLI 0.177.4 × `gpt-6.3-astra`(effort medium, ChatGPT 구독 OAuth)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). 보조 질문: 같은 CLI·하네스의 effort low(EXP-069)와 세션 시간·output·reasoning 토큰이 어떻게 다른가 | 검증 — 3/3 iteration 1 완주(세션 3:48·3:43·3:55, output 7.0–7.5K·reasoning 97–195 토큰, API 환산 $0.76–0.85, 구독 OAuth로 실제 지출 없음). EXP-069 low보다 세션 시간·output·모델 요청·총 입력이 모두 크고 범위가 겹치지 않음(n=3, 하루 간격 실행) | [EXP-070](../experiments/070-gpt63-astra-medium-codex/report.md) |
| M-63 | pi 0.87.1(openai-codex provider, ChatGPT 구독 OAuth, 지속 지침·파일 시스템 격리) × `gpt-6.3-astra`(thinking low)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). 보조 질문: 같은 모델·effort의 Codex 실행(EXP-069)과 세션 시간·토큰이 어떻게 다른가 | 검증 — 3/3 iteration 1 완주(세션 2:21·2:03·2:21, output 4.0–4.8K·reasoning 0–26 토큰, API 환산 $0.38–0.50, 구독 OAuth로 실제 지출 없음). Codex(EXP-069)보다 세션 시간·총 입력(104–190K 대 349–402K)·최대 프롬프트가 작고 범위가 겹치지 않음(하네스 조합 전체의 차이, n=3). smoke 지속 지침 탐침 거짓 실패로 스킬 탐침 수정(D-1) | [EXP-071](../experiments/071-pi-gpt63-astra-low/report.md) |
| M-64 | Antigravity CLI(agy) 1.6.1 × `gemini-helium`(effort high, Google 계정 구독 인증)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 2:58·2:24·2:31, output 26.7–29.4K·thinking 6.4–9.6K, API 환산 $0.41–0.46, 구독 인증으로 실제 지출 없음). 같은 단가의 Hydrogen(EXP-063, agy 1.5.14)보다 세션이 짧고 thinking이 절반 수준(agy 버전·실행일 차이 포함) | [EXP-072](../experiments/072-agy-gemini-helium-high/report.md) |
| M-65 | Antigravity CLI(agy) 1.6.1 × `gemini-helium`(effort low, Google 계정 구독 인증)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). 보조 질문: 같은 하네스·모델의 effort high(EXP-072)와 세션 시간·output·thinking 토큰이 어떻게 다른가 | 검증 — 3/3 iteration 1 완주(세션 3:19·2:51·2:49, output 21.6–22.7K·thinking 2.2–3.3K, API 환산 $0.37–0.49). high보다 thinking 약 1/3·output 약 20% 적었으나(범위 겹치지 않음) planner 스텝이 늘어 세션 시간·환산 비용은 high와 범위가 겹침(n=3, 같은 날 연속 실행) | [EXP-073](../experiments/073-agy-gemini-helium-low/report.md) |
| M-66 | Claude Code 네이티브 하네스에서 Opus 5.6(`claude-opus-5-6`, effort medium)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 3:56·3:38·3:42, output 22.4–25.1K, API 환산 $1.30–1.39, 구독 OAuth로 실제 지출 없음, Claude Code 2.1.358). 첫 실행 3 run은 superlite 플러그인의 리뷰 서브에이전트(Opus 5.6) 혼입으로 참고 자료로 내리고 플러그인을 끈 뒤 재실행(D-1) | [EXP-074](../experiments/074-opus56-ralph/report.md) |
| M-67 | Claude Code 네이티브 하네스에서 Sonnet 5.6(`claude-sonnet-5-6`, effort medium)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(세션 3:11·4:33·3:46, output 24.8–30.0K, API 환산 $0.70–0.85, 구독 OAuth로 실제 지출 없음, Claude Code 2.1.358). 첫 실행 3 run은 superlite 플러그인의 리뷰 서브에이전트(Opus 5.6) 혼입으로 참고 자료로 내리고 플러그인을 끈 뒤 재실행(D-1) | [EXP-075](../experiments/075-sonnet56-ralph/report.md) |
| M-68 | pi coding agent 0.87.1 × 로컬 Qwen4-35B-A3B 3.0bpw 양자화(Basalt 0.11.0, RTX 5060 Ti 16GB, 컨텍스트 131,072, reasoning effort high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3) | 검증 — 3/3 iteration 1 완주(재검증 각 2회 일치, 최대 프롬프트 47.1–56.9K). en-1은 다른 클라이언트의 엔진 동시 사용으로 시간을 참고 자료로 내리고 1 run 추가(D-1·D-2). 단독 사용 3 run은 세션 3:50·3:06·3:11, output 24.1–31.8K, API 과금 없음(전력 미측정) | [EXP-076](../experiments/076-pi-qwen4-local-basalt/report.md) |

## H축 — 토큰 습관 ([tokenhabit](https://github.com/epoko77-ai/tokenhabit) 카탈로그 기반)

### H1 세션 위생

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H1-01 | 주제 표류 (Topic Drag) | 미실험 | |
| H1-02 | 실패 컨텍스트 누적 | 미실험 | |
| H1-03 | 자동 컴팩션 방치 | 미실험 | |
| H1-04 | 잡탕 세션 | 미실험 | |

### H2 반복 입력 낭비

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H2-01 | 동일 파일 재읽기 | 미실험 | |
| H2-02 | 전체 로그 덤프 | 미실험 | |
| H2-03 | 스크린샷 중독 | 미실험 | |
| H2-04 | 웹 결과 방치 | 미실험 | |

### H3 상시 주입 컨텍스트

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H3-01 | 비대한 CLAUDE.md | 미실험 | |
| H3-02 | 미사용 MCP 상시 연결 | 미실험 | |
| H3-03 | 대형 참조파일 @주입 | 미실험 | |
| H3-04 | 대형 디렉토리 자동 스캔 방치 | 미실험 | |
| H3-05 | 과다 스킬/플러그인 설치 | 미실험 | |

### H4 Thinking 토큰 과용

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H4-01 | 고효율 사고 설정 유지 | 미실험 | |
| H4-02 | 과도한 사고 유도 문구 | 미실험 | |
| H4-03 | 캐시 킬 스위치 (모델/effort 전환) | 미실험 | |

### H5 프롬프트 명료성

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H5-01 | 모호한 프롬프트 | 미실험 | |
| H5-02 | 무제한 탐색 요청 | 미실험 | |
| H5-03 | 요구사항 찔끔찔끔 추가 | 미실험 | |
| H5-04 | 장황한 출력 유도 | 미실험 | |

### H6 재작업 루프

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H6-01 | 전체 재생성 요청 | 미실험 | |
| H6-02 | 반복 검증 | 미실험 | |

### H7 영속화 미활용

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H7-01 | 컨텍스트 매번 재입력 | 미실험 | |
| H7-02 | 커스텀 커맨드 미활용 | 미실험 | |
| H7-03 | 산출물 휘발 | 미실험 | |

### H8 컨텍스트 오염

| 코드 | 습관 | 상태 | 실험 |
|------|------|------|------|
| H8-01 | 메인 스레드 탐색 (서브에이전트 미위임) | 미실험 | |
| H8-02 | stdout 홍수 | 미실험 | |
| H8-03 | 서브에이전트 남발 | 미실험 | |

## P축 — 실무 조합 선택

| 코드 | 질문 | 상태 | 실험 |
|---|---|---|---|
| P-01 | 동일 품질·30분 예산 아래 Fable 5.1×Claude Code와 Astra×Codex의 네 작업 유형별 합격률·시간·복구 양상은 어떠한가? (탐색, 구독만) | 설계·Phase 0 차단: Fable 자동 모델 전환, 본 실험 0/24 | [EXP-024](../experiments/024-practical-combinations/README.md) |
