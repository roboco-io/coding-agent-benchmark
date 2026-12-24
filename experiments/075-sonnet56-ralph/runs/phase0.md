# EXP-075 Phase 0 (재실행 조건 `sonnet56r`, 2026-12-25 KST)

- smoke.sh: `PASS claude-sonnet-5-6` — 응답 `message.model`·`modelUsage.canonicalModel` = `claude-sonnet-5-6`, `provider` = `firstParty`.
- effort: `EFFORT="medium"` → `claude --effort medium`. smoke 세션 jsonl에 `"effort":"medium"` 3건. `~/.claude/settings.json`의 `"effortLevel": "high"`는 이 프로세스에 적용되지 않았다. thinking은 adaptive 전용(Models API).
- 플러그인: `CLAUDE_SETTINGS='{"enabledPlugins":{"superlite@superlite-dev":false}}'` → `claude --settings`. 마지막 smoke 기록에서 superlite 언급 0건(플러그인·스킬·에이전트 목록 모두). 사용자 설정 파일은 수정하지 않았다.
- 인증: `"apiKeySource":"none"` — 구독 OAuth. `overageStatus: rejected`, `isUsingOverage: false`.
- 클라이언트: Claude Code 2.1.358 (`claude --version`, init `claude_code_version`, 세션 jsonl `version` 일치). hurl: `/opt/homebrew/bin/hurl` 8.1.0.
- 캐시: 캐시 쓰기 1h TTL.
- 노출(비격리 `~/.claude`): 글로벌 `~/.claude/CLAUDE.md`, MCP(browsermcp, context7, exa, google-docs, claude.ai Claude Docs·Google Slides·Sheets·Docs·Slack·Exa·Calendar·Drive·Gmail), 플러그인(claude-hud, codex, hookify, ralph-loop, workflow, egm, cowork-plugin-management 외 cc-plugin-* 7종), 스킬 다수. `permissionMode` 보고값은 `auto`.
- 측정 환경: AC 전원, 저전력 모드 꺼짐, 다른 실험 프로세스 없음. 하네스는 빈 포트를 주입했다.
- 승인: preflight 보고서 제시 후 사용자 답변 "둘 다 진행 (Recommended)", "medium으로 고정 (Recommended)", "superlite 끄고 재실행 (Recommended)" — `preflight-approved`에 기록.
- 첫 실행(2026-12-23, 조건 `sonnet56`)의 Phase 0 기록은 `first/phase0.md`에 있다. `phase0.log`는 smoke를 실행할 때마다 덧붙으므로 첫 실행분과 중간 점검분이 함께 들어 있다.
