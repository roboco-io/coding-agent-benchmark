# EXP-076 Phase 0 (2026-12-26)

- 모델 확인: Basalt `GET /v1/models`가 `qwen4`(`context_length` 131072, 추론 강도 기본값 high)를 보고했다. 중계 서버(18081)의 `/v1/models`는 고정된 이름 `bench`를 돌려주지만, 요청은 모두 `qwen4`로 바꿔 전달한다.
- 속도 탐침: 맥북에서 4,000 토큰 1회 생성, 194 tok/s. `completion_tokens`가 `reasoning_tokens`를 포함했다.
- preflight: [preflight-report.md](preflight-report.md) — 컨텍스트 131,072로 **부적합**. 사용자가 "부적합 감수하고 진행 (Recommended)"을 골랐다([preflight-approved](preflight-approved)).
- smoke: 2026-12-26 12:56 PASS([phase0.log](phase0.log)) — sandbox 탐침 OWN-OK, 지속 지침 암호 단어 일치.
- 클라이언트: pi 0.87.1. 채점기: hurl 8.1.0(`/opt/homebrew/bin/hurl`).
- 중계 서버: 샘플링(temperature 1.0, top_p 0.95, top_k 20)과 `reasoning_effort: high`를 모든 요청에 강제하고 요청별 지표를 기록한다. 메시지와 도구 호출은 바꾸지 않는다.
- PROMPT: 정본 v2. 노출: pi `-nc -ns -ne -np -na`, API 키 없음. `PI_PERSISTENCE=on`, `PI_SANDBOX=on`.
- 측정 환경: 맥북 AC 전원·저전력 모드 꺼짐. 추론은 Tailscale 경유로 같은 LAN의 PC를 호출했다.
