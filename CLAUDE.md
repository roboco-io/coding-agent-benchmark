# CLAUDE.md

이 리포는 Ralph loop를 사용하는 모델·하네스 조합의 백엔드 구현 성능을 비교하는 실험 관리 리포다. 구조·방법론은 [README.md](README.md), 가설 상태는 [hypotheses/catalog.md](hypotheses/catalog.md) 참조.

## 실험 설계·계측·판정 시 필수 규칙

실험 설계·실행·집계·분석·보고 또는 기존 결과를 기준선으로 인용할 때 [실험 품질 규칙](docs/experiment-quality-rules.md)을 먼저 읽고 적용한다. Codex의 `AGENTS.md`도 같은 정본을 참조한다.

- `scripts/aggregate_tokens.py` v2는 Claude message.id 중복 제거를 회귀 검증했다. Codex 누계는 지원하지 않으며 충돌은 오류로 중단한다. EXP-001~004 정정은 [정정 기록](docs/2026-09-21-corrections.md)을 따른다. 토큰 대리지표를 청구 비용으로 표현하지 않는다.
- 새 실험은 `templates/experiment-readme.md`와 `templates/report.md`를 사용해 비교 조건, 예산, 계측 근거, 불확실성을 기록한다.
- 이 규칙은 실험 관리용이다. 실험 대상 에이전트에 노출할 지침·스킬·MCP는 설계에서 고정하고 실제 노출 상태를 기록한다.

## 실험 종료 시 필수 절차

실험이 끝나 `experiments/*/report.md`를 작성·수정했다면 반드시:

1. report.md 헤더에 파싱 가능한 세 줄을 유지한다: `- 가설: [코드](...) — <문장>`, `- 클라이언트: <에이전트 클라이언트·버전, 예: Codex CLI 0.160.0>`, `- **판정: <판정>** — <핵심 요약 한 문장>`. 클라이언트 줄은 실험 간 시간 비교가 클라이언트 버전 차이를 포함하므로 필수이며, run별로 버전이 다르면 run을 병기하고 세션 jsonl의 `version`·`cli_version`과 대조한다. 기록이 없으면 추정하지 말고 `미기록`으로 쓴다. 과거 실험의 수집 결과는 [analysis/client-versions.md](analysis/client-versions.md)
2. `scripts/readme_i18n.json`에 새 실험의 영·일·중 번역(name·hypothesis·verdict·summary)을 추가한 뒤 `python3 scripts/update_readme_results.py` 실행 → 4개 README(README.ko.md 원문 / README.md 영어 / README.ja.md / README.zh-CN.md)의 실험 결과 섹션이 재생성된다. 번역 누락 시 한국어 원문이 들어가고 경고가 출력되므로 반드시 채운다 (pre-commit 훅도 동일 작업을 수행하지만, 훅 미설정 환경에 대비해 직접 실행 후 커밋).
3. README의 `### 종합 인사이트` 절은 자동 생성 대상이 아니다 — 새 실험이 기존 결론을 바꾸면 이 절을 4개 README 모두에서 직접 갱신한다(README.ko.md를 먼저 쓰고 en/ja/zh-CN에 번역 반영).
4. `hypotheses/catalog.md` 상태와 `ROADMAP.md` 체크박스를 갱신한다.
5. **대시보드 갱신 + README 링크 동기화**: 대시보드 정본은 `dashboard/index.html`이며 main에 push되면 GitHub Actions(`.github/workflows/pages.yml`)가 GitHub Pages(https://roboco.io/coding-agent-benchmark/)로 배포한다. 새 실험을 반영할 때는 이 파일을 수정해 커밋하고, 배포 워크플로 성공과 Pages 반영을 확인한다. 4개 README의 `## 실험 결과` 절 상단 "라이브 대시보드" 링크가 Pages URL을 가리키는지, "최신 실험 반영: EXP-NNN (날짜)" 표기를 이번 실험으로 갱신했는지 확인한다. 대시보드는 4개 언어(EN 기본·KO·JA·ZH-CN)를 내장하므로 새 실험을 반영할 때 네 언어 사전(`T.en/ko/ja/zh`)의 카드·원 수치 표·문구를 함께 갱신한다. SNS 공유용 섬네일(`dashboard/og.png`, 1200×630)은 배포 워크플로가 `scripts/render_og.sh`로 매번 대시보드 데이터에서 자동 생성하므로 커밋하지 않는다(모델 수·run 수·최신 실험 번호와 모델별 중앙값 막대가 자동으로 채워진다). 배포 후 섬네일이 새 데이터를 반영했는지 확인한다. 성능 매트릭스 행을 누르면 펼쳐지는 실험 상세 아코디언은 `dashboard/details.js`(자동 생성)를 읽는다. 새 실험은 `analysis/dashboard-details/EXP-NNN.json`(조건·편차·행동·run별 iteration/커밋, 4개 언어 — 스키마는 같은 디렉터리 README)을 추가하고 `python3 scripts/build_dashboard_details.py`를 실행한다(pre-commit 훅도 수행). 대시보드의 run당 환산 비용 열은 [analysis/cost/README.md](analysis/cost/README.md)의 갱신 방법(usage 행 추가 → 단가 확인 → `compute_cost.py` → `M`의 `usd` 배열)을 따른다. 2026-09-23 이전에 쓰던 claude.ai 아티팩트(`137de971-...`)는 Pages 이전 안내 페이지로 바뀌었으므로 더 이상 데이터를 갱신하지 않는다.

## 랄프 루프 벤치마크 하네스 규칙 (2026-08-04 확정)

서드파티 모델을 Claude Code에 연결하는 실험(M축)은 다음을 따른다:

1. **ccr(claude-code-router) 등 변환 계층은 사용하지 않는다.** 변환 계층은 실패 모드를 구조적으로 추가한다 — tool call 인자 훼손(EXP-006 멀티 델타 유실 버그: `python3`→`3`), usage 유실(EXP-012 Phase 0 ④), transformer 체인 수동 조정(모델마다 커스텀 코드 필요), 스트림 스톨(EXP-012 iter 2), max_tokens/컨텍스트 한도 미조정 크래시(EXP-005). 완주 소요 비교는 모델 교락으로 판단 유보 — 직결도 모델에 따라 길다(EXP-008 solar-open2 직결 173분). 금지 근거는 속도가 아니라 **실패 모드와 계측 왜곡**이다.
2. **기본 연결은 제공자의 Anthropic 호환 엔드포인트 직결**(`ANTHROPIC_BASE_URL` + `ANTHROPIC_AUTH_TOKEN`)이다. 검증된 제공자: Upstage(EXP-006 open2-2·EXP-008에서 최초 사용, EXP-015 — Bearer만 수용. **단 2026-08-05 엔드포인트 회수됨** — EXP-018 보류 참조, 재사용 전 스모크 필수), DashScope(EXP-013), Moonshot(EXP-014). 템플릿은 직전 실험 하네스에서 env 3요소(엔드포인트/키/모델 ID)만 치환한다.
3. Anthropic 호환 엔드포인트가 없는 모델은 벤치마크 대상에서 제외하거나, 부득이 변환 계층을 쓸 경우 설계 문서에 **사유와 계측 한계를 사전 등록**하고 결과 비교에서 별도 스택으로 표기한다.
4. 격리(`CLAUDE_CONFIG_DIR` 전용 + `hasCompletedOnboarding` 우회)·PROMPT 정본 byte-identical·세션 jsonl usage(message.id dedup) 계측은 기존 원칙(EXP-007/008) 그대로 유지한다.
5. **새 모델·에이전트 벤치마크는 `ralph-model-benchmark` 스킬(`.claude/skills/ralph-model-benchmark/`)로 수행한다.** 정본 PROMPT(EN/KO)·Hurl 13파일·공통 driver/measure/usage 스크립트가 스킬에 들어 있어, `bench.env` 하나로 codex / claude-native / claude-direct / pi 하네스를 같은 절차로 재현한다 (EXP-027 첫 적용, pi는 EXP-029 추가).
6. **정본 PROMPT는 2026-10-25부터 v2다.** v1에 `PORT` 안내 한 줄(서버와 로컬 확인 모두 하네스가 지정한 `$PORT` 사용)을 추가했다(근거: EXP-052 포트 8000 가정 정체). v1 원문은 스킬 `assets/PROMPT-*.v1.md`. EXP-001–052는 v1이므로, 그 결과와 v2 실험을 비교할 때는 PROMPT 차이를 교란 변수로 적는다.
7. **pi 하네스 정본에는 2026-10-28부터 지속 실행 지침이 들어간다.** 스킬 `assets/pi-persistence.md`(113단어, Codex 기본 지침의 "Autonomy and persistence" 요지, 과제 정보 없음)를 `--append-system-prompt`로 덧붙인다(`bench.env`의 `PI_PERSISTENCE=on` 기본, smoke가 정본 파일과 함께 덧붙인 무작위 암호 단어 응답과 파일 읽기 경고 부재로 주입을 확인 — 2026-12-15 이전의 문장 완성 탐침은 인용을 거부하는 모델에서 거짓 실패를 내 기록용으로 바꿈, EXP-071). 근거: pi 기본 시스템 프롬프트에는 지속 지침이 없어 gpt-6.1-terra가 iteration마다 기능 하나씩만 하고 턴을 끝냈다(EXP-055 iteration 5–7회), 지침 추가 시 3/3 iteration 1(EXP-057). EXP-029–056의 pi 결과는 지침 없는 조건이므로, 그 결과와 비교할 때 지침 유무를 교란 변수로 적는다. 과거 pi 조건 재현은 `PI_PERSISTENCE=off`. 다른 하네스(Claude Code·Codex·agy)에는 적용하지 않는다.

## 환경 주의

- 새로 클론한 환경에서는 `git config core.hooksPath hooks` 1회 실행 (pre-commit 훅 활성화).
- **로컬 하네스 원자료 위치 (2026-10-08 변경)**: 실험 머신의 하네스·세션·산출 리포는 `~/experiments/ralph-expNNN/`에 있다. 2026-10-08 이전에는 `~/ralph-expNNN/`이었고 그날 전부 옮겼다. 리포의 과거 문서·CSV에 적힌 `~/ralph-expNNN/` 경로는 기록 당시 경로이므로 `~/experiments/ralph-expNNN/`으로 읽는다. 단, `~/.claude/projects/-Users-dohyunjung-ralph-expNNN-…` 같은 Claude Code 프로젝트 디렉터리 이름은 실행 당시 경로를 인코딩한 것이라 바뀌지 않는다.
- **로컬 정리 (2026-10-08)**: 실험 종료 후 스킬의 `cleanup.sh`로 `node_modules`·패키지 캐시만 지운다(35GB → 1.0GB, 기존 31개 폴더 적용). 재채점 전 해당 app에서 `npm ci`가 필요하다.
- **API 키 커밋 금지 (2026-10-08)**: pre-commit 훅이 `scripts/check_staged_keys.py`로 스테이징 내용 전체(gzip·tar.gz 내부 포함)를 검사해, `~/.zsh_secrets` 값과 정확히 일치하거나 알려진 키 형식·`*_KEY=값` 대입이 있으면 커밋을 막는다. `--no-verify`로 우회하지 않는다. 걸리면 `scripts/redact_keys.py`로 마스킹한다. 전체 점검은 `python3 scripts/check_staged_keys.py --all`. 근거: EXP-008·029·036 원자료에 키가 남은 사례.
- **`hurl`은 채점기인 Orange의 Hurl(Rust, https://hurl.dev)만 뜻한다.** 이 머신의 PATH에서 가장 먼저 잡히는 `hurl`은 npm 패키지 `@hurl/cli`(asdf Node shim, `hurl --version` → `1.0.0`)로, 이름만 같은 다른 도구다. 실 Hurl은 `/opt/homebrew/bin/hurl`(2026-09-24 확인 `hurl 8.0.1`)이다. 채점·재검증·스모크는 반드시 이 절대 경로로 실행하고(`measure.sh`의 `HURL_BIN`), PATH의 `hurl`로 얻은 결과는 채점 근거로 쓰지 않는다. 버전 출력이 `hurl 8.x (... libcurl ...)` 형식이 아니면 실 Hurl이 아니다. 근거: EXP-020 게이트 오검(shim이 0건 통과를 반환). 실험 대상 에이전트가 PATH 충돌을 스스로 우회하는 것은 산출물 내부의 일이며 판정에 영향을 주지 않는다 — 판정은 항상 하네스의 절대 경로 채점기로 한다. 정본 PROMPT에는 이 안내를 넣지 않는다(기존 실험과 비교 가능성 유지).
- **실행 전 사양·과금 확인과 승인 필수 (2026-10-10)**: 새 벤치마크는 모델별 입력 한도·과금 체계를 `model-specs.json`으로 확인·기록하고, 스킬의 `preflight.py` 보고서(적합성·추정 비용·최악 총액)를 사용자에게 보여 준 뒤 `AskUserQuestion`으로 진행 여부를 묻는다. 승인(`approve.sh`) 없이는 smoke·run-all이 거부된다. 입력 한도 200K 미만 모델은 이 과제와 상성이 나쁘다(EXP-042·043).
- **비용 상한 필수 (2026-10-10)**: API 과금 실험은 `bench.env`의 `PRICE_IN`·`PRICE_OUT`·`RUN_BUDGET_USD`·`EXP_BUDGET_USD` 없이 setup·smoke를 통과하지 못한다. 하네스가 30초마다 추정 비용(`cost_guard.py` — 제공자 보고 usage와 대화 기록 바이트 하한 중 큰 값)을 확인해 상한에 닿으면 iteration을 종료하고 남은 run을 멈춘다. `claude-direct` smoke는 usage 누락 엔드포인트를 거부한다(`usage_probe.py`). run 상한 기본 20분. 이상 징후(같은 API 오류 반복)가 보이면 조사 전에 먼저 멈추고 사용자에게 알린다. 근거: EXP-042 DashScope 청구 $94.22. 세부는 [실험 품질 규칙](docs/experiment-quality-rules.md) 2·3절.
- **포트 고정 금지 (2026-10-10)**: 하네스의 앱 기동·채점은 고정 포트(3000 등)를 쓰지 않는다. `driver.sh`·`measure.sh`가 빈 포트를 찾아 `PORT`로 주입하고, 채점은 리포 소속 프로세스가 실제 LISTEN한 포트로만 한다. 3000번대를 점유한 외부 프로세스(VS Code 확장 등)는 종료하지 않는다. 세부는 [실험 품질 규칙](docs/experiment-quality-rules.md) 3절.
- 4개 README(README.ko.md·README.md·README.ja.md·README.zh-CN.md)의 `<!-- RESULTS:BEGIN/END -->` 마커 사이는 직접 수정 금지 (스크립트가 덮어씀). README.ko.md가 한국어 원문이며 README.md는 영어판이다.
