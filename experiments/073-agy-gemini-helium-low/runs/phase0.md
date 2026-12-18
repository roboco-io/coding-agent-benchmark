# EXP-073 Phase 0

- 일시: 2026-12-19 08:22 KST (smoke), 기동 08:32:08 (EXP-072 종료 직후 같은 체인으로 연속 실행)
- 클라이언트: Antigravity CLI (agy) 1.6.1 (`agy --version`, 2026-12-19 07:51 자동 업데이트. 조사 시점 07시대에는 1.5.30). 세션 cli.log에도 1.6.1 기록.
- 채점기: `/opt/homebrew/bin/hurl` → `hurl 8.1.0 (x86_64-apple-darwin25.0) libcurl/8.7.1`
- smoke: `agy auth: authMethod=consumer (기대 authMethod=consumer)`, `PASS gemini-helium` (effort low)
- 요청 모델: run 1 세션 기록의 모델 요청이 모두 `"model":"gemini-helium-low"` (그 외 `"model": "flash"` 1건은 agy 내장 스킬 문서 SKILL.md의 예시 문자열)
- 노출: 격리 HOME(`agy-home`, 구독 인증용 `~/Library/Keychains` 링크와 토큰 파일 사본). 상위 지침·MCP·스킬은 agy 내장 스킬 외 없음. 파일 시스템 격리(pi의 `PI_SANDBOX`)는 agy 하네스에 없다.
- 승인: preflight 보고서 확인 후 2026-12-19 사용자 "진행 (권장)"
