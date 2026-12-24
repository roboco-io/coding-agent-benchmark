# EXP-075 Phase 0 (2026-12-23 KST)

- smoke.sh: `PASS claude-sonnet-5-6` — 응답 `message.model` = `claude-sonnet-5-6`, `modelUsage.canonicalModel` = `claude-sonnet-5-6`, `provider` = `firstParty`. smoke는 두 번 실행했다. 첫 실행(effort 미지정) 뒤 `~/.claude/settings.json`의 `"effortLevel": "high"`가 비격리 하네스에 적용되는 것을 발견했고, 사용자 결정으로 `EFFORT="medium"`(`claude --effort medium`)을 지정해 하네스를 다시 만들고 재승인·재실행했다. 아래 값은 두 번째 실행 기준이다.
- effort: 두 번째 smoke 세션 jsonl(`add34a58-234c-419d-9e87-347286ff5f65`)에 `"effort":"medium"` 3건·`"perTurnEffort":"medium"` 1건. thinking은 adaptive 전용(Models API).
- 인증: `"apiKeySource":"none"` — 구독 OAuth. `overageStatus: rejected`, `isUsingOverage: false` — 유료 추가 사용 비활성. rate_limit_event 사용률 0.06·0.08·0.1·0.13·0.21.
- 클라이언트: Claude Code 2.1.356 (`claude --version`, init `claude_code_version`·세션 jsonl `version` 일치). 2026-12-22 설계 착수 시점에는 2.1.354였고 자동 업데이트됐다. hurl: `/opt/homebrew/bin/hurl` 8.1.0.
- 캐시: 캐시 쓰기 1h TTL(`ephemeral_1h_input_tokens` > 0, `ephemeral_5m_input_tokens` 0).
- 노출(비격리 `~/.claude`): 글로벌 `~/.claude/CLAUDE.md`, MCP(연결됨: browsermcp, context7, exa, google-docs, claude.ai Claude Docs, claude.ai Google Slides, claude.ai Google Sheets, claude.ai Google Docs, claude.ai Slack, claude.ai Exa, claude.ai Google Drive, claude.ai Gmail, claude.ai Google Calendar), 플러그인(claude-hud, codex, hookify, ralph-loop, workflow, superlite, egm, cowork-plugin-management, cc-plugin-agents-md, cc-plugin-telemetry, cc-plugin-privacy, cc-plugin-plugin-authoring, cc-plugin-flag-gate, cc-plugin-flag, cc-plugin-verbs), 스킬 다수. `permissionMode` 보고값은 `auto`.
- 측정 환경: 저전력 모드 꺼짐(`pmset` lowpowermode 0), 다른 실험 프로세스 없음. 3000번대 외부 LISTEN 프로세스는 조회 시점에 없었다(하네스는 빈 포트 주입).
- 승인: preflight 보고서 제시 후 사용자 답변 "둘 다 진행 (Recommended)", effort 질문 답변 "medium으로 고정 (Recommended)" — `preflight-approved`에 기록.
