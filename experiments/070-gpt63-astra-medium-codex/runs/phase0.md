# EXP-070 Phase 0 (2026-12-15)

- 모델 확인: `~/.codex/models_cache.json`(2026-12-15 07:05 갱신)에 `gpt-6.3-astra` 등록. 지원 effort low·medium·high·xhigh·max·ultra·persistent, 기본 medium. 클라이언트 컨텍스트 272,000.
- preflight: [preflight-report.md](preflight-report.md) — 입력 한도 **적합**, 구독 과금(단가 0). 사양 파일은 EXP-069에서 2026-12-14에 확인한 값을 그대로 쓴다.
- 사용자 승인: 2026-12-15 "진행 (권장)" ([preflight-approved](preflight-approved)).
- smoke: 2026-12-15 07:08 PASS([phase0.log](phase0.log)) — 응답 헤더 `model: gpt-6.3-astra`, `reasoning effort: medium`, `approval: on-request`.
- 클라이언트: Codex CLI 0.177.4(`codex --version` → `codex-cli 0.177.4`), 변환 계층 없음. 인증은 ChatGPT 구독 OAuth(`codex login status` → Logged in using ChatGPT). 채점기: hurl 8.1.0(`/opt/homebrew/bin/hurl`).
- PROMPT: 정본 **v2**(md5 `3d11ae8d28546ac730d482d015cfd6d9`) — [PROMPT-en.md](PROMPT-en.md).
- 격리·노출: 격리 `CODEX_HOME`(auth.json 최신본 + 빈 config.toml). 사용자 `~/.codex`의 AGENTS.md·스킬·MCP는 노출되지 않는다.
- 실행 설정: 하네스 명령은 EXP-069와 같고 `model_reasoning_effort`만 medium이다. 승인 정책은 CLI 기본값(`on-request`)으로 EXP-069와 같다.
- 측정 환경: 기동 직전 `lowpowermode 0`, AC 전원, 다른 실험 프로세스 없음.
- 기동: 2026-12-15 07:08:28, 순차 3 run.
