# EXP-068 Phase 0 (2026-12-08)

- 모델 확인: 2026-12-08 DashScope intl `GET /compatible-mode/v1/models`에 `qwen4-max`·`qwen4-35b-a3b` 존재. 두 ID 직접 호출 모두 응답(usage `completion_tokens` 18·20이 `reasoning_tokens` 15·17을 포함, `total = prompt + completion`), 가짜 ID `qwen4-nonexistent-x`는 `model_not_found`. `reasoning_effort` high·medium 모두 수용(문서상 medium은 high로 매핑).
- 입력 한도: 110만 토큰 요청의 오류 메시지 `Range of input length should be [1, 983616]`(두 모델 동일, 2026-12-08 직접 측정).
- preflight: [preflight-report.md](preflight-report.md) — 두 모델 **적합**. 캐시 할인 없는 run당 추정 q4a3b p50 $0.14·p90 $0.52, q4max p50 $3.47·p90 $12.70, 실험 p50 $10.83·p90 $39.67.
- 사용자 승인: 2026-12-08 "run $6 · 실험 $25로 진행 (권장)" ([preflight-approved](preflight-approved)). q4max p90 run이 run 상한에 걸릴 수 있음을 승인 질문에 명시했다.
- smoke: 2026-12-08 22:11 PASS([phase0.log](phase0.log)) — 두 모델 sandbox 탐침 OWN-OK(LEAK·TMP-LEAK·TMP-BLOCKED 없음), 지속 지침 탐침(격리 안) 일치.
- 클라이언트: pi 0.87.1, 변환 계층 없음(DashScope OpenAI 호환 chat/completions 직결). 채점기: hurl 8.1.0(`/opt/homebrew/bin/hurl`).
- PROMPT: 정본 **v2**(md5 `3d11ae8d28546ac730d482d015cfd6d9`) — [PROMPT-en.md](PROMPT-en.md).
- 노출: pi `-nc -ns -ne -np -na`, 키는 `DASHSCOPE_API_KEY`만(PI_KEEP_ENV). thinking `high`(models.json `thinkingLevelMap` high→`high`). pi 정본 지속 지침(`PI_PERSISTENCE=on`), 파일 시스템 격리(`PI_SANDBOX=on`, `/tmp` 격리 포함).
- 측정 환경: 기동 직전 `pmset -g` `lowpowermode 0`.
- 기동: 2026-12-08 22:12:14, run-all이 조건을 번갈아 순차 실행(q4a3b-en-1 → q4max-en-1 → q4a3b-en-2 → …). 종료 22:48:22. 6개 실행 로그 모두 `Could not read` 0건.
