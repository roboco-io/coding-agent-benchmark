# EXP-066 Phase 0 (2026-11-30)

- preflight: [preflight-report.md](preflight-report.md) — 입력 한도 1,048,576으로 **적합**. 캐시 할인 없는 run당 추정 p50 $0.35·p90 $1.28, 실험 p50 $1.05·p90 $3.84.
- 사용자 승인: 2026-11-30 "진행 (Recommended)" ([preflight-approved](preflight-approved)). 상한 RUN_BUDGET_USD=1.5, EXP_BUDGET_USD=4. OpenRouter 잔여 크레딧 $15.04(실험 전 조회).
- smoke: 2026-11-30 15:06 PASS([phase0.log](phase0.log)) — sandbox 탐침 OWN-OK, 지속 지침 탐침(격리 안, EXP-065 D-1 수정 후 경로) 일치, 파일 읽기 경고 없음.
- 제공자 고정 확인: 실험 전 시험 호출 1건(provider PrimeIntellect, cost가 fast 단가 계산과 일치 — fp4 단가로는 맞지 않음). 실험 종료 후 전 호출 212건 대조([openrouter-generations.csv](openrouter-generations.csv)).
- 클라이언트: pi 0.87.1, 변환 계층 없음(OpenRouter OpenAI 호환 API). 채점기: hurl 8.1.0(`/opt/homebrew/bin/hurl`).
- PROMPT: 정본 **v2**(md5 `3d11ae8d28546ac730d482d015cfd6d9`) — [PROMPT-en.md](PROMPT-en.md).
- 노출: pi `-nc -ns -ne -np -na`, 키는 `OPENROUTER_API_KEY`만(PI_KEEP_ENV). thinking `--thinking high`. pi 정본 지속 지침(`PI_PERSISTENCE=on`), 파일 시스템 격리(`PI_SANDBOX=on`).
- 기동: 2026-11-30 15:06:23, 순차 3 run, 종료 15:17:28.
