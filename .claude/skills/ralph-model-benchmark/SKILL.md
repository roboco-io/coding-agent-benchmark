---
name: ralph-model-benchmark
description: Use when a new LLM model, model variant, or coding agent/harness is released and needs to be benchmarked in this repo's Ralph loop RealWorld backend task (완주 검증, 새 모델 벤치마크, EXP-NNN 추가), or when re-running an existing condition for comparison.
---

# 랄프 루프 모델 벤치마크

## 개요

새 모델·에이전트를 **기존 실험과 같은 과제·프롬프트·채점기·루프 규칙**으로 돌려 비교 가능한 결과를 만든다. 정본(EN/KO PROMPT, Hurl 13파일)과 공통 스크립트는 이 스킬의 `assets/`·`scripts/`에 있으며, 실행 시 `$HOME/experiments/ralph-expNNN`으로 복사·해시 검증되어 고정된다. 실험 품질 규칙은 `docs/experiment-quality-rules.md`가 정본이며 이 스킬은 그 절차를 실행 가능한 형태로 묶은 것이다.

**PROMPT 정본 버전 (2026-10-25)**: 현재 `assets/PROMPT-{en,ko}.md`는 **v2**다. v1(EXP-001–052)에 작업 지침 한 줄 — 하네스가 `PORT`를 지정하며 서버와 모든 로컬 확인(curl, Hurl)이 그 포트를 써야 한다 — 을 추가했다(사용자 지시, 근거: EXP-052 포트 8000 가정 대기 루프로 정체 4회·미완주 1). v1 원문은 `assets/PROMPT-{en,ko}.v1.md`에 보존한다. v2 실험은 설계 문서·보고서에 PROMPT 버전을 적고, v1 실험과 비교할 때는 PROMPT 차이를 교란 변수로 명시한다. 과거 조건을 v1으로 재현할 때만 v1을 쓴다.

**pi 정본 지속 실행 지침 (2026-10-28)**: `HARNESS=pi`는 `assets/pi-persistence.md`를 `--append-system-prompt`로 덧붙이는 것이 정본이다(`PI_PERSISTENCE=on` 기본, 해시는 `checksums.md5`로 검증). pi 기본 시스템 프롬프트에 지속 지침이 없어, 정본 PROMPT의 "pick the single most important remaining piece of work … and do it"을 한 번 실행에 작업 하나로 읽는 모델(gpt-6.1-terra)이 iteration마다 턴을 끝냈다(EXP-055, 사용자 지시로 정본화, 근거 EXP-057). smoke.sh가 주입을 확인한다(모델 자기보고는 신뢰하지 않음). 정본 파일과 smoke마다 새로 만든 암호 단어 파일을 같은 플래그로 함께 덧붙여, 모델이 암호 단어를 답하고 정본 파일에 `Could not read` 경고가 없으면 통과다. 정본 파일 내용은 해시 검증이 보장한다. 2026-12-15 이전의 지침 고유 문장 완성 탐침은 기록용으로만 남겼다. gpt-6.3-astra는 지침이 전달된 상태에서도 시스템 지침 인용 요청에 `NONE`으로 답해 거짓 실패를 냈다(EXP-071 Phase 0). `PI_PERSISTENCE=off`는 EXP-029–056 pi 조건 재현용이며, 그 결과와 비교할 때 지침 유무를 교란 변수로 적는다. 추가 지침이 필요하면 `PI_APPEND_SYSTEM_PROMPT`를 쓰되 비정본으로 사전 등록한다.

## 하네스 선택

| 모델 제공 형태 | HARNESS | 근거 실험 |
|---|---|---|
| Anthropic 모델 | `claude-native` | EXP-023/026 |
| 제공자가 Anthropic 호환 `/v1/messages` 제공 | `claude-direct` | EXP-013/014/020/025 |
| OpenAI 계열(Responses API만 제공) | `codex` | EXP-011/021 |
| pi coding agent (제공자 OpenAI 호환 등, pi 내장 또는 `models.json` provider) | `pi` | EXP-029 |
| Google Gemini를 Antigravity CLI(`agy`)로, Gemini API 키 사용 | `agy` | EXP-035 |
| Google Gemini를 Antigravity CLI(`agy`)로, Google 계정 구독 인증 | `agy` + `AGY_AUTH=subscription` | EXP-063 |
| 위 어느 것도 아님 | 대상 제외 또는 설계에 변환 계층 사유·계측 한계 사전 등록 | CLAUDE.md 하네스 규칙 |

ccr 등 변환 계층은 기본 금지다 (tool call 인자 훼손·usage 유실 사례).

## 절차

1. **사전 조사**: 모델 ID를 추측하지 않는다. 제공자 모델 목록(예: `GET /v1/models`, `~/.codex/models_cache.json`)에서 정확한 ID·추론 설정·컨텍스트를 확인한다. 사용자가 말한 이름이 목록에 없으면 멈추고 `AskUserQuestion`으로 확인한다. **같은 단계에서 모델별 입력 컨텍스트 한도·최대 출력·과금 체계(입력/출력/캐시 단가, 입력 길이 구간 단가, 구독 여부)를 제공자 문서·모델 목록 API·직접 측정으로 확인하고 출처·확인일과 함께 `model-specs.json`으로 작성한다**(형식: `scripts/preflight.py` 주석, 예시: `assets/model-specs.example.json`). 확인하지 못한 값은 추정하지 않고 사용자에게 알린다.
2. **언어 조건**: 사용자가 따로 지시하지 않으면 **영문(EN) PROMPT만** 실행한다(`LANGS="en"`, 2026-10-03 사용자 지시). 한국어(KO)는 사용자가 명시적으로 요청한 경우에만 추가한다.
3. **설계 문서**: 다음 번호로 `experiments/NNN-<slug>/README.md`를 `templates/experiment-readme.md`로 작성한다. 질문 유형(완주 가능성 등), 조건, 반복 수, 상한, 판정 기준(예: 검증 3/3 / 부분 검증 1–2/3 / run 단위 보류)을 **실행 전에** 고정하고 `hypotheses/catalog.md`에 가설을 등록한다.
4. **하네스 생성**: `scripts/bench.env.example`을 복사해 채운 뒤(**`MODEL_SPECS`·`RUN_BUDGET_USD`·`EXP_BUDGET_USD` 필수**) `bash .claude/skills/ralph-model-benchmark/scripts/setup.sh <bench.env>`.
4-1. **실행 전 점검·사용자 승인 (필수, 2026-10-10 사용자 지시)**: setup이 `preflight.py`로 `preflight-report.md`를 만든다 — 조건별 입력 한도 적합성(과거 완주 run 최대 프롬프트 p90 153K·최대 174K 기준: 256K 이상 적합, 200K 이상 주의, 미만 부적합), 단가·구간 단가, run당·실험 전체 추정 비용(p50/p90), 최악 총액. **이 보고서를 사용자에게 보여 주고 `AskUserQuestion`으로 진행 여부를 묻는다.** 사용자가 진행을 고른 경우에만 `bash ~/experiments/ralph-expNNN/approve.sh "<답변 원문>"`. 승인 기록이 없거나 승인 뒤 `bench.env`·`model-specs.json`이 바뀌면 smoke.sh·run-all.sh가 실행을 거부한다(API 호출 전 차단). 보고서와 승인 기록은 `runs/`에 보관한다.
5. **Phase 0**: `bash ~/experiments/ralph-expNNN/smoke.sh` — 조건 전부 PASS여야 기동(`claude-direct`는 usage 정확도 점검 `usage_probe.py` 포함). 결과와 CLI·hurl 버전(에이전트 클라이언트 버전은 `claude --version`·`codex --version`·`pi --version` 출력 그대로, 변환 계층이 있으면 그 버전도), 노출된 지침·스킬·MCP(`claude-native`는 비격리)를 `runs/phase0.md`에 기록.
6. **기동**: `nohup caffeinate -is bash ~/experiments/ralph-expNNN/run-all.sh >/dev/null 2>&1 &`. 순차 실행이며 다른 실험과 동시 실행 금지. 진행은 `orchestrator.log`·`metrics-*.csv`·`cost-guard.csv`(30초 간격 추정 비용)로 확인하고 개입하지 않는다. 단, 같은 API 오류가 반복되는 등 이상 징후가 보이면 원인 조사 전에 먼저 멈추고 사용자에게 알린다.
7. **독립 재검증**: 완주 run마다 `bash ~/experiments/ralph-expNNN/measure.sh ~/experiments/ralph-expNNN/app-<run>`을 2회 실행해 `13,154`를 확인하고 `recheck.csv`로 남긴다.
8. **usage 집계**: `codex` → `python3 ~/experiments/ralph-expNNN/usage_codex.py ~/experiments/ralph-expNNN <run>...`; Claude 계열 → `python3 scripts/aggregate_tokens.py --json <dir>` (message.id dedup; `<dir>`는 claude-direct면 `sessions-<run>/*/`, claude-native면 `sessions-<run>/`); `pi` → `python3 ~/experiments/ralph-expNNN/usage_pi.py ~/experiments/ralph-expNNN <run>...` (responseId dedup, 실행 시 `-nc -ns -ne -np -na`로 상위 AGENTS.md/CLAUDE.md·스킬 비노출); `agy` → `python3 ~/experiments/ralph-expNNN/usage_agy.py ~/experiments/ralph-expNNN <run>...` (transcript 합계, 결과 JSON과 대조). 결과는 **토큰 대리지표**이며 청구 비용이 아니다.
9. **보관(마스킹 선행)**: 리포에 넣기 전에 `python3 scripts/redact_keys.py <복사본 디렉터리>`로 비밀값을 마스킹하고 `git ls-files` 대상 아카이브에 키 패턴이 없는지 확인한다 (EXP-036 D-3). `bench.env`, 스크립트, `metrics-*.csv`, usage CSV, `orchestrator.log`, `phase0.md`, `recheck.csv`, 로그(`gzip`)를 `experiments/NNN-*/runs/`로 복사한다.
10. **보고·동기화**: `templates/report.md`로 `report.md` 작성 후 report.md 헤더에 `- 클라이언트: <예: Codex CLI 0.160.0>` 줄을 쓴다(run별로 버전이 다르면 run을 병기하고, 세션 jsonl의 `version`·`cli_version`과 대조하며, 기록이 없으면 추정하지 않고 `미기록`). CLAUDE.md "실험 종료 시 필수 절차" 1–5(i18n·README 재생성·catalog·ROADMAP·대시보드)를 그대로 수행한다.
11. **로컬 정리**: 보관·재검증·보고가 끝나면 `bash ~/experiments/ralph-expNNN/cleanup.sh ~/experiments/ralph-expNNN`. lockfile이 있는 `node_modules`와 격리 HOME의 패키지 캐시만 지운다(전체 용량의 약 95%). 코드·`.git`·세션·로그·metrics는 보존하고 삭제 목록은 `cleanup.log`에 남는다. 재채점이 필요하면 해당 app에서 `npm ci` 후 `measure.sh`(EXP-036에서 복원 확인).

## metrics CSV

`iter,종료시각,exit,성공 hurl 파일 수,실행 요청 수,완료 선언,게이트` — 게이트 `pass`만 완주. 에이전트의 `.ralph-done` 선언은 채점기가 13/13이 아니면 `rejected`로 삭제된다. `timeout,<시각>` 행은 wall-clock 상한 도달. exit `124`는 정체 감시(`STALL_SEC`, 기본 300초)가, `125`는 run 상한(`MAX_SEC`, 기본 1200초)이, `126`은 비용 상한이 진행 중 iteration을 종료한 것이다. `budget,<시각>` 행은 비용 상한으로 run을 멈춘 것이다(`watchdog.sh`, 로그에 `watchdog:` 줄). 종료된 iteration도 채점하고 루프는 계속된다.

## 흔한 실수

| 실수 | 결과 | 대응 |
|---|---|---|
| 입력 한도·과금 체계를 확인하지 않고 기동 | 작은 컨텍스트 모델(qwen3-coder-next 204,800)이 한도에 닿아 400 반복·구간 최고 단가 과금(EXP-042), 128K급 gpt-oss 0/3(EXP-043) | `model-specs.json` 작성 → preflight 보고서 → AskUserQuestion 승인 → `approve.sh`. 승인 없으면 smoke·run-all 거부 |
| 비용 상한을 사후 집계로만 둠 | 제공자 usage 누락으로 자동 압축이 멈춘 coder 2 run이 약 $92 과금(EXP-042, 청구 $94.22) | `RUN_BUDGET_USD`·`EXP_BUDGET_USD` 필수 — 하네스가 30초마다 추정해 초과 시 종료(exit 126)·`budget-stop`. claude-direct는 smoke의 `usage_probe.py` 통과 필수 |
| `cost-guard.csv`가 0만 기록하는데 그대로 둠 | 빈 `PRICE_IN`으로 `cost_guard.py`가 예외 → driver가 0으로 삼켜 비용 상한 무력화 (EXP-045 D-1) | 수정 후 driver는 추정 실패 시 run을 멈추고(fail-closed, `cost-guard.err`), smoke가 조건마다 `cost_guard.py`를 실행해 점검. 실행 중 추정이 계속 0이면 즉시 확인 |
| PATH의 `hurl` 사용 | npm shim이 실 Hurl을 가려 0건 통과 오검(EXP-020) | measure.sh의 절대 경로 유지 |
| 오래된 `auth.json` 사본 재사용 | Codex 401 (EXP-021) | setup.sh가 매번 `~/.codex/auth.json` 최신본 복사 |
| pi OAuth provider(`openai-codex` 등) 자격증명 누락 | 격리 `pi-agent`에 인증 없음 → 실행 실패 | setup.sh가 매번 `~/.pi/agent/auth.json` 최신본을 `$BASE/pi-agent/auth.json`(600)으로 복사 (EXP-030). 사전에 `pi auth check --provider <p>` ready 확인 |
| 공유 설정 디렉터리에서 실행 | 이전 세션·메모리 교란, usage 범위 혼입 (EXP-007) | `codex-home`/`claude-config` 격리, run별 `sessions-<run>` 분리 |
| 프롬프트 수정·재작성 | 기존 실험과 비교 불가 | `assets/` 정본만 사용, 해시 불일치 시 setup 중단 |
| 미인식 모델의 200k 창 제한 | 컨텍스트 조기 차단 | `claude-direct`는 `CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT=1` 포함 |
| 포트를 고정(3000 등)해 채점·서버 기동 | 외부 프로세스(VS Code 확장 등)가 점유한 포트로 채점 요청이 가 거짓 음성 기각 (EXP-029 D-1) | 포트를 고정하지 않는다. driver·measure가 40000–49999 빈 포트를 골라 `PORT`로 주입하고, 채점은 리포 소속 프로세스가 실제 LISTEN한 포트로만 한다(EXP-031). 외부 프로세스는 종료하지 않는다. 앱이 `PORT`를 무시하고 점유 포트에 고정 바인딩해 실패하면 산출물 결함으로 판정한다 (2026-10-10 사용자 지시) |
| iteration 종료 후 metrics 행이 수 분째 안 생김 | 채점기 정리 누락으로 driver 대기 (EXP-027 D-1: 상대 경로 watcher 트리) | `hurl-last.log`로 채점 완료 확인 → 잔존 서버 트리 종료 → `runs/deviations.md`에 기록. 세션 시간은 로그 start/end로 산정 |
| `~/.zsh_secrets` 전체를 에이전트 환경에 export | 에이전트의 `env` 출력으로 키가 세션 로그·아카이브에 남음 (EXP-036 D-3, EXP-029 아카이브에서도 발견) | `key_env.sh`의 `load_secrets`로 필요한 키만 노출(pi: `PI_KEYMAP` 대상+`PI_KEEP_ENV`), 보관 전 `redact_keys.py` |
| run 디렉터리가 하네스 디렉터리 안에 있음 | 에이전트가 `../measure.sh`·이전 run 로그를 읽거나 실행 → agy 강제 종료(EXP-035 D-1), run 간 정보 노출(EXP-036 D-2), 이전 run 코드 복사(EXP-064 D-6). 하네스 밖으로 옮겨도 `~/experiments` 전체 검색으로 찾아 복사(EXP-064 D-8) | 세션 기록에서 하네스 경로 참조를 전수 검사해 이탈로 기록. pi는 `PI_SANDBOX=on`(macOS sandbox-exec로 홈 디렉터리 중 자기 리포·세션·도구 경로만 허용, smoke가 거부를 결정적으로 확인, EXP-064)로 차단. 격리 안에서는 `/bin/ps` 실행 불가·`~/.gitignore_global` 경고가 생기므로 비격리 조건과 비교할 때 교란 변수로 적는다 |
| `PI_SANDBOX=on`인데 격리 프로필이 `--append-system-prompt` 지침 파일을 허용하지 않음 | pi가 `Could not read append system prompt file ... EPERM` 경고만 내고 지속 지침 없이 실행 — smoke 탐침은 격리 밖에서 돌아 통과 (EXP-065 D-1, EXP-064 격리 run 5개 전부 해당 → D-14) | 격리 프로필이 `pi-persistence.md`(와 파일형 `PI_APPEND_SYSTEM_PROMPT`)만 읽기 허용. smoke 지속 지침 탐침은 `pi_exec`(격리 포함)로 실행하고 파일 읽기 경고를 실패로 본다. 기동 직후 `ralph-run-*.log`에서 `Could not read`를 확인 |
| `PI_SANDBOX=on`이 홈 디렉터리만 막고 공용 `/tmp`는 열어 둠 | 에이전트가 이전 실험 에이전트가 `/tmp`에 남긴 스펙 사본을 복사하고 직전 run의 서버 로그를 읽음 (EXP-067 D-1, 2026-12-04 3 run을 참고 자료로 내림) | `pi_env.sh`의 `pi_tmp_prepare`가 run 시작 시점에 있던 `/private/tmp`·`/private/var/tmp` 항목과 기존 사용자 `TMPDIR`을 거부하고 run 전용 `TMPDIR`(`$BASE/tmp-sessions-<run>`)을 준다. run 중 새로 만든 `/tmp` 파일은 허용. smoke가 표식 파일로 거부를 확인(`TMP-LEAK`·`TMP-BLOCKED`이면 실패). 부작용: 에이전트가 고른 clone 이름이 `/tmp` 잔존 항목과 겹치면 거부돼 재시도한다(EXP-067 D-4) — `/tmp` 격리가 없던 EXP-029–066 pi 결과와 비교할 때 교란 변수로 적는다. 사후 검사는 세션의 `/tmp` 경로 참조도 전수 확인한다 |
| agy를 실 HOME에서 실행 | keyring의 Google 계정 OAuth가 선택돼 API 키 미사용 | setup이 만드는 격리 HOME(`modelProvider: "gemini"`) 사용, 로그에서 `authMethod=gemini_api_key` 확인 |
| agy 구독 인증(`AGY_AUTH=subscription`)을 smoke 통과만 믿고 장시간 실행 | OAuth 토큰(약 1시간)이 만료돼 실 HOME에서 갱신되면 토큰이 키체인 대신 `~/.gemini/antigravity-cli/antigravity-oauth-token` 파일로 옮겨질 수 있어, 격리 HOME의 다음 run이 "Authentication required"로 즉시 실패 (EXP-063 D-1) | `agy_reset_home`이 격리 HOME에 키체인 링크를 두고 토큰 파일이 있으면 복사한다. run-all이 run마다 `agy_auth_check`(격리 HOME `agy models` + `authMethod=consumer`)로 확인하고 실패 시 `auth-stop`으로 전체 중단 → 사용자 재로그인(`agy` 대화형) 후 재개. 구독 실행은 `PRICE_*=0`·`billing: subscription`(EXP-054 방식), API 환산 단가는 보고용 |
| `claude-native`를 `ANTHROPIC_API_KEY`가 export된 셸에서 실행 | API 키가 구독 로그인보다 우선해 API 과금·캐시 5분 TTL로 실행, "구독 인증"으로 오기록 (EXP-037) | driver·smoke가 `env -u ANTHROPIC_API_KEY`로 실행하고 smoke가 `"apiKeySource":"none"`을 확인. phase0.md에 인증 출처를 기록 |
| `claude-native`를 사용자 `~/.claude` 설정 그대로 실행 | 비격리라 사용자 설정이 실험 조건이 된다. `settings.json`의 `effortLevel: high`가 문서상 기본값(medium) 대신 적용될 뻔했고(EXP-074 D-2), superlite 플러그인의 세션 시작 지침 때문에 6 run 모두 `superlite:final-reviewer` 서브에이전트(Opus 5.6, effort high)가 호출돼 Sonnet 5.6 run에도 Opus 호출이 섞였다(EXP-074·075 D-1, 첫 실행을 참고 자료로 내림) | `bench.env`의 `EFFORT`(→ `claude --effort`)를 명시하고, 지침·서브에이전트를 주입하는 플러그인은 `CLAUDE_SETTINGS`(→ `claude --settings`, 예: `{"enabledPlugins":{"superlite@superlite-dev":false}}`)로 프로세스 단위로 끈다. smoke 뒤 `phase0.log`의 **마지막** 기록(파일은 smoke마다 덧붙음)에서 플러그인 목록과 세션 jsonl의 `"effort"`를 확인한다. run 뒤 `sessions-<run>/*/subagents/`가 있는지 전수 확인한다 |
| 완료된 하네스(`done-all` 있음)에 조건을 바꿔 `setup.sh`를 다시 실행 | setup이 "이미 완료된 하네스"로 거부하고 종료하는데, 출력을 걸러 읽으면 놓친다. 옛 설정으로 smoke가 통과한다(EXP-074 D-3) | setup 출력의 마지막 줄을 확인한다. 같은 실험 번호로 재실행하려면 `done-all`을 다른 이름으로 바꿔 보존하고 새 조건 이름으로 setup → 승인 → smoke. 설치된 `$BASE/bench.env`·`driver.sh`가 바뀌었는지 직접 확인한다 |
| 에이전트가 장기 실행 서버를 포그라운드로 실행(`npm run dev` 등) | 도구 호출이 반환되지 않아 iteration 정체. pi bash 도구는 기본 timeout이 없고, run 상한은 예전엔 iteration 사이에서만 검사 (EXP-039 luna-en-2: 에이전트가 붙인 `timeout: 1000`초로 약 17분 뒤 해제) | driver의 정체 감시(`STALL_SEC`)·iteration 중 run 상한이 종료. 정체 종료는 이탈로 기록 |
| "3/3 완주 = 재현성 확정" 서술 | 관측 범위 초과 | 표본 수와 조건을 함께 적는다 |
| 과거 실험과 속도·토큰 우열 단정 | 시점·CLI 버전 교락 | 차이를 조합 전체의 차이로 서술 |
