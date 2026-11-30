# EXP-065 Phase 0 (2026-11-30)

- preflight: [preflight-report.md](preflight-report.md) — 입력 한도 1,048,576으로 **적합**. 캐시 할인 없는 run당 추정 p50 $0.14·p90 $0.51, 실험 p50 $0.42·p90 $1.54.
- 사용자 승인: 2026-11-30 "진행 (Recommended)". 하네스 결함 수정(D-1) 후 setup 재실행으로 승인이 초기화되어 같은 날 "진행 (Recommended)"으로 재승인했다([preflight-approved](preflight-approved)). 상한 RUN_BUDGET_USD=1, EXP_BUDGET_USD=3. OpenRouter 잔여 크레딧 약 $5.22(실험 전 조회).
- smoke 1차: 2026-11-30 14:05 PASS([aborted-d1/phase0-before-fix.log](aborted-d1/phase0-before-fix.log)). 그러나 지속 지침 탐침이 격리 밖에서 실행되어 D-1 결함을 잡지 못했다.
- smoke 2차(수정 후): 2026-11-30 14:12 PASS([phase0.log](phase0.log)) — sandbox 탐침 OWN-OK(하네스·`~/experiments`·`~/.zsh_secrets` 읽기 거부), 지속 지침 탐침을 격리 안에서 실행해 지침 고유 문장 완성 일치, 파일 읽기 경고 없음.
- 제공자 고정 확인: 실험 전 시험 호출 1건(provider PrimeIntellect, cost가 단가 계산과 일치). 실험 종료 후 전 호출 194건 대조([openrouter-generations.csv](openrouter-generations.csv)).
- 클라이언트: pi 0.87.1, 변환 계층 없음(OpenRouter OpenAI 호환 API). 채점기: hurl 8.1.0(`/opt/homebrew/bin/hurl`).
- PROMPT: 정본 **v2**(md5 `3d11ae8d28546ac730d482d015cfd6d9`) — [PROMPT-en.md](PROMPT-en.md).
- 노출: pi `-nc -ns -ne -np -na`, 키는 `OPENROUTER_API_KEY`만(PI_KEEP_ENV). thinking `--thinking high`. pi 정본 지속 지침(`PI_PERSISTENCE=on`), 파일 시스템 격리(`PI_SANDBOX=on`).
- 기동: 2026-11-30 14:05:11(D-1로 중단) → 재기동 14:12:49, 순차 3 run, 종료 14:28:09.
