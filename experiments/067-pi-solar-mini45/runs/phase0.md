# EXP-067 Phase 0 (2026-12-04)

- 모델 확인: 2026-12-04 Upstage `GET /v1/models`에 `solar-mini-4-5`(별칭)·`solar-mini-4-5-261203`(created 20261203) 존재. 직접 호출 응답 `model` 필드 `solar-mini-4-5-261203`, usage `completion_tokens` 28에 `reasoning_tokens` 23 포함(`total = prompt + completion`). `solar-mini-4-5-preview` 요청도 같은 스냅숏으로 응답. `solar-mini-4-5-contributor`는 400(없는 모델). 한도 헤더 4,000 RPM·1.5M TPM.
- preflight: [preflight-report.md](preflight-report.md) — 입력 한도 512,000으로 **적합**. 정가 기준·캐시 할인 없는 run당 추정 p50 $0.23·p90 $0.85, 실험 p50 $0.70·p90 $2.56.
- 사용자 승인: 2026-12-04 "진행 (Recommended)" ([preflight-approved](preflight-approved)). 상한 RUN_BUDGET_USD=1, EXP_BUDGET_USD=3(정가 기준 추정으로 작동).
- smoke: 2026-12-04 07:36 PASS([phase0.log](phase0.log)) — sandbox 탐침 OWN-OK, 지속 지침 탐침(격리 안) 일치, 파일 읽기 경고 없음.
- 클라이언트: pi 0.87.1, 변환 계층 없음(Upstage OpenAI 호환 chat/completions 직결). 채점기: hurl 8.1.0(`/opt/homebrew/bin/hurl`).
- PROMPT: 정본 **v2**(md5 `3d11ae8d28546ac730d482d015cfd6d9`) — [PROMPT-en.md](PROMPT-en.md).
- 노출: pi `-nc -ns -ne -np -na`, 키는 `UPSTAGE_API_KEY`만(PI_KEEP_ENV). thinking `--thinking high`. pi 정본 지속 지침(`PI_PERSISTENCE=on`), 파일 시스템 격리(`PI_SANDBOX=on`).
- 기동: 2026-12-04 07:36:46, 순차 3 run. 기동 45초 시점 `ralph-run-mini45-en-1.log`에 `Could not read` 0건.

## 재실행 기록

- 2026-12-04 08:29 (조건 `mini45t`, `/tmp` 격리 추가 후): preflight 재승인 "격리 수정 후 3 run 재실행 (Recommended)"([preflight-approved-phase2](preflight-approved-phase2)), 스모크 PASS([phase0-phase2.log](phase0-phase2.log)) — sandbox 탐침 OWN-OK(표식 파일 읽기 거부·새 `/tmp` 파일 쓰기 포함). 설정 [bench-phase2.env](bench-phase2.env). 1차 실행 기록은 [bench-phase1.env](bench-phase1.env)·[preflight-approved-phase1](preflight-approved-phase1)·[phase0-phase1.log](phase0-phase1.log).
- 2026-12-05 13:39 (조건 `mini45u`, 공개 결과): 기동 전 `lowpowermode 0`·AC 전원, Upstage API 6회 연속 HTTP 200. preflight 재승인 "진행 (Recommended)"([preflight-approved](preflight-approved)), 스모크 PASS([phase0.log](phase0.log)). 설정 [bench.env](bench.env)(`EXP_BUDGET_USD=6`은 2026-12-04 run을 포함한 누적 상한). 기동 13:39:58, 종료 14:00:55.
- 클라이언트 pi 0.87.1, hurl 8.1.0은 세 차례 모두 같다.
