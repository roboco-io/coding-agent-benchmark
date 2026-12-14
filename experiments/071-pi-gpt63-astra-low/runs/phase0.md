# EXP-071 Phase 0 (2026-12-15)

- 모델 확인: pi 0.87.1 내장 목록(`pi --list-models`)에는 `gpt-6.3-astra`가 없다. EXP-057과 같은 형식의 사용자 정의 항목([pi-models.json](pi-models.json), `api: openai-codex-responses`, `thinkingLevelMap` low→`low`)으로 연결했다. Codex 클라이언트 모델 목록(`~/.codex/models_cache.json`, 2026-12-15 07:05 갱신)에는 등록되어 있다.
- preflight: [preflight-report.md](preflight-report.md) — 입력 한도 **적합**, 구독 과금(단가 0).
- 사용자 승인: 2026-12-15 "진행 (권장)" ([preflight-approved](preflight-approved)).
- smoke 1차(2026-12-15 08:04): 모델 응답은 PASS, 지속 지침 탐침은 **FAIL**(`persistence probe: NONE`). 탐침은 지침 고유 문장을 완성하게 하는 방식이었다.
- 원인 확인: 정본 지침 파일 끝에 임시로 암호 단어 한 줄을 붙여 물었더니, 격리를 켠 경우와 끈 경우 모두 모델이 암호 단어를 정확히 답했다. 따라서 지침 파일 내용은 모델에 전달되고 있었다. 같은 모델에게 "Autonomy and persistence" 절이 있는지 물으면 "NO"라고 답했다. 이 모델은 시스템 지침의 존재·문장을 묻는 요청에 사실과 다르게 답한다. 확인 뒤 지침 파일을 정본으로 되돌렸고 해시(`ac5b9e388772cf080f6af03e7ccf32ab`)가 스킬 정본과 같음을 확인했다.
- 보조 관찰: "다섯 부분 중 첫 부분을 끝냈을 때 턴을 끝낼지" 묻는 질문에 지침 유무와 관계없이 CONTINUE로 답했다. 지침이 있을 때만 "검증까지 마치고"·"막히지 않는 한" 같은 지침 고유 내용이 이유에 나타났다.
- 스킬 수정(사용자 지시 "스킬 탐침부터 고침", 커밋 `17162c7`): smoke가 정본 지침 파일과 무작위 암호 단어 파일을 함께 덧붙여, 암호 단어 응답과 정본 파일 `Could not read` 경고 부재로 판정한다. 문장 완성 탐침은 기록용이다.
- smoke 2차(2026-12-15 08:08): PASS — `persistence probe (codeword RALPH-PROBE-20306728): RALPH-PROBE-20306728`, 기록용 문장 완성 탐침은 `NONE`. 격리 탐침 통과([phase0.log](phase0.log)).
- 클라이언트: pi 0.87.1(`pi --version`), 변환 계층 없음. 인증은 ChatGPT 구독 OAuth(`pi auth check --provider openai-codex` → ready, 격리 `pi-agent`에 `auth.json` 최신본 복사). 채점기: hurl 8.1.0(`/opt/homebrew/bin/hurl`).
- PROMPT: 정본 **v2**(md5 `3d11ae8d28546ac730d482d015cfd6d9`). 지속 지침: 정본 `pi-persistence.md`(`PI_PERSISTENCE=on`). 격리: `PI_SANDBOX=on`(홈·`/tmp` 잔존 항목 읽기 거부).
- 실행 설정 확인: run 1 세션 기록에 `provider: openai-codex`, `modelId: gpt-6.3-astra`, `thinkingLevel: low`. 기동 직후 run 로그의 `Could not read` 0건.
- 측정 환경: 기동 직전 `lowpowermode 0`, 다른 실험 프로세스 없음.
- 기동: 2026-12-15 08:08:42, 순차 3 run.
