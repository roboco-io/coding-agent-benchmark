# Vibecoding Token Experiments

🌐 [English](README.md) · **한국어** · [日本語](README.ja.md) · [中文](README.zh-CN.md)

이 프로젝트는 **Ralph loop를 사용하는 모델·하네스 조합의 백엔드 구현 성능**을 비교한다. 목표는 작업별 품질·예산 조건에 맞는 실무 조합 선택이다. 초기 Ralph 대 Plan-then-execute 실험은 연구 이력으로 보존한다.

## 실험 방법론

- 평가 단위: **모델 × 하네스 × 추론 설정 × 제공자·연결 환경**. Claude Code와 Codex를 포함하며 조합 차이를 모델 단독 효과로 단정하지 않는다.
- 기본 과제: [RealWorld 백엔드](tasks/realworld-backend/). 신규 구현에 이어 기존 코드의 버그 수정·기능 추가·DB 마이그레이션을 평가할 계획이다.
- 주 지표: **예산 내 합격률·실패 포함 비용·시간·사람 개입량**. 토큰은 진단용이며 청구 비용과 구분한다.
- 기준: [실험 품질 규칙](docs/experiment-quality-rules.md), [정정 기록](docs/2026-09-21-corrections.md), [ROADMAP](ROADMAP.md).
- 다음 파일럿: Claude Code + Fable 5.1 대 Codex + Astra. [설계](experiments/024-practical-combinations/README.md).

## 연구 축

현재 우선순위는 모델·하네스 조합과 작업 유형별 성능이다. 전략(S)·토큰 습관(H)·언어(L)는 후속 진단 축이며 [가설 카탈로그](hypotheses/catalog.md)에 이력을 보관한다.

## 실험 결과

> 아래 표와 실험별 요약은 [`scripts/update_readme_results.py`](scripts/update_readme_results.py)가 각 실험의 `report.md`에서 자동 생성한다(영·일·중 README는 [`scripts/readme_i18n.json`](scripts/readme_i18n.json)의 번역을 사용). 실험이 끝나 `report.md`가 커밋될 때 pre-commit 훅이 자동 실행한다 (수동 실행: `python3 scripts/update_readme_results.py`).

**📊 라이브 대시보드**: [랄프 루프 모델별 완주 비교](https://roboco.io/coding-agent-benchmark/) — 최신 실험 반영: EXP-076 (2026-12-26)

**🔤 자매 리포 — 언어 비교**: [language-benchmark](https://github.com/roboco-io/language-benchmark) ([대시보드](https://roboco.io/language-benchmark/))는 모델·하네스를 고정하고 같은 RealWorld 백엔드를 구현 언어(TypeScript, Python, Go, Rust, C++)별로 비교한다.

**💬 이의 제기·벤치마크 의뢰**: 결과(판정·측정값·비용·실험 조건)에 이의가 있으면 [결과 이의 제기](https://github.com/roboco-io/coding-agent-benchmark/issues/new?template=result-dispute.yml) 이슈에 실험 번호와 근거를 적어 주세요. 새 모델이나 에이전트의 측정을 원하면 [벤치마크 의뢰](https://github.com/roboco-io/coding-agent-benchmark/issues/new?template=benchmark-request.yml) 이슈를 남겨 주세요.

> 외부 대시보드는 2026-09-21 계측 정정 미반영. 수치 판단에는 아래 보고서와 정정 기록을 사용한다.

<!-- RESULTS:BEGIN -->
<!-- 이 블록은 scripts/update_readme_results.py가 experiments/*/report.md에서 자동 생성한다. 직접 수정 금지. -->

| 실험 | 가설 | 판정 | 클라이언트 |
|------|------|------|------|
| [EXP-001](experiments/001-ralph-vs-plan-then-execute/report.md) Ralph loop vs Plan-then-execute | S-01: Plan-then-execute가 Ralph loop보다 동일 과제에서 토큰을 적게 쓴다 | **기각 (관측 범위 한정)** | Claude Code 2.1.215 |
| [EXP-002](experiments/002-korean-vs-english/report.md) 한국어 vs 영어 파이프라인 토큰 비교 | L-01: 전 파이프라인 영어 진행이 한국어 대비 토큰 대리지표 토큰을 유의미하게 줄인다 | **보류** | Claude Code 2.1.216 |
| [EXP-003](experiments/003-pte-skills/report.md) PTE + 스킬식 점진 공개 | S-02: 컨텍스트를 스킬 공식 권고(문서 200줄 이하, 스킬로 필요한 것만 로드)로 구조화하면 EXP-001 PTE 대비 토큰 대리지표 30% 이상 감소 | **기준 미달 (정정)** | Claude Code 2.1.216 |
| [EXP-004](experiments/004-ralph-skills/report.md) Ralph loop + 스킬 구조 | S-03: 단일 세션 ralph에 도메인 계약 스킬을 제공하면 토큰 대리지표이 감소한다 | **보류** | Claude Code 2.1.216 |
| [EXP-005](experiments/005-solar-pro3-backend/report.md) Claude Code × Upstage Solar Pro 3 백엔드 | M-01: Claude Code의 백엔드를 Solar Pro 3로 교체하면 동일 과제(RealWorld 백엔드)를 무개입 완주할 수 있고, 완주 시 총비용이 Opus 대비 유의미하게 낮다. | **보류** | Claude Code 2.1.220 + claude-code-router 1.0.73 |
| [EXP-006](experiments/006-solar-open2-backend/report.md) Claude Code × Upstage Solar Open 2 백엔드 | M-02: Claude Code의 백엔드를 Solar Open 2로 교체하면 동일 과제(RealWorld 백엔드)를 무개입 완주할 수 있고, 완주 시 총비용이 Opus 대비 유의미하게 낮다. | **보류** | Claude Code 2.1.220 (claude-code-router 1.0.73: open2-1 only) |
| [EXP-007](experiments/007-solar-open2-autopsy/report.md) Solar Open 2 미완주 원인 부검 | M-03: EXP-006(Solar Open 2) 미완주는 수렴 속도 단일 병목이 아니라 복수 실패 요인(모델 행동 결함 · 실험 환경 오염 · 계측 왜곡)의 중첩이다. | **검증** | 해당 없음 (EXP-006 세션 사후 분석) |
| [EXP-008](experiments/008-solar-open2-clean-run/report.md) Solar Open 2 무오염 클린 run — 완주 검증 | M-04: 오염 제거(격리 설정)·무교란·상한 30 iter 조건에서 solar-open2는 랄프 루프로 RealWorld 백엔드(Hurl 154/154)를 무개입 완주할 수 있다 (과금 배제, 완주 여부 단일 판정). | **검증** | Claude Code 2.1.220 |
| [EXP-009](experiments/009-opus5-ralph-en/report.md) Opus 5 랄프 루프 (EXP-002 en 조건, n=3) | M-05: Opus 5는 EXP-002 en 조건의 랄프 루프에서 단일 세션 완주를 재현하고, Opus 4.x 기준선(en 6–7분·API 38–54회) 대비 동등 이상의 효율을 보인다. | **부분 검증 (n=3)** | Claude Code 2.1.220 |
| [EXP-010](experiments/010-opus48-vs-opus5/report.md) Opus 4.8 vs Opus 5 순수 A/B (동일 시점, 각 n=3) | M-06: 완전 동일 조건에서 Opus 5의 산출량 확대 프로파일(output·커밋 ↑)이 Opus 4.8 대비 재현되고 양 모델 모두 단일 세션 완주를 유지한다. | **검증** | Claude Code 2.1.220 |
| [EXP-011](experiments/011-codex-gpt56-sol/report.md) Codex CLI × gpt-5.6-sol 리얼월드 백엔드 완주 검증 | M-07: Codex CLI(`codex exec`) 하네스에서 gpt-5.6-sol(effort medium)은 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다. | **검증** | Codex CLI 0.144.0 |
| [EXP-012](experiments/012-ccr-gpt56-sol/report.md) Claude Code × gpt-5.6-sol 백엔드(ccr) 리얼월드 백엔드 완주 검증 | M-08: Claude Code 백엔드를 ccr로 gpt-5.6-sol에 연결하면(reasoning effort medium) 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다. | **검증** | Claude Code 2.1.220 + claude-code-router 1.0.73 |
| [EXP-013](experiments/013-qwen38max-direct/report.md) Claude Code × qwen3.8-max 직결(ANTHROPIC_BASE_URL) 리얼월드 백엔드 완주 검증 | M-09: Claude Code를 DashScope Anthropic 호환 엔드포인트로 qwen3.8-max에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다. | **검증** | Claude Code 2.1.220 |
| [EXP-014](experiments/014-kimi-k3-direct/report.md) Claude Code × kimi-k3 직결(ANTHROPIC_BASE_URL) 리얼월드 백엔드 완주 검증 | M-10: Claude Code를 Moonshot Anthropic 호환 엔드포인트로 kimi-k3에 직결하면(thinking 기본값) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다. | **검증** | Claude Code 2.1.220 |
| [EXP-015](experiments/015-solar-open2-direct/report.md) Claude Code × solar-open2 직결(ANTHROPIC_BASE_URL) 리얼월드 백엔드 완주 검증 | M-11: Claude Code를 Upstage Anthropic 호환 엔드포인트로 solar-open2에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다. | **검증** | Claude Code 2.1.220 |
| [EXP-016](experiments/016-n3-replication/report.md) n=1 완주 조건 3종의 재현성 확충 (각 n=3) | M-12: EXP-011/013/014 세 조건(Codex CLI × gpt-5.6-sol, qwen3.8-max 직결, kimi-k3 직결)의 무개입 완주는 재현된다: 각 조건 추가 2 run(총 n=3)이 모두 상한 30 iteration 안에 게이트+독립 재검증 일치로 완주한다. | **검증** | Claude Code 2.1.220 (kimi, qwen), Codex CLI 0.144.0 (sol) |
| [EXP-017](experiments/017-ko-condition/report.md) qwen3.8-max·kimi-k3 한국어 조건 랄프 루프 완주 검증 (각 n=3) | L-02: qwen3.8-max·kimi-k3(직결, thinking 기본값)는 한국어 정본 프롬프트(전 산출물 한국어 지시 포함) 조건에서도 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다. | **검증** | Claude Code 2.1.221 |
| [EXP-018](experiments/018-solar-n3-replication/report.md) solar-open2 직결 재현성 확충 — 제공자 엔드포인트 회수로 재현 불가 | M-13: EXP-015의 solar-open2 직결 무개입 완주는 재현된다: 추가 2 run(총 n=3) 전부 30 iteration 안에 게이트(measure v4)+재검증 완주할 수 있다. | **보류** | Claude Code 2.1.222 |
| [EXP-019](experiments/019-ko-native-codex/report.md) 네이티브 Opus 4.8·Opus 5·Codex×gpt-5.6-sol 한국어 조건 완주 검증 (각 n=3) | L-03: 네이티브 Opus 4.8·Opus 5(Claude Code)와 gpt-5.6-sol(Codex CLI)은 한국어 정본 프롬프트(전 산출물 한국어 지시 포함) 조건에서도 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 iteration 안에 무개입 완주할 수 있다. | **검증** | Codex CLI 0.144.0 (solko), Claude Code 미기록 (Opus runs) |
| [EXP-020](experiments/020-solar-pro4-direct/report.md) Claude Code × solar-pro4 직결 완주 검증 (n=3) | M-14: Claude Code를 Upstage Anthropic 호환 엔드포인트로 solar-pro4에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다 (n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.235 |
| [EXP-021](experiments/021-gpt6-astra-codex/report.md) Codex CLI × gpt-6-astra 랄프 루프 완주 검증 (n=3) | M-15: Codex CLI(`codex exec`) 하네스에서 gpt-6-astra(effort medium)는 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration 안에 무개입 완주할 수 있다 (n=3, 완주율 판정·과금 배제). | **검증** | Codex CLI 0.153.4 |
| [EXP-023](experiments/023-fable51-ralph/report.md) Claude Code × Fable 5.1 네이티브 랄프 루프 완주 검증 (n=3) | M-17: Claude Code 네이티브 하네스에서 Fable 5.1(`claude-fable-5-1`, thinking 기본값)은 EN 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration 안에 무개입 완주할 수 있다 (n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.273 |
| [EXP-025](experiments/025-deepseek-direct/report.md) Claude Code × DeepSeek V4.1-Flash·V4-Pro 직결 랄프 루프 완주 검증 (EN·KO 각 n=3) | M-18: Claude Code를 DeepSeek Anthropic 호환 엔드포인트로 `deepseek-flash`(DeepSeek-V4.1-Flash)·`deepseek-v4-pro`(DeepSeek-V4-Pro-0813)에 직결하면(thinking 기본값) 격리·무교란 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4시간 안에 무개입 완주할 수 있다 (EN·KO 정본 각 n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.278 |
| [EXP-026](experiments/026-opus55-ralph/report.md) Claude Code × Opus 5.5 네이티브 랄프 루프 완주 검증 (EN·KO 각 n=3) | M-19: Claude Code 네이티브 하네스에서 Opus 5.5(`claude-opus-5-5`, thinking 기본값)는 EN 정본·KO 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration·4시간 안에 무개입 완주할 수 있다 (EN·KO 각 n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.280 |
| [EXP-027](experiments/027-gpt6-sol-luna-codex/report.md) Codex CLI × gpt-6-sol·gpt-6-luna 랄프 루프 완주 검증 (각 n=3) | M-20: Codex CLI(`codex exec`) 하네스에서 gpt-6-sol·gpt-6-luna(effort medium)는 각각 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter·4h 안에 완주할 수 있다 (각 n=3). | **검증** | Codex CLI 0.155.1 (sol-1, sol-2, luna-1), 0.156.1 (sol-3, luna-2, luna-3) |
| [EXP-028](experiments/028-sonnet5-ralph/report.md) Claude Code × Sonnet 5 네이티브 랄프 루프 완주 검증 (EN·KO 각 n=3) | M-21: Claude Code 네이티브 하네스에서 Sonnet 5(`claude-sonnet-5`, thinking 기본값)는 EN·KO 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration·4h 안에 무개입 완주할 수 있다 (EN·KO 각 n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.281 |
| [EXP-029](experiments/029-pi-openweight/report.md) pi coding agent × kimi-k3·qwen3.8-max·deepseek-flash 랄프 루프 완주 검증 (EN 각 n=3) | M-22: pi coding agent(`pi -p` v0.87.1)를 제공자 OpenAI 호환 엔드포인트에 직결해 `kimi-k3`·`qwen3.8-max`·`deepseek-flash`(thinking pi 기본값)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter·4h 안에 완주할 수 있다 (EN 각 n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-030](experiments/030-pi-frontier/report.md) pi coding agent × Opus 5.5·gpt-6-sol 랄프 루프 완주 검증 (EN 각 n=3) | M-23: pi coding agent(`pi -p` v0.87.1)로 `anthropic/claude-opus-5-5`(Anthropic API 키 직결)·`openai-codex/gpt-6-sol`(ChatGPT OAuth)을 돌리면(thinking pi 기본값) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iter·4h 안에 완주할 수 있다 (EN 각 n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-031](experiments/031-sonnet55-ralph/report.md) Claude Code × Sonnet 5.5 네이티브 랄프 루프 완주 검증 (EN·KO 각 n=3) | M-24: Claude Code 네이티브 하네스에서 Sonnet 5.5(`claude-sonnet-5-5`, thinking 기본값)는 EN·KO 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 10 iteration·4h 안에 무개입 완주할 수 있다 (EN·KO 각 n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.284 |
| [EXP-032](experiments/032-pi-sonnet55/report.md) pi coding agent × Sonnet 5.5 완주 검증 (EN n=3) | M-25: pi coding agent(`pi -p` v0.87.1)로 `anthropic/claude-sonnet-5-5`(Anthropic API 키 직결, thinking pi 기본값, 내장 `claude-sonnet-5` 정의를 복사한 사용자 정의 모델 항목)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-033](experiments/033-gpt61-sol-codex/report.md) Codex CLI × gpt-6.1-sol 랄프 루프 완주 검증 (EN n=3) | M-26: Codex CLI(`codex exec` 0.160.0) 하네스에서 `gpt-6.1-sol`(effort medium)은 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3). | **검증** | Codex CLI 0.160.0 |
| [EXP-034](experiments/034-pi-gpt61-sol/report.md) pi coding agent × gpt-6.1-sol 랄프 루프 완주 검증 (EN n=3) | M-27: pi coding agent(`pi -p` 0.87.1)로 `openai-codex/gpt-6.1-sol`(ChatGPT OAuth, thinking pi 기본값, 사용자 정의 모델 항목)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-035](experiments/035-agy-gemini38-flash/report.md) Antigravity CLI × gemini-3.8-flash 랄프 루프 완주 검증 (EN n=3) | M-28: Antigravity CLI(`agy -p`)로 `gemini-3.8-flash`(effort high, Gemini API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3). | **검증** | Antigravity CLI (agy) 1.3.1 |
| [EXP-036](experiments/036-pi-gemini38-flash/report.md) pi coding agent × gemini-3.8-flash 랄프 루프 완주 검증 (EN n=3) | M-29: pi coding agent(`pi -p` 0.87.1)로 `google/gemini-3.8-flash`(thinking high, Gemini API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-037](experiments/037-haiku55-ralph/report.md) Claude Code × Haiku 5.5 네이티브 랄프 루프 완주 검증 (EN n=3) | M-30: Claude Code 네이티브 하네스에서 Haiku 5.5(`claude-haiku-5-5`, thinking 기본값)는 EN 정본 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 무개입 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.293 |
| [EXP-038](experiments/038-pi-haiku55/report.md) pi coding agent × Haiku 5.5 완주 검증 (EN n=3) | M-31: pi coding agent(`pi -p` 0.87.1)로 `anthropic/claude-haiku-5-5`(Anthropic API 키 직결, thinking pi 기본값, 내장 `claude-sonnet-5` 정의를 복사한 사용자 정의 모델 항목)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4h 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-042](experiments/042-spark-qwen-direct/report.md) Claude Code × DGX Spark 탑재 가능 Qwen 3종 직결 (중단) | M-35: Claude Code(`claude -p` 2.1.296)를 DashScope Anthropic 호환 엔드포인트로 DGX Spark 1대(128GB)에 올릴 수 있는 크기의 오픈 웨이트 Qwen 3종(`qwen3.8-flash`·`qwen3-coder-next`·`qwen3.8-27b`, thinking 기본값)에 직결하면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·4시간 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **보류(실험 중단)** | Claude Code 2.1.296 |
| [EXP-043](experiments/043-pi-gptoss120b-bedrock/report.md) pi × gpt-oss-120b (Amazon Bedrock) 랄프 루프 완주 검증 (EN n=3) | M-36: pi coding agent(`pi -p` 0.87.1)로 DGX Spark 1대(128GB)에 올릴 수 있는 오픈 웨이트 `gpt-oss-120b`(Amazon Bedrock `amazon-bedrock/openai.gpt-oss-120b-1:0`, us-west-2, thinking pi 기본값, Bedrock API 키)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분(실행 중 4시간에서 변경, D-1·D-2) 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **기각** | pi 0.87.1 |
| [EXP-044](experiments/044-pi-spark-qwen/report.md) pi × DGX Spark 탑재 가능 Qwen 3종 (중단) | M-37: pi coding agent(`pi -p` 0.87.1)로 DashScope OpenAI 호환 엔드포인트의 Qwen 3종(`dashscope/qwen3.8-flash`·`dashscope/qwen3-coder-next`·`dashscope/qwen3.8-27b`, thinking pi 기본값, 사용자 정의 `models.json`)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **보류(실험 중단)** | pi 0.87.1 |
| [EXP-045](experiments/045-pi-qwen38-27b/report.md) pi × Qwen 3.8 27B (DashScope OpenAI 호환 직결) 완주 검증 (EN n=3) | M-38: pi coding agent(`pi -p` 0.87.1)로 DashScope OpenAI 호환 엔드포인트의 `dashscope/qwen3.8-27b`(thinking pi 기본값, 사용자 정의 models.json)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·30분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-046](experiments/046-pi-glm53-flash/report.md) pi × GLM-5.3-Flash (Z.ai 내장 provider) 완주 검증 (EN n=3) | M-39: pi coding agent(`pi -p` 0.87.1)로 Z.ai의 `zai/glm-5.3-flash`(pi 내장 provider, Coding Plan 엔드포인트, thinking pi 기본값)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-047](experiments/047-pi-gemini4-argon/report.md) pi × Gemini 4 Argon (Gemini API, 사용자 정의 모델 항목) 완주 검증 (EN n=3) | M-40: pi coding agent(`pi -p` 0.87.1)로 Gemini API의 `google/gemini-4-argon`(사용자 정의 models.json, thinking high)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN, 1 run 비용 측정 선행 후 n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-048](experiments/048-deepseek-flash-1017/report.md) Claude Code × DeepSeek V4.1-Flash-1017 직결 완주 검증 (EN n=3) | M-41: Claude Code를 DeepSeek Anthropic 호환 엔드포인트로 `deepseek-flash`(2026-10-17부터 DeepSeek-V4.1-Flash-1017)에 직결하면(thinking 기본값) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | Claude Code 2.1.302 |
| [EXP-049](experiments/049-pi-muse-spark-open/report.md) pi × Muse Spark Open (OpenRouter, Together 고정) 완주 검증 (EN n=3) | M-42: pi coding agent(`pi -p` 0.87.1)로 OpenRouter의 `meta/muse-spark-open`(제공자 Together 고정, 사용자 정의 models.json, thinking high)을 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-050](experiments/050-pi-deepseek-flash-1017/report.md) pi × DeepSeek V4.1-Flash-1017 완주 검증 (EN n=3) | M-43: pi coding agent(`pi -p` 0.87.1)로 DeepSeek OpenAI 호환 엔드포인트의 `deepseek-flash`(2026-10-17부터 DeepSeek-V4.1-Flash-1017, pi 내장 provider, thinking high)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-051](experiments/051-pi-kimi-k31/report.md) pi × Kimi K3.1 Pro·Pro Highspeed 완주 검증 (EN n=3) | M-44: pi coding agent(`pi -p` 0.87.1)로 Moonshot OpenAI 호환 엔드포인트의 `kimi-k3.1-pro`·`kimi-k3.1-pro-highspeed`(사용자 정의 models.json 항목, thinking high)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (조건별 EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-052](experiments/052-kimi-k31-direct/report.md) Claude Code × Kimi K3.1 Pro·Pro Highspeed 직결 완주 검증 (EN n=3) | M-45: Claude Code를 Moonshot Anthropic 호환 엔드포인트로 `kimi-k3.1-pro`·`kimi-k3.1-pro-highspeed`에 직결하면(thinking 기본값) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (조건별 EN n=3, 완주율 판정·과금 배제). | **부분 검증** | Claude Code 2.1.310 |
| [EXP-053](experiments/053-pi-glm53/report.md) pi × GLM-5.3·GLM-5.3-Prime (OpenRouter) 완주 검증 (EN n=3) | M-46: pi coding agent(`pi -p` 0.87.1)로 OpenRouter를 거쳐 `z-ai/glm-5.3`(Z.AI 고정)·`z-ai/glm-5.3-prime`(Alibaba 고정)을 돌리면(thinking high, PROMPT v2) 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (조건별 EN n=3, 완주율 판정·과금 배제). | **검증** | pi 0.87.1 |
| [EXP-054](experiments/054-gpt61-terra-codex/report.md) Codex CLI × gpt-6.1-terra 랄프 루프 완주 검증 (EN n=3) | M-47: Codex CLI(`codex exec` 0.164.0, ChatGPT 구독 OAuth)에서 `gpt-6.1-terra`(effort medium, PROMPT v2)는 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3). | **검증** | Codex CLI 0.164.0 |
| [EXP-055](experiments/055-pi-gpt61-terra/report.md) pi × gpt-6.1-terra 랄프 루프 완주 검증 (EN n=3) | M-48: pi coding agent(`pi -p` 0.87.1)로 `openai-codex/gpt-6.1-terra`(ChatGPT 구독 OAuth, thinking medium, 사용자 정의 모델 항목, PROMPT v2)를 돌리면 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-056](experiments/056-pi-gpt61-terra-v1/report.md) pi × gpt-6.1-terra 재실험 — PROMPT v1 (중단) | M-49: PROMPT를 v1(EXP-032·034와 동일)로 되돌리면 pi × gpt-6.1-terra도 iteration 1에 완주한다 (EN n=3). | **보류** | pi 0.87.1 |
| [EXP-057](experiments/057-pi-gpt61-terra-persist/report.md) pi × gpt-6.1-terra + 지속 실행 지침 (EN n=3) | M-50: pi × `openai-codex/gpt-6.1-terra`(EXP-055 조건, PROMPT v2)에 `--append-system-prompt`로 지속 실행 지침을 덧붙이면 iteration 1에 완주한다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-059](experiments/059-fable52-ralph/report.md) Claude Code × Fable 5.2 네이티브 랄프 루프 완주 검증 (EN n=3) | M-51: Claude Code 네이티브(`claude -p` 2.1.321)에서 Fable 5.2(`claude-fable-5-2`, thinking 기본값)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | Claude Code 2.1.321 |
| [EXP-060](experiments/060-pi-muse-ember/report.md) pi × Meta Muse Ember (OpenRouter) 랄프 루프 완주 검증 (EN n=3) | M-52: pi 0.87.1 × OpenRouter `meta/muse-ember`(Meta 고정, thinking high, pi 정본 지속 지침)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-061](experiments/061-pi-k-exaone25/report.md) pi × LG AI연구원 K-EXAONE 2.5 (EXAONE API) 랄프 루프 완주 검증 (EN n=3) | M-53: pi 0.87.1 × EXAONE API `k-exaone_v2.5`(reasoning_effort 제공자 기본 max, preserve_thinking, pi 정본 지속 지침)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 60분(비정본)·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **기각** | pi 0.87.1 |
| [EXP-063](experiments/063-agy-gemini4/report.md) Antigravity CLI × Gemini 4 Carbon·Neon·Hydrogen (구독 인증) 랄프 루프 완주 검증 (EN n=3) | M-54: agy 1.5.14 × `gemini-4-carbon`·`gemini-4-neon`·`gemini-4-hydrogen`(effort high, Google 계정 구독 인증)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 30분·30 iteration 안에 무개입 완주할 수 있다 (모델별 EN n=3). | **검증** | Antigravity CLI (agy) 1.5.14 |
| [EXP-064](experiments/064-pi-upstage-solar/report.md) pi × Upstage Solar Mini 4.5 Preview(파일 시스템 격리, EN 공개 n=2·참고 n=3)·Solar Pro 4·Solar Pro 4 Contributor(EN 각 n=1) 랄프 루프 완주 탐색 | M-55: pi 0.87.1 × Upstage `solar-mini-4-5-preview`·`solar-pro-4`·`solar-pro-4-contributor`(thinking high, pi 정본 지속 지침)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 40분(비정본)·30 iteration 안에 무개입 완주할 수 있다 (모델별 EN n=1, 탐색. 이후 사용자 지시로 Mini 4.5 Preview는 파일 시스템 격리 조건으로 다시 측정했고, 429 스로틀링이 있던 격리 3 run을 참고 자료로 내린 뒤 추가로 실행한 격리 2 run(n=2)만 공개 결과로 쓴다). | **탐색 — 공개 4/4 완주 관측** | pi 0.87.1 |
| [EXP-065](experiments/065-pi-inkling2-mini/report.md) pi × Inkling 2 Mini (OpenRouter, PrimeIntellect) 완주 검증 (EN n=3) | M-56: pi 0.87.1 × OpenRouter `thinkingmachines/inkling-2-mini`(PrimeIntellect fp4 고정, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-066](experiments/066-pi-inkling2-mini-fast/report.md) pi × Inkling 2 Mini (OpenRouter, PrimeIntellect fast) 완주 검증 (EN n=3) | M-57: pi 0.87.1 × OpenRouter `thinkingmachines/inkling-2-mini`(PrimeIntellect fast 엔드포인트 고정, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-067](experiments/067-pi-solar-mini45/report.md) pi × Upstage Solar Mini 4.5 (정식 출시판) 완주 검증 (EN n=3) | M-58: pi 0.87.1 × Upstage 정식 출시판 Solar Mini 4.5(`solar-mini-4-5-261203`, 직결, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-068](experiments/068-pi-qwen4/report.md) pi × Qwen 4 (qwen4-35b-a3b · qwen4-max) 완주 검증 (EN n=3) | M-59: pi 0.87.1 × DashScope `qwen4-35b-a3b`(직결, thinking high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). [M-60](../../hypotheses/catalog.md)은 같은 조건의 `qwen4-max`다. | **검증 (M-59 3/3, M-60 3/3)** | pi 0.87.1 |
| [EXP-069](experiments/069-gpt63-astra-low-codex/report.md) Codex × gpt-6.3-astra (effort low) 완주 검증 (EN n=3) | M-61: Codex CLI 0.177.4 × `gpt-6.3-astra`(effort low, ChatGPT 구독 OAuth)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | Codex CLI 0.177.4 |
| [EXP-070](experiments/070-gpt63-astra-medium-codex/report.md) Codex × gpt-6.3-astra (effort medium) 완주 검증 (EN n=3) | M-62: Codex CLI 0.177.4 × `gpt-6.3-astra`(effort medium, ChatGPT 구독 OAuth)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | Codex CLI 0.177.4 |
| [EXP-071](experiments/071-pi-gpt63-astra-low/report.md) pi × gpt-6.3-astra (thinking low) 완주 검증 (EN n=3) | M-63: pi 0.87.1(openai-codex provider, ChatGPT 구독 OAuth, 지속 지침·파일 시스템 격리) × `gpt-6.3-astra`(thinking low)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |
| [EXP-072](experiments/072-agy-gemini-helium-high/report.md) Antigravity CLI × Gemini Helium (effort high, 구독 인증) 랄프 루프 완주 검증 (EN n=3) | M-64: Antigravity CLI(agy) 1.6.1 × `gemini-helium`(effort high, Google 계정 구독 인증)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | Antigravity CLI (agy) 1.6.1 |
| [EXP-073](experiments/073-agy-gemini-helium-low/report.md) Antigravity CLI × Gemini Helium (effort low, 구독 인증) 랄프 루프 완주 검증 (EN n=3) | M-65: Antigravity CLI(agy) 1.6.1 × `gemini-helium`(effort low, Google 계정 구독 인증)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). 보조 질문: effort high(EXP-072)와 세션 시간·output·thinking 토큰이 어떻게 다른가. | **검증** | Antigravity CLI (agy) 1.6.1 |
| [EXP-074](experiments/074-opus56-ralph/report.md) Claude Code × Opus 5.6 네이티브 랄프 루프 완주 검증 (EN n=3) | M-66: Claude Code 네이티브 하네스에서 Opus 5.6(`claude-opus-5-6`, effort medium)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | Claude Code 2.1.358 (참고 자료인 첫 실행 3 run은 2.1.356) |
| [EXP-075](experiments/075-sonnet56-ralph/report.md) Claude Code × Sonnet 5.6 네이티브 랄프 루프 완주 검증 (EN n=3) | M-67: Claude Code 네이티브 하네스에서 Sonnet 5.6(`claude-sonnet-5-6`, effort medium)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | Claude Code 2.1.358 (참고 자료인 첫 실행 3 run은 2.1.356) |
| [EXP-076](experiments/076-pi-qwen4-local-basalt/report.md) pi × 로컬 Qwen 4 (Basalt, RTX 5060 Ti 16GB) 완주 검증 (EN n=3) | M-68: pi 0.87.1 × 로컬 Qwen4-35B-A3B 3.0bpw 양자화(Basalt 0.11.0, RTX 5060 Ti 16GB, 컨텍스트 131,072, reasoning effort high, pi 정본 지속 지침, 파일 시스템 격리)는 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3). | **검증** | pi 0.87.1 |

**EXP-001 — Ralph loop vs Plan-then-execute** (기각 (관측 범위 한정))  
보관 로그의 토큰 대리지표는 PTE 1,128,420, Ralph 136,506으로 약 8.27배. 동일 품질의 비용 우위로 일반화하지 않는다. → [보고서](experiments/001-ralph-vs-plan-then-execute/report.md)

**EXP-002 — 한국어 vs 영어 파이프라인 토큰 비교** (보류)  
토큰 대리지표 KO 평균 114,605.5, EN 평균 112,463.5. 평균 차 2,142가 최대 조건 내 범위 23,033보다 작아 사전 규칙 미충족. → [보고서](experiments/002-korean-vs-english/report.md)

**EXP-003 — PTE + 스킬식 점진 공개** (기준 미달 (정정))  
토큰 대리지표 1,128,420 → 875,083으로 22.45% 감소. 사전 30% 절감 기준 미달이며 기존 검증 판정을 철회한다. → [보고서](experiments/003-pte-skills/report.md)

**EXP-004 — Ralph loop + 스킬 구조** (보류)  
스킬 토큰 대리지표 117,352 / 118,311, 기준 KO 평균 대비 +2.81%. 두 스킬 run의 범위는 959이며 효과 없음·두 배 변동 주장을 철회한다. → [보고서](experiments/004-ralph-skills/report.md)

**EXP-005 — Claude Code × Upstage Solar Pro 3 백엔드** (보류)  
solar-1 미완주(테스트 실행 0회·커밋 0회, 6/15 iteration 시점 조기 중단): 연동 스택은 검증됐으나 headless 자율 루프에서 허락-대기·컨텍스트 초과 실패 모드가 반복되어 완주 궤도에 오르지 못함. → [보고서](experiments/005-solar-pro3-backend/report.md)

**EXP-006 — Claude Code × Upstage Solar Open 2 백엔드** (보류)  
0/2 완주이나 완전 프로토콜 run은 1회뿐(open2-1은 1 iter 만에 허위 완료 신고로 자체 종료): open2-2는 15 iteration을 소진하고도 독립 검증 3/13 파일(94/154 요청)에 그쳤지만, solar-pro3에서 부재했던 자율 TDD 루프를 확립하고 단조 수렴해 "행동 계층" 병목이 자율성에서 수렴 속도로 이동했다. → [보고서](experiments/006-solar-open2-backend/report.md)

**EXP-007 — Solar Open 2 미완주 원인 부검** (검증)  
3계층 실증: ① 계측 왜곡(usage 3.07배 과대 계상 — 실제 483요청·23.3M input, 추정 ~$3.8로 Opus $6.41보다 낮음), ② 환경 오염(superpowers 훅·글로벌 CLAUDE.md 주입으로 최소 3 iteration 잠식), ③ 모델 행동 결함(선언-실행 탈락으로 커밋 0회, thinking-only 잘림 25회, 과제 이탈 환각 2건). → [보고서](experiments/007-solar-open2-autopsy/report.md)

**EXP-008 — Solar Open 2 무오염 클린 run — 완주 검증** (검증)  
**iteration 10/30에서 완주**: `.ralph-done` 생성 → 하네스 게이트 13/13 파일·154/154 요청 통과 → 실험자 독립 재검증 2회 일치. wall-clock 약 2시간 53분, 무개입·무중단, git 커밋 4회(한국어)까지 이행. 완주 시점이 EXP-006의 상한(15) 안쪽이므로 결정 변수는 상한 증가가 아니라 **환경 오염 제거·무교란**이었다. → [보고서](experiments/008-solar-open2-clean-run/report.md)

**EXP-009 — Opus 5 랄프 루프 (EXP-002 en 조건, n=3)** (부분 검증 (n=3))  
완주 조항 검증: **3/3 run 모두 iteration 1 단일 세션 완주**(9분03초–12분22초, 게이트 13/13·154/154 + 독립 재검증 각 2회, 커밋 6–7개). 효율 조항 미충족 확정: 시간 분포(8.9–12.2분)가 4.x(5.8–6.9분)와 비겹침 — 단 원인은 서빙 속도가 아니라 **일관된 산출량 증가(+62%)를 동반한 행동 프로파일 변화**로 판별됨. → [보고서](experiments/009-opus5-ralph-en/report.md)

**EXP-010 — Opus 4.8 vs Opus 5 순수 A/B (동일 시점, 각 n=3)** (검증)  
완주 6/6 (전 run iteration 1, 게이트 13/13·154/154). 사전 등록 지표 모두 충족: **output 토큰 분포 비겹침**(4.8: 29.6–37.1K vs 5: 41.1–47.9K, +37% 평균) · **git 커밋 분포 비겹침**(1–2개 vs 4–8개), 방향 EXP-009와 동일(5 > 4.8). 세대 차는 시점·계측 아티팩트가 아닌 실재 프로파일로 확정. → [보고서](experiments/010-opus48-vs-opus5/report.md)

**EXP-011 — Codex CLI × gpt-5.6-sol 리얼월드 백엔드 완주 검증** (검증)  
**iteration 1에서 완주** (게이트 13/13·154/154 + 독립 재검증 2회 일치, codex exec 5분 46초·세션 1개·커밋 3회, 무개입). → [보고서](experiments/011-codex-gpt56-sol/report.md)

**EXP-012 — Claude Code × gpt-5.6-sol 백엔드(ccr) 리얼월드 백엔드 완주 검증** (검증)  
**iteration 11/30에서 완주** (게이트 13/13·154/154 + 독립 재검증 2회 일치, 총 58분·커밋 11회). 단 iteration 2에서 스트림 스톨 1건에 하네스 수준 개입(프로세스 종료로 iteration 경계 복구, 모델 산출물 불개입)이 있었다 — 아래 프로토콜 이슈 참조. → [보고서](experiments/012-ccr-gpt56-sol/report.md)

**EXP-013 — Claude Code × qwen3.8-max 직결(ANTHROPIC_BASE_URL) 리얼월드 백엔드 완주 검증** (검증)  
**iteration 1에서 완주** (게이트 13/13·154/154 + 독립 재검증 2회 일치, 15분 5초·커밋 4회·개입 0, 직결 스택 트러블슈팅 0건). → [보고서](experiments/013-qwen38max-direct/report.md)

**EXP-014 — Claude Code × kimi-k3 직결(ANTHROPIC_BASE_URL) 리얼월드 백엔드 완주 검증** (검증)  
**iteration 1에서 완주** (게이트 13/13·154/154 + 독립 재검증 2회 일치, 21분 18초·커밋 4회·개입 0, 직결 스택 트러블슈팅 0건). → [보고서](experiments/014-kimi-k3-direct/report.md)

**EXP-015 — Claude Code × solar-open2 직결(ANTHROPIC_BASE_URL) 리얼월드 백엔드 완주 검증** (검증)  
**iteration 2에서 완주** (산출물 직접 재채점 2회 모두 13/13·154/154 일치, 58분 15초·커밋 2회. 각주: 게이트 오검 1건 — measure v3 포트 탐지 결함으로 정당 완주를 기각, EXP-010 48-1 선례 적용). → [보고서](experiments/015-solar-open2-direct/report.md)

**EXP-016 — n=1 완주 조건 3종의 재현성 확충 (각 n=3)** (검증)  
**추가 6 run 전부 완주** (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0). 원 run 포함 세 조건 완주율 **각 3/3, 합산 9/9**. → [보고서](experiments/016-n3-replication/report.md)

**EXP-017 — qwen3.8-max·kimi-k3 한국어 조건 랄프 루프 완주 검증 (각 n=3)** (검증)  
**6/6 run 전부 iteration 1 완주** (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0). 언어 준수도 성립: 전 run의 커밋 메시지·README가 한국어. → [보고서](experiments/017-ko-condition/report.md)

**EXP-018 — solar-open2 직결 재현성 확충 — 제공자 엔드포인트 회수로 재현 불가** (보류)  
모델 외적 장애(사전 등록 기준): 실험 개시 시점에 Upstage가 Anthropic 호환 엔드포인트(`/v1/messages`)와 solar-open2 hosted API를 회수해 run 자체가 불가능. 가설은 기각이 아니라 **검증 불가**. → [보고서](experiments/018-solar-n3-replication/report.md)

**EXP-019 — 네이티브 Opus 4.8·Opus 5·Codex×gpt-5.6-sol 한국어 조건 완주 검증 (각 n=3)** (검증)  
**9/9 run 전부 iteration 1 완주** (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0). 언어 준수도 전수 성립: 9 run 모두 커밋 메시지·README 한국어 (영어권 모델 gpt-5.6-sol 포함). → [보고서](experiments/019-ko-native-codex/report.md)

**EXP-020 — Claude Code × solar-pro4 직결 완주 검증 (n=3)** (검증)  
**3/3 완주** (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 모델 개입 0). 단 pro4-1은 게이트 오검(하네스 귀책)으로 루프가 연장됨 — 소급 재채점으로 유효 완주 iter 3 확정. → [보고서](experiments/020-solar-pro4-direct/report.md)

**EXP-021 — Codex CLI × gpt-6-astra 랄프 루프 완주 검증 (n=3)** (검증)  
**3/3 run 전부 iteration 1 완주** (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 세션 7분대·커밋 3–4회). → [보고서](experiments/021-gpt6-astra-codex/report.md)

**EXP-023 — Claude Code × Fable 5.1 네이티브 랄프 루프 완주 검증 (n=3)** (검증)  
**3/3 run 전부 iteration 1 완주** (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 세션 6–8분·커밋 2–4회). 보조 지표는 Opus 5(EXP-009/010) 대비 **시간·output 분포 비겹침으로 하향**(6.2–7.8분 vs 8.9–17.6분, 28.7–35.8K vs 41.1–48.4K) — Opus 5의 산출량 확대 프로파일이 Fable 5.1에서는 4.8 수준으로 되돌아감. → [보고서](experiments/023-fable51-ralph/report.md)

**EXP-025 — Claude Code × DeepSeek V4.1-Flash·V4-Pro 직결 랄프 루프 완주 검증 (EN·KO 각 n=3)** (검증)  
**12/12 run 전부 iteration 1 완주** (4조건 각 3/3, 게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 응답 model 필드 전수 일치). Flash는 EN 4.6–6.0분으로 전 조건 최속·run당 환산 약 $0.1, Pro는 12–16분·약 $0.5. 관측 범위의 사실이며 일반적 성공률·효율 우위의 확정이 아니다. → [보고서](experiments/025-deepseek-direct/report.md)

**EXP-026 — Claude Code × Opus 5.5 네이티브 랄프 루프 완주 검증 (EN·KO 각 n=3)** (검증)  
**6/6 run 전부 iteration 1 완주** (EN 3/3·KO 3/3, 게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 응답 model 필드 전수 `claude-opus-5-5`). 세션 4.0–8.4분(6 run 중 5개가 4.0–4.2분)·output 18.6–28.2K로 네이티브 Claude 조건 중 최단·최저 대역이며, Opus 5(8.9–17.6분·39–49K)와 Fable 5.1(6.2–7.8분·28.7–35.8K) 분포 아래에 놓인다. 관측값이며 우위 확정이 아니다. → [보고서](experiments/026-opus55-ralph/report.md)

**EXP-027 — Codex CLI × gpt-6-sol·gpt-6-luna 랄프 루프 완주 검증 (각 n=3)** (검증)  
sol 3/3·luna 3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 모델 필드 전수 일치). 채점 인프라 결함 1건(D-1)은 에이전트 개입 없이 처리했고 판정에 영향 없음. → [보고서](experiments/027-gpt6-sol-luna-codex/report.md)

**EXP-028 — Claude Code × Sonnet 5 네이티브 랄프 루프 완주 검증 (EN·KO 각 n=3)** (검증)  
EN 3/3·KO 3/3 완주 (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 응답 model 필드 전수 `claude-sonnet-5`). 5 run은 iteration 1, en-1은 에이전트가 작업을 3개 iteration으로 나눠 iteration 3에 완주했다. 세션 11.2–16.8분·output 57.6–73.7K로 같은 하네스의 Opus 5.5(EXP-026)·Fable 5.1(EXP-023)보다 길고 많은 대역에 놓인다. 관측값이며 우열 확정이 아니다. → [보고서](experiments/028-sonnet5-ralph/report.md)

**EXP-029 — pi coding agent × kimi-k3·qwen3.8-max·deepseek-flash 랄프 루프 완주 검증 (EN 각 n=3)** (검증)  
세 조건 모두 3/3 완주 (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 응답 model 필드 전수 일치). 8 run은 iteration 1에 완주했고, qwen-en-1은 채점 포트가 외부 프로세스와 충돌해 iteration 5에 완주로 기록됐다(iteration 1 코드도 재채점에서 통과). 세션 시간은 flash 1.9–4.1분(포트 교란 run 대체 후, D-3), kimi 9.5–9.9분, qwen 15.6–29.0분이다. 관측값이며 우열 확정이 아니다. → [보고서](experiments/029-pi-openweight/report.md)

**EXP-030 — pi coding agent × Opus 5.5·gpt-6-sol 랄프 루프 완주 검증 (EN 각 n=3)** (검증)  
두 조건 모두 3/3 완주, 6 run 전부 iteration 1 (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 응답 model 필드 전수 일치). 세션 시간은 Opus 5.5 3.1–4.9분, gpt-6-sol 4.2–5.6분이며, 각 모델의 네이티브 에이전트 기준선(EXP-026 Opus 5.5 4.0–8.4분, EXP-027 gpt-6-sol 4.8–5.2분)과 범위가 겹친다. 관측값이며 우열 확정이 아니다. → [보고서](experiments/030-pi-frontier/report.md)

**EXP-031 — Claude Code × Sonnet 5.5 네이티브 랄프 루프 완주 검증 (EN·KO 각 n=3)** (검증)  
EN 3/3·KO 3/3 전부 iteration 1 완주 (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 응답 model 필드 전수 `claude-sonnet-5-5`). 세션 2.5–4.2분·output 15.2–20.9K·API 호출 16–24로 같은 Claude Code 네이티브 하네스의 Opus 5.5·Fable 5.1·Sonnet 5 관측 범위보다 짧고 적다(output은 Opus 5.5 하단과 겹침). 시점·CLI 버전 교락이 있는 관측값이며 우열 확정이 아니다. → [보고서](experiments/031-sonnet55-ralph/report.md)

**EXP-032 — pi coding agent × Sonnet 5.5 완주 검증 (EN n=3)** (검증)  
EN 3/3 전부 iteration 1 완주 (게이트 pass + 독립 재검증 각 2회 13/13·154/154 일치, 개입 0, 응답 model 필드 전수 `claude-sonnet-5-5`). 세션 1.8–3.2분·output 10.9–14.7K·요청 13–23회로, 같은 날 네이티브 Claude Code × Sonnet 5.5(EXP-031 EN 2.9–4.2분·15.2–20.0K)와 pi × Opus 5.5(EXP-030 3.1–4.9분)보다 짧고 적은 관측값이다. 에이전트·API 경로가 함께 다른 조합 차이이며 우열 확정이 아니다. → [보고서](experiments/032-pi-sonnet55/report.md)

**EXP-033 — Codex CLI × gpt-6.1-sol 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 모델 필드 15건 전부 `gpt-6.1-sol`). 세션 6–10분으로 EXP-027 gpt-6-sol(약 5분)보다 길었으나 CLI 버전·시점 교락이 있다. → [보고서](experiments/033-gpt61-sol-codex/report.md)

**EXP-034 — pi coding agent × gpt-6.1-sol 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 model 필드 96건 전부 `gpt-6.1-sol`, thinking 전 run `medium`). 세션 8.3–9.2분으로 EXP-030 pi × gpt-6-sol(4.2–5.6분)보다 길었으나 시점·모델 항목 교락이 있다. → [보고서](experiments/034-pi-gpt61-sol/report.md)

**EXP-035 — Antigravity CLI × gemini-3.8-flash 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 완주 (run 1·2 iteration 1, run 3 iteration 2 — 에이전트가 실행한 하네스 채점기가 agy를 종료시킨 D-1 때문). 게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 전 run `gemini_api_key` 인증·`gemini-3.8-flash-high` 해석 확인. 세션 15.5–22.4분. → [보고서](experiments/035-agy-gemini38-flash/report.md)

**EXP-036 — pi coding agent × gemini-3.8-flash 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 333건 전부 `google`/`gemini-3.8-flash`, thinking 전 run `high`). 세션 13.1–15.6분. run 3은 하네스 파일·이전 run 기록을 읽은 run으로 표시(D-2). → [보고서](experiments/036-pi-gemini38-flash/report.md)

**EXP-037 — Claude Code × Haiku 5.5 네이티브 랄프 루프 완주 검증 (EN n=3)** (검증)  
EN 3/3 완주(run 2·3은 iteration 1, run 1은 iteration 2). 게이트 pass와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었으며, 응답 model 필드는 전수 `claude-haiku-5-5`였다. 세션 5.1–7.9분·output 49.0–57.6K·API 호출 38–59회이고, 공개 단가 환산은 run당 $0.06–0.16으로 Claude 계열 조건 중 가장 낮다. 시점·CLI 버전 교락이 있는 관측값이며 우열 확정이 아니다. → [보고서](experiments/037-haiku55-ralph/report.md)

**EXP-038 — pi coding agent × Haiku 5.5 완주 검증 (EN n=3)** (검증)  
EN 3/3 전부 iteration 1 완주. 게이트 pass와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었으며, 응답 model 필드는 전수 `claude-haiku-5-5`, thinking은 pi 기본값 `medium`이었다. 세션 5.4–5.9분·output 50.0–55.4K·API 호출 38–46회, 공개 단가 환산 run당 $0.05–0.09. run 1은 에이전트의 프로세스 조회로 다른 프로세스의 비밀값이 세션 기록에 남았다(D-1, 판정 무관). → [보고서](experiments/038-pi-haiku55/report.md)

**EXP-042 — Claude Code × DGX Spark 탑재 가능 Qwen 3종 직결 (중단)** (보류(실험 중단))  
사용자 결정으로 5/9 run에서 중단해 사전 기준(조건별 3 run)을 채우지 못했다. 실행한 범위의 관측: flash 2/2, q27 1/1, coder 1/2 완주(완주 4 run 모두 게이트와 독립 재검증 2회 13/13·154/154 일치). 중단 원인은 DashScope Anthropic 호환 엔드포인트가 tool_result 토큰을 `message_start` usage에서 빼고 보고해 Claude Code의 자동 압축이 작동하지 않은 것이다. coder는 입력 한도(204,800)에 닿아 HTTP 400을 반복했고, 2 run의 환산 비용이 하한 약 $89(콘솔 청구 합계 $94.22)로 이 리포의 run당 비용 최고치를 크게 넘었다. → [보고서](experiments/042-spark-qwen-direct/report.md)

**EXP-043 — pi × gpt-oss-120b (Amazon Bedrock) 랄프 루프 완주 검증 (EN n=3)** (기각)  
3 run 모두 20분 상한 안에 완주하지 못했다(0/3). 상한 안의 모든 iteration이 Hurl 0/13이었고, 상한 밖까지 실행된 구간(oss-en-1 약 100분, oss-en-2 60분)에서도 게이트 통과는 없었다. 주된 실패 양상은 에이전트가 `npm run dev`를 포그라운드로 실행해 도구 호출이 반환되지 않는 정체였다. 상한이 실행 중 두 번 바뀌었으므로 "20분 안 완주 실패"로만 해석한다. → [보고서](experiments/043-pi-gptoss120b-bedrock/report.md)

**EXP-044 — pi × DGX Spark 탑재 가능 Qwen 3종 (중단)** (보류(실험 중단))  
사용자가 결과 정리를 위해 중단을 결정해 9 run 중 0 run이 끝났다. flash-en-1의 iteration 1을 7분 실행한 뒤 중단했고, 그 시점 상태를 실험자가 채점한 결과는 3/13·요청 81건이었다(커밋 없음). 가설은 판정하지 않는다. → [보고서](experiments/044-pi-spark-qwen/report.md)

**EXP-045 — pi × Qwen 3.8 27B (DashScope OpenAI 호환 직결) 완주 검증 (EN n=3)** (검증)  
EN 3/3 모두 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었다. 세션 시간은 8.8–12.1분, API 호출은 43–49회, 공개 단가 환산 비용은 run당 $0.22–0.24다. 비용 가드가 하네스 결함으로 0만 기록했으나(D-1) 판정과는 무관하며 결함은 수정했다. → [보고서](experiments/045-pi-qwen38-27b/report.md)

**EXP-046 — pi × GLM-5.3-Flash (Z.ai 내장 provider) 완주 검증 (EN n=3)** (검증)  
EN 3/3 모두 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었다. 세션 시간은 7.1–11.0분, API 호출은 30–54회, 공개 종량제 단가 환산 비용은 run당 $0.04–0.07다. → [보고서](experiments/046-pi-glm53-flash/report.md)

**EXP-047 — pi × Gemini 4 Argon (Gemini API, 사용자 정의 모델 항목) 완주 검증 (EN n=3)** (검증)  
EN 3/3 모두 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었다. 세션 시간은 12.2–16.2분, API 호출은 46–66회, 공개 단가 환산 비용은 run당 $0.85–0.89다. → [보고서](experiments/047-pi-gemini4-argon/report.md)

**EXP-048 — Claude Code × DeepSeek V4.1-Flash-1017 직결 완주 검증 (EN n=3)** (검증)  
EN 3/3 모두 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었다. 세션 시간은 3.0–4.9분, 공개 단가(피크) 환산 비용은 run당 $0.06–0.08이다. → [보고서](experiments/048-deepseek-flash-1017/report.md)

**EXP-049 — pi × Muse Spark Open (OpenRouter, Together 고정) 완주 검증 (EN n=3)** (검증)  
EN 3/3 모두 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었다. 세션 시간은 5.2–6.7분, OpenRouter 청구 기록 기준 비용은 run당 $0.45–0.67이다. → [보고서](experiments/049-pi-muse-spark-open/report.md)

**EXP-050 — pi × DeepSeek V4.1-Flash-1017 완주 검증 (EN n=3)** (검증)  
EN 3/3 모두 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었다. 세션 시간은 4.4–4.9분, 공개 단가(피크) 환산 비용은 run당 $0.05–0.07이다. → [보고서](experiments/050-pi-deepseek-flash-1017/report.md)

**EXP-051 — pi × Kimi K3.1 Pro·Pro Highspeed 완주 검증 (EN n=3)** (검증)  
두 조건 모두 3/3, 6 run 전부 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입은 없었다. 세션 시간은 pro 7.3–10.2분, highspeed 3.7–5.2분이며, 공개 단가 환산 비용은 run당 pro $0.45–0.60, highspeed $0.57–0.98이다. → [보고서](experiments/051-pi-kimi-k31/report.md)

**EXP-052 — Claude Code × Kimi K3.1 Pro·Pro Highspeed 직결 완주 검증 (EN n=3)** (부분 검증)  
highspeed는 3/3 완주(검증), pro는 2/3 완주(부분 검증)다. pro 3번째 run은 코드가 13/13·154/154를 통과했지만, 에이전트가 하드코딩한 포트 8000을 기다리는 대기 루프로 두 iteration이 정체 종료되어 20분 상한 안에 완료를 선언하지 못했다. 6 run 중 3 run에서 정체 감시 종료가 있었다. 공개 단가 환산 비용은 run당 pro $0.67–0.93, highspeed $1.00–1.40이다. → [보고서](experiments/052-kimi-k31-direct/report.md)

**EXP-053 — pi × GLM-5.3·GLM-5.3-Prime (OpenRouter) 완주 검증 (EN n=3)** (검증)  
두 조건 모두 3/3, 6 run 전부 iteration 1에서 완주했다. 게이트 통과와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 개입·정체 종료는 없었다. 세션 시간은 glm-5.3 6.1–7.6분, prime 5.8–8.1분이며, 공개 단가 환산 비용은 run당 glm-5.3 $0.41–0.50, prime $0.92–1.95로 OpenRouter 호출별 청구 기록 합과 일치했다. → [보고서](experiments/053-pi-glm53/report.md)

**EXP-054 — Codex CLI × gpt-6.1-terra 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 모델 필드 21건 전부 `gpt-6.1-terra`). 세션 1분 40초–2분 10초로 리포 기록 중 최단 대역이며, API 단가 환산은 run당 $0.09–0.12다(청구액 아님). → [보고서](experiments/054-gpt61-terra-codex/report.md)

**EXP-055 — pi × gpt-6.1-terra 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 model 필드 168건 전부 `gpt-6.1-terra`, thinking 전 iteration `medium`). 단, 완주까지 iteration 6·5·7회가 걸렸다. 모델이 iteration마다 기능 묶음 하나만 구현·커밋하고 스스로 턴을 끝냈기 때문이다(아래 "루프 기여"). 세션 4분 3초–4분 44초. → [보고서](experiments/055-pi-gpt61-terra/report.md)

**EXP-056 — pi × gpt-6.1-terra 재실험 — PROMPT v1 (중단)** (보류)  
run 1이 iteration 1에 완주하지 못했고(0/13), iteration 2(3/13)·3(10/13)으로 EXP-055와 같은 기능 묶음 단위 진행을 보였다. 사용자 지시로 09:07에 중단해 run 2·3은 실행하지 않았다. 관측은 반증 방향(n=1)이다. → [보고서](experiments/056-pi-gpt61-terra-v1/report.md)

**EXP-057 — pi × gpt-6.1-terra + 지속 실행 지침 (EN n=3)** (검증)  
3/3 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 model 필드 68건 전부 `gpt-6.1-terra`, thinking `medium`). 세션 1분 38초–1분 47초. 지침 하나로 EXP-055의 iteration 5–7회가 1회로 바뀌었다. 실행 당시에는 비정본 스택이었으나, 2026-10-28 사용자 결정으로 이 지침이 pi 정본에 들어가, 새 pi 정본 조건의 첫 결과로 본다(아래 "정본 편입"). → [보고서](experiments/057-pi-gpt61-terra-persist/report.md)

**EXP-059 — Claude Code × Fable 5.2 네이티브 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 모델 필드 56건 전부 `claude-fable-5-2`). 세션 4분 12초–4분 47초, output 23.3–25.7K, API 단가 환산 run당 $2.37–2.47이다(구독 실행, 청구액 아님). → [보고서](experiments/059-fable52-ralph/report.md)

**EXP-060 — pi × Meta Muse Ember (OpenRouter) 랄프 루프 완주 검증 (EN n=3)** (검증)  
AC 전원 3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, OpenRouter generation 114건 전부 제공자 Meta·served `meta/muse-ember-20261109`). 세션 1분 48초–3분 39초, 청구 run당 $0.028–0.056이다. 저전력 모드 3 run도 3/3 iteration 1 완주였다. → [보고서](experiments/060-pi-muse-ember/report.md)

**EXP-061 — pi × LG AI연구원 K-EXAONE 2.5 (EXAONE API) 랄프 루프 완주 검증 (EN n=3)** (기각)  
상한을 60분·정체 900초로 완화해도 0/3 완주. 출력 속도가 약 20 tok/s로 느려 긴 응답 하나가 15분 정체 감시에 걸리는 일이 반복되었고, 가장 멀리 간 run 3도 60분에 4/13 파일(87 요청)에서 멈췄다. → [보고서](experiments/061-pi-k-exaone25/report.md)

**EXP-063 — Antigravity CLI × Gemini 4 Carbon·Neon·Hydrogen (구독 인증) 랄프 루프 완주 검증 (EN n=3)** (검증)  
세 모델 모두 3/3 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 전 run `authMethod=consumer`·요청 모델 해석 확인). 세션은 Hydrogen 4:04–4:39, Neon 6:22–6:58, Carbon 12:51–14:36이다. → [보고서](experiments/063-agy-gemini4/report.md)

**EXP-064 — pi × Upstage Solar Mini 4.5 Preview(파일 시스템 격리, EN 공개 n=2·참고 n=3)·Solar Pro 4·Solar Pro 4 Contributor(EN 각 n=1) 랄프 루프 완주 탐색** (탐색 — 공개 4/4 완주 관측)  
Mini 4.5 Preview(파일 시스템 격리, 추가 실행 2 run) 2/2 iteration 1(429 스로틀링 대기 제외 5:49·6:52, 기록값 5:49·7:29), Pro 4 iteration 2(38:26), Pro 4 Contributor iteration 1(17:22). 비용은 정가 기준 run당 Mini $0.07·$0.13, Pro 4 $1.73, Contributor $0.73(Pro 4 정가 환산). 격리 en-1·2·3(429 4·62·77건)은 스로틀링 때문에 참고 자료로 내렸고 비격리 Mini 4 run은 제외·노출·무효로 공개 지표에서 뺐다. → [보고서](experiments/064-pi-upstage-solar/report.md)

**EXP-065 — pi × Inkling 2 Mini (OpenRouter, PrimeIntellect) 완주 검증 (EN n=3)** (검증)  
3/3 run이 iteration 1에서 완주했다(세션 3:49·4:20·6:12). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고, OpenRouter 청구액은 run당 $0.037–0.075로 공개 단가 환산값과 같았다. → [보고서](experiments/065-pi-inkling2-mini/report.md)

**EXP-066 — pi × Inkling 2 Mini (OpenRouter, PrimeIntellect fast) 완주 검증 (EN n=3)** (검증)  
3/3 run이 iteration 1에서 완주했다(세션 2:37·4:18·3:14). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고, OpenRouter 청구액은 run당 $0.101–0.224로 fast 공개 단가 환산값과 같았다. → [보고서](experiments/066-pi-inkling2-mini-fast/report.md)

**EXP-067 — pi × Upstage Solar Mini 4.5 (정식 출시판) 완주 검증 (EN n=3)** (검증)  
3/3 run이 iteration 1에서 완주했다(세션 6:40·7:13·6:20). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고, HTTP 429와 연결 오류는 0건이었다. 정가 기준 환산 비용은 run당 $0.067–0.138이다(실행 시점 90% 할인가로는 약 $0.007–0.014, 실제 청구 미확인). → [보고서](experiments/067-pi-solar-mini45/report.md)

**EXP-068 — pi × Qwen 4 (qwen4-35b-a3b · qwen4-max) 완주 검증 (EN n=3)** (검증 (M-59 3/3, M-60 3/3))  
두 모델 6 run 모두 iteration 1에서 완주했다(세션 시간 qwen4-35b-a3b 5:20–9:56, qwen4-max 4:23–4:38). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고 API 오류는 0건이었다. 환산 비용은 run당 a3b $0.017–0.032, max $0.27–0.28(캐시 단가 가정 포함, 실제 청구 미확인)이다. → [보고서](experiments/068-pi-qwen4/report.md)

**EXP-069 — Codex × gpt-6.3-astra (effort low) 완주 검증 (EN n=3)** (검증)  
3/3 run이 iteration 1에서 완주했다(세션 2:55·2:39·2:39). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했고, 사용량 한도·스트림 오류는 0건이었다. API 단가 환산 비용은 run당 $0.51–0.58이다(구독 OAuth 실행이라 실제 지출 없음). → [보고서](experiments/069-gpt63-astra-low-codex/report.md)

**EXP-070 — Codex × gpt-6.3-astra (effort medium) 완주 검증 (EN n=3)** (검증)  
3/3 run이 iteration 1에서 완주했다(세션 3:48·3:43·3:55). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했다. 같은 하네스의 effort low(EXP-069)보다 세션 시간·output·모델 요청 수가 모두 컸고 범위가 겹치지 않았다. API 단가 환산 비용은 run당 $0.76–0.85다(구독 OAuth 실행이라 실제 지출 없음). → [보고서](experiments/070-gpt63-astra-medium-codex/report.md)

**EXP-071 — pi × gpt-6.3-astra (thinking low) 완주 검증 (EN n=3)** (검증)  
3/3 run이 iteration 1에서 완주했다(세션 2:21·2:03·2:21). 게이트와 독립 재검증 2회가 모두 13/13·154/154로 일치했다. 같은 모델·effort의 Codex 실행(EXP-069)보다 세션 시간·총 입력·output이 모두 작았고 범위가 겹치지 않았다. API 단가 환산 비용은 run당 $0.38–0.50이다(구독 OAuth 실행이라 실제 지출 없음). → [보고서](experiments/071-pi-gpt63-astra-low/report.md)

**EXP-072 — Antigravity CLI × Gemini Helium (effort high, 구독 인증) 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 전 run `authMethod=consumer`·요청 모델 `gemini-helium-high` 확인). 세션 2:58·2:24·2:31, API 환산 $0.41–0.46(구독 실행이라 실제 지출 없음). → [보고서](experiments/072-agy-gemini-helium-high/report.md)

**EXP-073 — Antigravity CLI × Gemini Helium (effort low, 구독 인증) 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 전 run `authMethod=consumer`·요청 모델 `gemini-helium-low` 확인). 세션 3:19·2:51·2:49, thinking 2.2–3.3K로 high의 약 1/3이었으나 세션 시간은 짧아지지 않았다. API 환산 $0.37–0.49(실제 지출 없음). → [보고서](experiments/073-agy-gemini-helium-low/report.md)

**EXP-074 — Claude Code × Opus 5.6 네이티브 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 모델 필드 26건 전부 `claude-opus-5-6`). 세션 3분 38초–3분 56초, output 22.4–25.1K, API 단가 환산 run당 $1.30–1.39이다(구독 실행, 청구액 아님). 첫 실행 3 run은 superlite 플러그인의 리뷰 서브에이전트(Opus 5.6)가 섞여 참고 자료로 내리고 플러그인을 끈 뒤 재실행했다(D-1). → [보고서](experiments/074-opus56-ralph/report.md)

**EXP-075 — Claude Code × Sonnet 5.6 네이티브 랄프 루프 완주 검증 (EN n=3)** (검증)  
3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 모델 필드 44건 전부 `claude-sonnet-5-6`). 세션 3분 11초–4분 33초, output 24.8–30.0K, API 단가 환산 run당 $0.70–0.85이다(구독 실행, 청구액 아님). 첫 실행 3 run은 superlite 플러그인의 리뷰 서브에이전트(Opus 5.6)가 섞여 참고 자료로 내리고 플러그인을 끈 뒤 재실행했다(D-1). → [보고서](experiments/075-sonnet56-ralph/report.md)

**EXP-076 — pi × 로컬 Qwen 4 (Basalt, RTX 5060 Ti 16GB) 완주 검증 (EN n=3)** (검증)  
16GB 소비자용 GPU 한 대에서 실행한 양자화 모델이 3/3 모두 iteration 1에 완주했다(게이트와 독립 재검증 2회 모두 13/13·154/154). en-1은 다른 클라이언트가 엔진을 함께 써서 시간을 참고 자료로 내리고 1 run을 추가했다(D-1, 추가 run도 완주). 엔진을 단독으로 쓴 3 run의 세션은 3분 06초–3분 50초, output은 24.1–31.8K이다. API 과금은 없고 전력 비용은 측정하지 않았다. → [보고서](experiments/076-pi-qwen4-local-basalt/report.md)

<!-- RESULTS:END -->

### 종합 인사이트 (2026-09-21 정정 반영)

- EXP-001의 PTE/Ralph 토큰 대리지표 비율은 정정 후 8.27배다. 채점 정본이 달라 동일 품질의 비용 비교로 해석하지 않는다.
- EXP-003은 22.45% 감소로 사전 30% 기준 미달이다. EXP-004의 두 배 변동 및 효과 없음 해석은 철회했다.
- 최근 첫 iteration 완주는 해당 조건의 구현 가능성 증거다. 반복 루프의 추가 기여와 실무 유지보수 성능은 별도 평가가 필요하다.
- n=3 성공·다른 시점의 시간 차이로 일반 순위나 모델·하네스의 인과 효과를 확정하지 않는다. 구독 실행의 비용 미측정은 무료를 뜻하지 않는다.

9. **DeepSeek V4.1-Flash는 직결 표준을 무조정으로 통과하며 전 조건 최속 대역·최저 비용 프로파일을 보였다 (EXP-025).** env 3요소 치환만으로 Flash·V4-Pro 모두 EN·KO 각 3/3, 총 12/12 iter 1 완주(응답 model 필드 전수 유지). Flash EN 4.6–6.0분·run당 환산 약 $0.1(캐시 히트 입력 $0.006/M)로 Codex×sol(5.3–10.0분)보다 아래 대역이고, Pro는 12–16분·약 $0.5로 output이 1.5배. 시점·하네스 교락으로 속도·비용 우위는 확정하지 않으며, 직결 재사용성 사례(4사째)와 프로파일 기록으로 남긴다.
10. **Opus 5.5는 네이티브 하네스를 모델 ID 교체만으로 통과하며 네이티브 Claude 조건 중 최단·최저 산출 프로파일을 보였다 (EXP-026).** EN·KO 각 3/3, 총 6/6 iter 1 완주(재검증 각 2회 일치). 6 run 중 5개가 4.0–4.2분·output 약 20K로 Fable 5.1(6.2–7.8분·28.7–35.8K)과 Opus 5(8.9–17.6분·39–49K) 분포 아래에 있고, KO에서도 같은 대역을 유지했다. 8항의 해석(산출량 확대는 Opus 5 고유 특성)과 부합한다. 단 시점·CLI 버전이 다른 기준선과의 병치이며 n=3 관측이므로 속도 우위는 동시기 교차 재측정 전까지 확정하지 않는다. (EXP-031에서 Sonnet 5.5가 이 최단·최저 기준을 다시 갱신했다 — 15번 참조.)
11. **GPT-6 계열 3개 모델(astra·sol·luna) 모두 Codex 하네스에서 모델 ID 치환만으로 완주했다 (EXP-021·027).** sol·luna 각 3/3 iter 1 완주(응답 model 필드 전수 일치). sol은 3 run 모두 4.8–5.2분·output 약 11K로 산포가 작았고, luna는 5.4–10.0분·output 13.4–21.5K로 "fast" 포지셔닝과 달리 이 과제에서 sol보다 짧은 run이 없었다. astra(EXP-021, 7분대)와는 시점·CLI 버전이 달라 모델 차이로 단정하지 않는다. EXP-027은 신규 모델 벤치마크 절차를 묶은 `ralph-model-benchmark` 스킬의 첫 적용이다.
12. **Sonnet 5도 네이티브 하네스에서 EN·KO 모두 완주했지만, 같은 하네스의 상위 모델보다 느리고 출력이 많았다 (EXP-028).** EN 3/3·KO 3/3 완주(응답 model 필드 전수 `claude-sonnet-5`). 5 run은 iteration 1에 끝났고, en-1은 에이전트가 스캐폴딩·테스트 준비·구현을 3개 iteration으로 나눠 iteration 3에 완주했다(반려 없음). 세션 11.2–16.8분·output 57.6–73.7K로 Opus 5.5(EXP-026, 4.0–8.4분·18.6–28.2K)·Fable 5.1(EXP-023)의 관측 범위보다 위다. 측정일·Claude Code 버전이 달라 모델 단독 차이로 단정하지 않는다.
13. **제3의 하네스 pi도 변환 계층 없이 오픈웨이트 계열 3개 모델로 완주했다 (EXP-029).** pi coding agent를 각 제공자의 OpenAI 호환 엔드포인트에 직결해 kimi-k3·qwen3.8-max·deepseek-flash 각 EN 3/3, 총 9/9 완주했다(응답 model 필드 전수 일치, 하네스 트러블슈팅 0건). 8 run은 iteration 1에 끝났고, qwen-en-1은 채점 포트를 외부 프로세스가 점유해 iteration 5로 기록됐다(iteration 1 코드도 재채점 통과). 세션은 flash 1.9–4.1분(D-3 재실행 반영), kimi 9.5–9.9분, qwen 15.6–29.0분이다. 같은 모델의 이전 Claude Code 직결 run(EXP-013·014·025)과는 하네스와 API 형식(Anthropic 호환 대 OpenAI 호환)이 함께 달라 차이를 pi의 효과로 분리하지 않는다. 이로써 랄프 루프 벤치마크는 Claude Code·Codex·pi 세 하네스에서 같은 절차로 재현된다.
14. **pi는 제조사 기준 모델에서도 완주했다 (EXP-030).** pi로 Opus 5.5(Anthropic API 키 직결)와 gpt-6-sol(ChatGPT OAuth)을 돌려 각 EN 3/3, 6 run 모두 iteration 1에 완주했다. 세션은 Opus 5.5 3.1–4.9분, gpt-6-sol 4.2–5.6분으로 네이티브 에이전트 기준선(EXP-026 Claude Code 4.0–8.4분, EXP-027 Codex 4.8–5.2분)과 범위가 겹쳤고, output은 pi 쪽이 낮았다(Opus 5.5 16.6–19.8K 대 18.6–28.2K, gpt-6-sol 7.0–8.6K 대 10.4–11.0K). 에이전트와 API 경로(시스템 프롬프트·도구·thinking 전달 방식·캐시 TTL)가 함께 달라 이 차이는 조합 전체의 차이이며 pi의 효과로 단정하지 않는다.
15. **Sonnet 5.5는 네이티브 하네스에서 지금까지의 Claude 조건 중 가장 짧은 경로로 완주했다 (EXP-031).** EN 3/3·KO 3/3, 6 run 모두 iteration 1 완주(재검증 각 2회 일치, 응답 model 필드 전수 `claude-sonnet-5-5`). 세션 2.5–4.2분·output 15.2–20.9K·API 호출 16–24회로 같은 네이티브 하네스의 Opus 5.5(4.0–8.4분·22–41회)·Fable 5.1·Sonnet 5(11.2–16.8분·82–140회) 분포 아래에 있고, 6 run 모두 Read/Write/Edit 없이 Bash만으로 파일을 작성했다. 직전 세대 Sonnet 5와의 차이가 크지만 측정 날짜·Claude Code 버전·하네스 포트 주입(이번 실험부터 빈 포트를 `PORT`로 주입)이 함께 달라 모델 단독 효과로 단정하지 않는다.
16. **pi × Sonnet 5.5는 이 리포에서 가장 짧은 완주 세션을 기록했다 (EXP-032).** (최단 기록은 EXP-054에서 갱신 — 21번) pi로 Sonnet 5.5(Anthropic API 키 직결)를 돌려 EN 3/3, 전부 iteration 1에 완주했다(재검증 각 2회 일치, 응답 model 필드 전수 `claude-sonnet-5-5`). 세션 1.8–3.2분(최단 1분 49초)·output 10.9–14.7K로 같은 날 네이티브 Claude Code × Sonnet 5.5(EN 2.9–4.2분·15.2–20.0K)보다 짧고 적었다. pi 0.87.1 내장 목록에 이 모델이 없어 내장 Sonnet 5 정의를 복사한 사용자 정의 항목으로 호출했고, 에이전트·thinking 전달·캐시 TTL도 함께 달라 이 차이를 pi 단독 효과로 단정하지 않는다.
17. **Gemini(gemini-3.8-flash)도 Antigravity CLI와 pi 두 하네스에서 완주했지만, 다른 Flash급 모델보다 세션이 길었다 (EXP-035·036).** Gemini API 키로 Antigravity CLI(agy 1.3.1, effort high)와 pi(thinking high)를 각 EN 3/3, 총 6/6 완주했다. agy는 run 1·2가 iteration 1에, run 3은 에이전트가 직접 실행한 하네스 채점기가 agy 프로세스를 종료시켜 iteration 2에 완주했다. 세션은 agy 15.5–22.4분, pi 13.1–15.6분이고, run당 모델 응답이 100–192회로 pi × deepseek-flash(EXP-029, 25–40회·1.9–4.1분)보다 훨씬 많았다. 두 실험에서 run 디렉터리가 하네스 디렉터리 안에 있어 에이전트가 채점기·이전 run 기록에 접근할 수 있다는 구조 문제가 드러났고(EXP-029 세션 3개에서도 확인), 후속으로 분리가 필요하다.
18. **Haiku 5.5는 네이티브 하네스에서 완주했고, 공개 단가 환산 비용이 Claude 계열 조건 중 가장 낮았다 (EXP-037).** EN 3/3 완주(run 2·3은 iteration 1, run 1은 iteration 1이 스캐폴딩 후 완료 선언 없이 끝나 iteration 2). 재검증 각 2회 일치, 응답 model 필드 전수 `claude-haiku-5-5`. 세션 5.1–7.9분·output 49.0–57.6K·API 호출 38–59회로 Sonnet 5.5(EXP-031)보다 길고 많았지만, 단가가 Sonnet 5.5의 1/20이라 run당 환산은 $0.06–0.16(중앙값 $0.09)이다. 이 값은 프롬프트 100K 초과 요청의 5배 단가를 포함한다. 이 실험은 셸에 export된 API 키 때문에 구독이 아니라 API 키로 실행됐다(D-1). 그래서 실제로 과금됐고 캐시가 5분 TTL이었으며, 구독으로 실행한 다른 네이티브 조건과 인증 방식이 다르다. 비격리 조건이라 run 1은 노출된 context7 MCP를 호출했다. 날짜·CLI 버전 교락이 있어 우열로 확정하지 않는다.
19. **pi × Haiku 5.5도 3/3, 전부 iteration 1에 완주했다 (EXP-038).** 같은 날 Claude Code × Haiku 5.5(EXP-037)와 output(50.0–55.4K)·호출 수(38–46회)가 비슷한 범위였고, 세션은 5.4–5.9분으로 산포가 작았다. 시작 프롬프트가 약 3K로 Claude Code(약 32K)보다 작아 100K 초과 요청이 3건뿐이었고, 환산 비용은 run당 $0.05–0.09다. run 1에서는 에이전트가 `pgrep -fl`로 같은 머신의 다른 프로세스 명령줄을 출력해 그 안의 비밀값이 세션 기록에 남았다(D-1, 보관본은 마스킹). 환경 변수 제거만으로는 에이전트가 다른 프로세스 정보를 읽는 것을 막지 못한다.
20. **DGX Spark 1대에 올릴 수 있는 오픈 웨이트 모델에서 처음으로 완주 실패와 제공자 계측 결함이 나왔다 (EXP-042·043·044).** pi × Bedrock gpt-oss-120b는 20분 상한에서 0/3이었다(EXP-043). 포그라운드 서버 실행에 따른 정체와 미완성 코드 커밋이 반복됐고, 상한 밖까지 약 120분을 더 실행해도 통과하지 못했다. Claude Code × DashScope 직결 Qwen 3종(EXP-042)은 flash 2/2·q27 1/1·coder 1/2 완주 후 중단했다. DashScope Anthropic 호환 엔드포인트가 usage에서 tool_result 토큰을 빼고 보고해 자동 압축이 작동하지 않았고, 입력 한도가 작은 qwen3-coder-next는 400 오류를 반복하며 2 run에 환산 하한 약 $89를 썼다. 같은 엔드포인트를 쓴 과거 실험(EXP-013·016·017)의 토큰 수치는 재점검이 필요하다. EXP-044(pi × Qwen 3종)는 첫 run에서 중단했다. 이 묶음부터 run 상한을 4시간에서 20분으로 줄였으므로 완주율을 이전 실험과 직접 비교하지 않는다. 이후 pi × qwen3.8-27b(EXP-045, 30분 상한)는 3/3을 iteration 1에서 완주했다(세션 8.8–12.1분, 환산 run당 약 $0.22–0.24). 같은 27b가 Claude Code 직결(EXP-042)에서 25.3분·$1.29였던 것보다 짧고 저렴했지만, 하네스·API 형식·시점이 함께 다른 조합 차이이며 n이 작다.
21. **Codex × gpt-6.1-terra가 pi × Sonnet 5.5의 최단 기록보다 짧은 완주 세션을 냈다 (EXP-054).** Codex CLI 0.164.0(ChatGPT 구독 OAuth, effort medium, PROMPT v2)으로 gpt-6.1-terra를 돌려 EN 3/3, 전부 iteration 1에 완주했다(재검증 각 2회 일치, 응답 model 필드 전수 `gpt-6.1-terra`). 세션 1분 40초–2분 10초·output 6.3–7.2K로 16번의 EXP-032(최단 1분 49초)보다 짧고, 공개 API 단가 환산 run당 $0.09–0.12다(구독이라 청구 없음). 같은 Codex 하네스의 gpt-6.1-sol(EXP-033, 6–10분)보다 크게 짧지만 Codex 버전(0.160.0→0.164.0)·클라이언트 모델 메타데이터(fallback→등록값)·PROMPT(v1→v2)가 함께 바뀌어, 이 차이를 모델 차이로 단정하지 않는다. 하네스·모델이 다른 EXP-032와의 순서도 n=3 관측값일 뿐 순위로 해석하지 않는다.
22. **같은 모델도 하네스의 시스템 지침에 따라 "한 번에 끝내기"와 "루프로 나눠 끝내기"가 갈렸다 (EXP-054·055·056·057).** gpt-6.1-terra는 Codex(EXP-054)에서 3/3 iteration 1에 완주했지만, pi 정본 조건(EXP-055)에서는 iteration마다 기능 묶음 하나만 구현·커밋하고 스스로 턴을 끝내 iteration 6·5·7회(4–5분)에 완주했다. 정본 PROMPT의 "pick the single most important remaining piece of work … and do it"을 한 번 실행에 작업 하나로 읽은 것으로 보이며, PROMPT v1로 되돌려도(EXP-056, n=1 중단) 같았다. Codex 기본 지침에는 "Autonomy and persistence" 절이 있고 pi 기본 시스템 프롬프트에는 없다. pi에 그 요지를 옮긴 113단어 지침을 `--append-system-prompt`로 덧붙이자(EXP-057) 같은 날 같은 조건에서 3/3 iteration 1·1분 38초–1분 47초로 바뀌었다. 같은 pi에서 Sonnet 5.5·gpt-6.1-sol은 지침 없이도 iteration 1에 끝냈으므로, 이 행동은 모델과 하네스 지침의 조합에서 나온다. 랄프 루프는 이런 모델에서도 진척을 이어 받아 완주시켰다(루프 기여 관측). EXP-057은 실행 당시 비정본 스택이었으나, 2026-10-28 사용자 결정으로 같은 지침이 pi 정본이 되어 새 pi 정본 조건의 첫 결과가 되었다. 지침 추가 전 pi 결과(EXP-029–056)와 비교할 때는 지침 유무를 교란 변수로 적는다.
23. **제공자 서빙 속도가 모델 능력보다 먼저 완주를 막은 첫 사례가 나왔다 (EXP-061).** pi × K-EXAONE 2.5(EXAONE API, 무료·OpenAI 호환 직결)는 출력 속도가 약 20 tok/s(reasoning_effort max·high 동일)였다. pi는 응답이 끝나야 세션을 기록하므로 긴 응답 하나가 정체 감시에 걸렸고, 정본 상한(20분·300초)에서는 첫 run의 두 iteration이 모두 정체 종료되어 중단했다. 상한을 60분·900초로 완화해도 0/3이었고 최고 run도 4/13 파일에 머물렀다. 429는 0건이었다. 정체 응답의 내용이 남지 않아 긴 생성과 스트림 멈춤을 구분하지 못했으므로, 이 결과는 해당 시점 서빙 조건에서의 관측이며 모델 능력의 한계로 단정하지 않는다.
24. **Gemini 4 세 모델(Carbon·Neon·Hydrogen)은 Antigravity CLI의 구독 인증 경로로 모두 첫 iteration에 완주했고, 같은 세대 안에서도 소요 시간이 약 3배 차이 났다 (EXP-063).** agy 1.5.14(effort high, Google 계정 구독 인증)에서 세 모델이 각 EN 3/3, 총 9/9를 iteration 1에 완주했다. 세션은 Hydrogen 4:04–4:39, Neon 6:22–6:58, Carbon 12:51–14:36이었다. Carbon은 output·thinking 토큰이 다른 두 모델의 약 1.5–2배였고, 응답당 모델 대기도 28–41초로 Hydrogen(7–9초)보다 길었다. 모델 대기 1초당 output은 Carbon 약 70–76, Hydrogen 약 188–207토큰이었다. 구독 실행이라 청구는 없고, 공개 단가 환산은 run당 Hydrogen 약 $0.5, Neon·Carbon 약 $0.9다. EXP-035(agy × gemini-3.8-flash, 15.5–22.4분)보다 짧았지만 agy 버전·인증 경로·PROMPT 버전이 함께 달라 모델 차이로 단정하지 않는다.
25. **추론 강도(effort)를 바꿔도 완주 결과는 같았고, 시간·비용에 미치는 효과는 모델마다 달랐다 (EXP-069·070·072·073).** 같은 하네스에서 effort만 바꾼 두 쌍이 모두 3/3 첫 iteration에 완주했다. Codex × gpt-6.3-astra는 low에서 medium으로 올리자 세션이 약 1.4배(2:39–2:55 → 3:43–3:55), API 환산 비용이 약 1.5배가 됐고 범위가 겹치지 않았다. 추론 토큰은 medium에서도 run당 200개 미만이어서, 늘어난 몫은 일반 출력과 입력에서 왔다. agy × Gemini Helium은 high에서 low로 낮추자 thinking이 약 1/3, output이 약 20% 줄었지만, 모델 응답 횟수가 늘어 세션 시간(2:24–2:58 대 2:49–3:19)과 환산 비용은 범위가 겹쳤다. 따라서 이 과제에서 effort를 낮추면 완주를 잃지 않았지만, 시간·비용 절감은 모델에 따라 있거나 없었다. 각 조건은 3 run이다.
26. **16GB 소비자용 GPU 한 대에서 실행한 양자화 모델도 이 과제를 첫 iteration에 완주했다 (EXP-076).** pi로 로컬 Qwen4-35B-A3B(3.0bpw, Basalt 0.11.0, RTX 5060 Ti 16GB, 컨텍스트 131,072)를 돌려 EN 3/3 완주했다(재검증 각 2회 일치). 첫 run은 다른 클라이언트가 엔진을 함께 써서 시간을 참고 자료로 내리고 1 run을 추가했으며, 추가 run도 완주했다. 엔진을 단독으로 쓴 3 run은 세션 3분 06초–3분 50초·output 24.1–31.8K였다. 컨텍스트가 사전 점검 기준(200K)보다 작았지만 최대 프롬프트는 57K 이하였다. 시작 프롬프트가 작은 pi에서 나온 결과이므로 다른 하네스에 그대로 적용하지 않는다. 같은 모델의 DashScope 실행(EXP-068, 5.3–9.9분)보다 짧았지만 양자화·엔진·샘플링·시점이 함께 달라 원인을 귀속하지 않는다. API 과금은 없었고 전력 비용은 측정하지 않았다.

## 실험 라이프사이클

1. `templates/experiment-readme.md`를 복사해 `experiments/NNN-이름/README.md`에 실험 설계 작성 (가설, 조건, 측정 방법, 성공 기준)
2. 조건별로 세션 수행, 세션 로그·측정 결과를 `runs/<조건명>/`에 저장
3. `report.md`에 토큰 차이 분석과 결론 작성 — 헤더에 `- 가설: [코드](...) — ...`와 `- **판정: ...** — <핵심 요약>` 형식을 지킨다 (README 자동 생성이 이 두 줄을 파싱)
4. `hypotheses/catalog.md`의 상태 갱신 (미실험 → 진행중 → 검증/기각)
5. `scripts/readme_i18n.json`에 새 실험의 영·일·중 번역(제목·가설·판정·요약)을 추가한다 — 누락 시 해당 언어 README에는 한국어 원문이 들어가고 스크립트가 경고한다
6. `report.md` 커밋 시 pre-commit 훅이 4개 README(ko/en/ja/zh-CN)의 실험 결과 섹션을 자동 갱신한다. 새로 클론했다면 최초 1회 `git config core.hooksPath hooks` 실행 (수동 갱신: `python3 scripts/update_readme_results.py`)

## 디렉토리 구조

```
├── ideation.md            # 최초 아이디에이션 (원본 유지)
├── ROADMAP.md             # 단계별 로드맵
├── hypotheses/catalog.md  # 가설 카탈로그 + 실험 상태 표
├── experiments/           # 실험 단위 디렉토리 (NNN-이름/)
│   └── 001-ralph-vs-plan-then-execute/
├── tasks/                 # 공통 과제 스펙 (조건 간 재사용)
│   └── realworld-backend/
├── templates/             # 실험 설계·보고서 템플릿
├── scripts/               # 측정·집계 래퍼 스크립트
└── docs/specs/            # 설계 문서
```
