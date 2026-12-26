# Roadmap

우선 목표(2026-09-20 사용자 확정): **실무에서 사용할 모델·에이전트 조합 선택**. 계측 정정을 기반으로 작업 유형별 합격률·비용·시간·사람의 개입량을 비교하는 파일럿을 우선한다. 모델·도구의 원인 분리와 공개 벤치마크 확장은 후속으로 둔다.

## 현재 우선순위 (2026-09-21)

- [x] Claude 메시지 집계 중복 수정 및 중복·누계 거부·누락 회귀 검증
- [x] EXP-001~004 재집계와 판정 재검토, 보고서·카탈로그·README 4개 언어·번역 정정
- [x] 프로젝트 목적·공통 과제 완료 기준 정리
- [ ] 외부 Claude Artifact를 기존 URL로 정정 재배포 — 저장소 밖 배포물, 현재 도구에 편집 기능 없음. README에 미반영 표시
- [ ] EXP-024: Fable 5.1×Claude Code / Astra×Codex, 기존 구독만, 4과제×3회×2조합 파일럿 — 설계·schedule 작성, Fable fallback으로 Phase 0 차단(0/24)
- [ ] 공통 실행기·환경 manifest·보호된 채점기 및 정상/오류 채점 검증
- [ ] 작업별 선택표: 예산 내 합격률·실패 포함 시간·비용 상태·개입량

초기 전략 비교는 아래 연구 이력으로 보존한다. 완료 체크는 수행 이력이며 일반 효율 우위의 확정을 뜻하지 않는다.

## 연구 이력 1 — Claude Code 워크플로 전략 비교

- [x] EXP-001: Ralph loop vs Plan-then-execute (RealWorld 백엔드, Opus 고정) — S-01 관측 범위 한정 기각(대리지표 8.27배), [보고서](experiments/001-ralph-vs-plan-then-execute/report.md)
- [x] EXP-002: 한국어 vs 영어 파이프라인 토큰 비교 (L-01, KO/EN × n=2) — 보류 판정, [보고서](experiments/002-korean-vs-english/report.md)
- [x] EXP-003: PTE + 스킬식 점진 공개 (S-02) — 기준 미달(정정 -22.45%), [보고서](experiments/003-pte-skills/report.md)
- [x] EXP-004: Ralph + 스킬 구조 (S-03) — 보류(효과 없음 해석 철회), [보고서](experiments/004-ralph-skills/report.md)
- [ ] 측정 파이프라인 정리 (tokenhabit + ccusage 래퍼)

## 후속 후보 — 토큰 습관(H축) 실험

- [ ] tokenhabit H-코드 중 낭비 추정치가 큰 패턴부터 A/B 검증
- [ ] 습관 교정 가이드(전역 CLAUDE.md 규칙)의 실효성 정량화

## 연구 이력 2 — 타 도구·타 모델 비교

- [x] EXP-005: Claude Code × Upstage Solar Pro 3 백엔드 (M-01) — 보류(solar-1 미완주·조기중단), [보고서](experiments/005-solar-pro3-backend/report.md)
- [x] EXP-006: Claude Code × Upstage Solar Open 2 백엔드 (M-02) — 보류(0/2 완주, 자율 TDD 루프는 확립·병목은 수렴 속도), [보고서](experiments/006-solar-open2-backend/report.md)
- [x] EXP-007: Solar Open 2 미완주 원인 부검 (M-03) — 검증(계측 3배 과대·환경 오염·모델 결함 3계층 분해, EXP-006 비용 서사 정정), [보고서](experiments/007-solar-open2-autopsy/report.md)
- [x] EXP-008: Solar Open 2 무오염 클린 run (M-04, EXP-007 Phase B) — 검증(**iteration 10에서 완주** 13/13·154/154, 오염 제거가 결정 변수, 커밋 4회 이행), [보고서](experiments/008-solar-open2-clean-run/report.md)
- [x] EXP-009: Opus 5 랄프 루프 (M-05, EXP-002 en 조건) — 부분 검증(n=3, 3/3 iteration 1 완주·9–12분, 시간 증가는 변동 아닌 산출량 +62% 프로파일), [보고서](experiments/009-opus5-ralph-en/report.md)
- [x] EXP-010: Opus 4.8 vs 5 순수 A/B (M-06, 동시점 교차 각 n=3) — 검증(6/6 완주, output·커밋 분포 비겹침으로 프로파일 실재 확정), [보고서](experiments/010-opus48-vs-opus5/report.md)
- [x] EXP-011: Codex CLI × gpt-5.6-sol 완주 검증 (M-07, n=1) — 검증(iteration 1 완주·독립 재검증 일치, 5분 46초·커밋 3회), [보고서](experiments/011-codex-gpt56-sol/report.md)
- [x] EXP-012: Claude Code 백엔드 × gpt-5.6-sol (ccr, M-08, n=1) — 검증(iteration 11 완주·58분·커밋 11회, 스톨 1건 하네스 복구), [보고서](experiments/012-ccr-gpt56-sol/report.md)
- [x] EXP-013: Claude Code × qwen3.8-max 직결(ANTHROPIC_BASE_URL) 완주 검증 (M-09, n=1) — 검증(iteration 1 완주·15분 5초·커밋 4회, 직결 트러블슈팅 0건·usage 정상 기록), [보고서](experiments/013-qwen38max-direct/report.md)
- [x] EXP-014: Claude Code × kimi-k3 직결(ANTHROPIC_BASE_URL) 완주 검증 (M-10, n=1) — 검증(iteration 1 완주·21분 18초·커밋 4회, EXP-013 하네스 env 치환만으로 동작), [보고서](experiments/014-kimi-k3-direct/report.md)
- [x] EXP-015: Claude Code × solar-open2 직결(ANTHROPIC_BASE_URL) 완주 검증 (M-11, n=1, EXP-008 직결 완주의 정본 조건 재현) — 검증(iteration 2 완주·58분 15초, 게이트 오검 1건 v4 수정·재채점 일치), [보고서](experiments/015-solar-open2-direct/report.md)
- [x] EXP-016: n=1 완주 조건 3종(EXP-011/013/014) 재현성 확충, 각 n=3 (M-12) — 검증(추가 6 run 전부 완주, 합산 9/9·8/9 iter 1, 완주 외 지표는 변동 큼), [보고서](experiments/016-n3-replication/report.md)
- [x] EXP-017: qwen3.8-max·kimi-k3 한국어 조건 완주 검증 (L-02, 각 n=3) — 검증(6/6 iter 1, 언어 준수 전수, qwen ko +48% 시간은 방향성 기록), [보고서](experiments/017-ko-condition/report.md)
- [x] EXP-018: solar-open2 직결 재현성 확충, n=3 (M-13, EXP-015 +2 run) — 보류(제공자 엔드포인트 회수로 검증 불가, EXP-015가 마지막 시점 기록), [보고서](experiments/018-solar-n3-replication/report.md)
- [x] EXP-019: 네이티브 Opus 4.8·5 + Codex×gpt-5.6-sol 한국어 조건, 각 n=3 (L-03) — 검증(9/9 iter 1, 언어 준수 전수·EN 분포와 겹침, 언어 반전 누적 15/15), [보고서](experiments/019-ko-native-codex/report.md)
- [x] EXP-020: Claude Code × solar-pro4 직결 완주 검증, n=3 (M-14, 엔드포인트 복구 확인 후) — 검증(3/3 완주, 신고 iter 3→2→1, 게이트 오검 1건 소급 재채점으로 유효 완주 확정, 캐시 0·유효 119–258분 최장 프로파일), [보고서](experiments/020-solar-pro4-direct/report.md)
- [x] EXP-021: Codex CLI × gpt-6-astra 완주 검증 (M-15, n=3, GPT-6 출시 대응 — Anthropic 호환 엔드포인트 부재로 Codex 하네스 경로) — 검증(3/3 iter 1 완주·세션 7분대·오검 0건, sol 대비 +23–32% 시간으로 "1.9x 고속" 미재현), [보고서](experiments/021-gpt6-astra-codex/report.md)
- [x] EXP-023: Claude Code × Fable 5.1 네이티브 완주 검증 (M-17, n=3, EN 정본) — 검증(3/3 iter 1 완주·6–8분 네이티브 최속, output은 Opus 4.8 수준으로 Opus 5 확대 프로파일 미재현), [보고서](experiments/023-fable51-ralph/report.md)
- [x] EXP-025: Claude Code × DeepSeek V4.1-Flash·V4-Pro 직결 완주 검증 (M-18, EN·KO 각 n=3, 총 12 run) — 검증(12/12 iter 1 완주, Flash EN 4.6–6.0분 전 조건 최속 대역·run당 약 $0.1, Pro 12–16분, 모델 유지 12/12), [보고서](experiments/025-deepseek-direct/report.md)
- [x] EXP-026: Claude Code × Opus 5.5 네이티브 완주 검증 (M-19, EN·KO 각 n=3, 총 6 run) — 검증(6/6 iter 1 완주, 5/6 run이 약 4분·output 약 20K로 네이티브 최단·최저 대역, Opus 5 확대 프로파일 미재현), [보고서](experiments/026-opus55-ralph/report.md)
- [x] EXP-027: Codex CLI × gpt-6-sol·gpt-6-luna 완주 검증 (M-20, 각 n=3, `ralph-model-benchmark` 스킬 첫 적용) — 검증(6/6 iter 1 완주, sol 약 5분·output 약 11K로 산포 작음, luna 5.4–10.0분, 채점기 행 결함 D-1 수정), [보고서](experiments/027-gpt6-sol-luna-codex/report.md)
- [x] EXP-028: Claude Code × Sonnet 5 네이티브 완주 검증 (M-21, EN·KO 각 n=3, 스킬 `claude-native` 첫 적용) — 검증(6/6 완주, 5 run iter 1·en-1 iter 3, 세션 11.2–16.8분·output 57.6–73.7K), [보고서](experiments/028-sonnet5-ralph/report.md)
- [x] EXP-029: pi coding agent × kimi-k3·qwen3.8-max·deepseek-flash OpenAI 호환 직결 완주 검증 (M-22, EN 각 n=3, 스킬 `pi` 하네스 첫 적용) — 검증(9/9 완주, 8 run iter 1·qwen-en-1은 채점 포트 외부 점유(D-1)로 iter 5, 세션 flash 1.9–4.1분(D-3 재실행 반영)·kimi 9.5–9.9분·qwen 15.6–29.0분, Claude Code 직결과는 하네스·API 형식 교락), [보고서](experiments/029-pi-openweight/report.md)
- [x] EXP-030: pi coding agent × Opus 5.5(Anthropic API 키)·gpt-6-sol(ChatGPT OAuth) 완주 검증 (M-23, EN 각 n=3) — 검증(6/6 iter 1 완주, 세션 opus 3.1–4.9분·sol 4.2–5.6분, output opus 16.6–19.8K·sol 7.0–8.6K. 네이티브 기준선 EXP-026·EXP-027과는 에이전트·API 경로 교락), [보고서](experiments/030-pi-frontier/report.md)
- [x] EXP-031: Claude Code × Sonnet 5.5 네이티브 완주 검증 (M-24, EN·KO 각 n=3, 하네스 빈 포트 `PORT` 주입 첫 적용) — 검증(6/6 iter 1 완주, 세션 2.5–4.2분·output 15.2–20.9K·API 호출 16–24, Bash만 사용), [보고서](experiments/031-sonnet55-ralph/report.md)
- [x] EXP-032: pi coding agent × Sonnet 5.5(Anthropic API 키, 사용자 정의 모델 항목) 완주 검증 (M-25, EN n=3) — 검증(3/3 iter 1 완주, 세션 1.8–3.2분·output 10.9–14.7K, 리포 최단 세션 1분 49초), [보고서](experiments/032-pi-sonnet55/report.md)
- [x] EXP-033: Codex CLI × gpt-6.1-sol 완주 검증 (M-26, EN n=3) — 검증(3/3 iter 1 완주, 세션 6.2–9.8분·output 10.0–16.2K, Codex 로컬 메타데이터 없음(fallback)), [보고서](experiments/033-gpt61-sol-codex/report.md)
- [x] EXP-034: pi coding agent × gpt-6.1-sol(ChatGPT OAuth, 사용자 정의 모델 항목) 완주 검증 (M-27, EN n=3) — 검증(3/3 iter 1 완주, 세션 8.3–9.2분·output 12.5–13.3K), [보고서](experiments/034-pi-gpt61-sol/report.md)
- [x] EXP-035: Antigravity CLI(agy 1.3.1) × gemini-3.8-flash(effort high, Gemini API 키) 완주 검증 (M-28, EN n=3) — 검증(3/3 완주, run 3은 하네스 채점기에 의한 강제 종료로 iter 2, 세션 15.5–22.4분), [보고서](experiments/035-agy-gemini38-flash/report.md)
- [x] EXP-036: pi coding agent × gemini-3.8-flash(thinking high, Gemini API 키) 완주 검증 (M-29, EN n=3) — 검증(3/3 iter 1 완주, 세션 13.1–15.6분), [보고서](experiments/036-pi-gemini38-flash/report.md)
- [x] EXP-037: Claude Code × Haiku 5.5 네이티브 완주 검증 (M-30, EN n=3) — 검증(3/3 완주, run 1만 iter 2, 세션 5.1–7.9분, 환산 $0.06–0.16), [보고서](experiments/037-haiku55-ralph/report.md)
- [x] EXP-038: pi coding agent × Haiku 5.5 완주 검증 (M-31, EN n=3) — 검증(3/3 iter 1 완주, 세션 5.4–5.9분, 환산 $0.05–0.09), [보고서](experiments/038-pi-haiku55/report.md)
- [x] EXP-042: Claude Code × DGX Spark 탑재 가능 Qwen 3종 DashScope 직결 (M-35, EN n=3) — 보류(5/9 run 후 중단: flash 2/2·q27 1/1·coder 1/2 완주, DashScope Anthropic 엔드포인트 usage 누락으로 coder 400 반복), [보고서](experiments/042-spark-qwen-direct/report.md)
- [x] EXP-043: pi × gpt-oss-120b (Amazon Bedrock) 완주 검증 (M-36, EN n=3) — 기각(20분 상한 0/3, 포그라운드 서버 정체 반복), [보고서](experiments/043-pi-gptoss120b-bedrock/report.md)
- [x] EXP-044: pi × DGX Spark 탑재 가능 Qwen 3종 DashScope OpenAI 호환 (M-37, EN n=3) — 보류(첫 run에서 중단), [보고서](experiments/044-pi-spark-qwen/report.md)
- [x] EXP-045: pi × qwen3.8-27b DashScope OpenAI 호환 (M-38, EN n=3, 30분 상한) — 검증(3/3 iter 1 완주, 세션 8.8–12.1분, 환산 $0.22–0.24, 비용 가드 결함 D-1 수정), [보고서](experiments/045-pi-qwen38-27b/report.md)
- [x] EXP-046: pi × glm-5.3-flash Z.ai 내장 provider (M-39, EN n=3, 20분 상한) — 검증(3/3 iter 1 완주, 세션 7.1–11.0분, 환산 $0.04–0.07), [보고서](experiments/046-pi-glm53-flash/report.md)
- [x] EXP-047: pi × gemini-4-argon Gemini API, 사용자 정의 모델 항목 (M-40, EN n=3, 20분 상한, 1 run 비용 측정 선행) — 검증(3/3 iter 1 완주, 세션 12.2–16.2분, 환산 $0.85–0.89). agy는 구독 전용이라 미측정, [보고서](experiments/047-pi-gemini4-argon/report.md)
- [x] EXP-048: Claude Code × DeepSeek V4.1-Flash-1017 직결 (M-41, EN n=3, 20분 상한) — 검증(3/3 iter 1 완주, 세션 3.0–4.9분, 환산 $0.06–0.08). 별칭 `deepseek-flash`가 2026-10-17 1017로 갱신된 뒤 측정, [보고서](experiments/048-deepseek-flash-1017/report.md)
- [x] EXP-049: pi × Muse Spark Open OpenRouter, Together 고정 (M-42, EN n=3, 20분 상한) — 검증(3/3 iter 1 완주, 세션 5.2–6.7분, 청구 기록 $0.45–0.67), [보고서](experiments/049-pi-muse-spark-open/report.md)
- [x] EXP-050: pi × DeepSeek V4.1-Flash-1017 (M-43, EN n=3, 20분 상한) — 검증(3/3 iter 1 완주, 세션 4.4–4.9분, 환산 $0.05–0.07), [보고서](experiments/050-pi-deepseek-flash-1017/report.md)
- [x] EXP-051: pi × Kimi K3.1 Pro·Pro Highspeed (M-44, 조건별 EN n=3, 20분 상한) — 검증(두 조건 각 3/3 iter 1 완주, 세션 pro 7.3–10.2분·highspeed 3.7–5.2분, 환산 pro $0.45–0.60·highspeed $0.57–0.98), [보고서](experiments/051-pi-kimi-k31/report.md)
- [x] EXP-052: Claude Code × Kimi K3.1 Pro·Pro Highspeed 직결 (M-45, 조건별 EN n=3, 20분 상한) — 부분 검증(highspeed 3/3, pro 2/3 — 포트 8000 가정 대기·완료 후 백그라운드 서버 잔존으로 정체 종료 3/6 run, 환산 pro $0.67–0.93·highspeed $1.00–1.40), [보고서](experiments/052-kimi-k31-direct/report.md)
- [x] EXP-053: pi × GLM-5.3·GLM-5.3-Prime via OpenRouter (M-46, 조건별 EN n=3, 20분 상한, PROMPT v2 첫 적용) — 검증(두 조건 각 3/3 iter 1, 세션 glm-5.3 6.1–7.6분·prime 5.8–8.1분, 환산=청구 glm-5.3 $0.41–0.50·prime $0.92–1.95), [보고서](experiments/053-pi-glm53/report.md)
- [x] EXP-054: Codex × gpt-6.1-terra (M-47, EN n=3, 20분 상한, PROMPT v2) — 검증(3/3 iter 1 완주, 세션 1분 40초–2분 10초, 환산 $0.09–0.12·구독 OAuth로 청구 없음), [보고서](experiments/054-gpt61-terra-codex/report.md)
- [x] EXP-055: pi × gpt-6.1-terra (M-48, EN n=3, 20분 상한, PROMPT v2) — 검증(3/3 완주, iteration 6·5·7 — iteration마다 기능 묶음 하나, 세션 4분 3초–4분 44초, 환산 $0.11–0.15), [보고서](experiments/055-pi-gpt61-terra/report.md)
- [x] EXP-056: pi × gpt-6.1-terra PROMPT v1 재실험 (M-49) — 보류(run 1 iteration 3까지 미완주 후 사용자 지시로 중단, 반증 방향 n=1), [보고서](experiments/056-pi-gpt61-terra-v1/report.md)
- [x] EXP-057: pi × gpt-6.1-terra + 지속 실행 지침 (M-50, EN n=3, 실행 시 비정본 → 같은 지침이 pi 정본이 되어 새 pi 정본 첫 결과) — 검증(3/3 iteration 1, 세션 1분 38초–1분 47초, 환산 $0.05–0.07), [보고서](experiments/057-pi-gpt61-terra-persist/report.md)
- [x] EXP-059: Claude Code × Fable 5.2 네이티브 (M-51, EN n=3, 20분 상한, PROMPT v2) — 검증(3/3 iter 1 완주, 세션 4.2–4.8분, 환산 $2.37–2.47·구독 실행으로 청구 없음), [보고서](experiments/059-fable52-ralph/report.md)
- [ ] 하네스가 run 시작 시 전원 상태(`pmset -g batt`·`lowpowermode`)를 기록 — EXP-060에서 저전력 모드가 도구 시간을 약 2배로 늘린 관측
- [x] EXP-060: pi × Meta Muse Ember via OpenRouter (M-52, EN n=3, 20분 상한, PROMPT v2, pi 정본 지속 지침) — 검증(AC 전원 3/3 iter 1 완주, 세션 1분 48초–3분 39초, 청구 $0.028–0.056 — 저전력 모드 3 run은 비교 기록으로 보관, 11-10 smoke 제공자 404 후 11-11 재개), [보고서](experiments/060-pi-muse-ember/report.md)
- [x] EXP-061: pi × LG AI연구원 K-EXAONE 2.5 via EXAONE API (M-53, EN n=3, 60분·정체 900초 비정본 상한, PROMPT v2, pi 정본 지속 지침) — 기각(0/3, 최고 4/13, 출력 약 20 tok/s로 정체 종료 반복, 정본 상한 실행은 중단), [보고서](experiments/061-pi-k-exaone25/report.md)
- [ ] pi 하네스 정체 감시가 스트리밍 수신을 활동으로 인정하거나 부분 응답을 기록 — EXP-061에서 느린 서빙(약 20 tok/s)의 긴 응답과 스트림 멈춤을 구분하지 못함
- [x] EXP-063: Antigravity CLI(agy 1.5.14) × Gemini 4 Carbon·Neon·Hydrogen, Google 계정 구독 인증 (M-54, EN 모델별 n=3, effort high, run 상한 30분, PROMPT v2) — 검증(9/9 iteration 1, Hydrogen 4–5분·Neon 6–7분·Carbon 13–15분), [보고서](experiments/063-agy-gemini4/report.md)
- [ ] agy 구독 경로와 API 키 경로를 같은 Gemini 4 모델로 비교 — EXP-063은 구독 경로만 측정(서빙·리비전 동일 여부 미확인)
- [x] EXP-064: pi 0.87.1 × Upstage Solar Mini 4.5 Preview·Solar Pro 4·Solar Pro 4 Contributor (M-55, EN 모델별 n=1, thinking high, run 상한 40분, PROMPT v2) — 탐색 공개 4/4 완주(Mini 격리 추가 2 run iter 1·429 제외 5:49·6:52·$0.07·$0.13, Pro 4 iter 2·38:26·$1.73, Contributor iter 1·17:22·$0.73, 정가 기준). Mini 격리 en-1·2·3은 429 스로틀링(4·62·77건)으로 참고 자료, en-5도 429 13건. 비격리 run의 하네스·이전 run 코드 노출(D-6·D-8) → pi `PI_SANDBOX=on` 추가. 후속: 스로틀링 없는 Mini 측정에는 Upstage 분당 토큰 한도(Mini 1.5M) 상향 요청이 필요할 수 있음(원인 미확정, D-13)
- Solar Pro 4 실행 정책 (2026-11-24 사용자 지시): 이후 Solar Pro 4 실험은 `solar-pro-4-contributor`로만 실행하고 비용은 `solar-pro-4` 정가로 공개한다. 일반 모델과의 성능 차이는 EXP-064(n=1)에서 판정하지 않았다
- [x] 정식 Solar Mini 4.5 측정 → EXP-067 (2026-12-03 출시, `solar-mini-4-5-261203`). EXP-064에서 우려한 429 스로틀링은 공개 3 run에서 0건
- [x] EXP-065: pi 0.87.1 × OpenRouter Inkling 2 Mini (PrimeIntellect fp4 고정, M-56, EN n=3, thinking high, 지속 지침·파일 시스템 격리, PROMPT v2) — 검증 3/3 iter 1(3:49·4:20·6:12, 청구 $0.037–0.075). D-1: 격리가 pi 지속 지침 파일을 막는 하네스 결함 발견·수정(EXP-064 격리 run에도 해당 → EXP-064 D-14)
- [x] EXP-066: pi 0.87.1 × OpenRouter Inkling 2 Mini (PrimeIntellect **fast** 엔드포인트 고정, M-57, EN n=3, EXP-065와 엔드포인트만 다름) — 검증 3/3 iter 1(2:37·4:18·3:14, 청구 $0.101–0.224). fp4 대비 속도 우열은 n=3이라 미판정
- [x] EXP-067: pi 0.87.1 × Upstage Solar Mini 4.5 정식 출시판 (`solar-mini-4-5-261203` 직결, M-58, EN n=3, thinking high, 지속 지침·파일 시스템 격리, PROMPT v2) — 검증 3/3 iter 1(6:40·7:13·6:20, 정가 환산 $0.067–0.138, 청구 미확인). D-1: 격리가 공용 `/tmp`를 막지 않아 이전 실험 잔존물·직전 run 로그가 노출되는 하네스 결함 발견·수정(`pi_tmp_prepare`), 2026-12-04 run 9개는 참고 자료, [보고서](experiments/067-pi-solar-mini45/report.md)
- [x] EXP-068: pi 0.87.1 × DashScope Qwen 4 (`qwen4-35b-a3b` M-59·`qwen4-max` M-60 직결, EN 모델별 n=3, thinking high, 지속 지침·파일 시스템 격리, PROMPT v2) — 두 모델 모두 검증 3/3 iter 1(a3b 9:56·5:20·6:01·$0.017–0.032, max 4:38·4:26·4:23·$0.27–0.28, 캐시 단가 가정 포함·청구 미확인), API 오류 0건, [보고서](experiments/068-pi-qwen4/report.md)
- [x] EXP-069: Codex CLI 0.177.4 × `gpt-6.3-astra` (effort low — 사용자 지정, M-61, EN n=3, ChatGPT 구독 OAuth, PROMPT v2) — 검증 3/3 iter 1(2:55·2:39·2:39, output 5.2–5.5K, API 환산 $0.51–0.58). D-1: `codex exec` 승인 정책 기본값이 on-request(0.164.0은 never) — 승인 요청 0건, [보고서](experiments/069-gpt63-astra-low-codex/report.md)
- [x] EXP-070: Codex CLI 0.177.4 × `gpt-6.3-astra` (effort medium — EXP-069 low와 비교, M-62, EN n=3, ChatGPT 구독 OAuth, PROMPT v2) — 검증 3/3 iter 1(3:48·3:43·3:55, output 7.0–7.5K·reasoning 97–195, API 환산 $0.76–0.85). low 대비 시간 약 1.4배·환산 비용 약 1.5배, 범위 겹치지 않음, [보고서](experiments/070-gpt63-astra-medium-codex/report.md)
- [x] EXP-071: pi 0.87.1 × `gpt-6.3-astra` (thinking low, M-63, EN n=3, openai-codex 구독 OAuth, 지속 지침·격리, PROMPT v2) — 검증 3/3 iter 1(2:21·2:03·2:21, output 4.0–4.8K, API 환산 $0.38–0.50). Codex(EXP-069)보다 시간·총 입력 작음(하네스 조합 차이). smoke 지속 지침 탐침을 암호 단어 방식으로 변경(D-1), [보고서](experiments/071-pi-gpt63-astra-low/report.md)
- [x] EXP-072: agy 1.6.1 × `gemini-helium` (effort high, M-64, EN n=3, Google 구독 인증, PROMPT v2) — 검증 3/3 iter 1(2:58·2:24·2:31, output 26.7–29.4K·thinking 6.4–9.6K, API 환산 $0.41–0.46). Hydrogen(EXP-063)보다 세션 짧음(agy 버전 차이 포함), [보고서](experiments/072-agy-gemini-helium-high/report.md)
- [x] EXP-073: agy 1.6.1 × `gemini-helium` (effort low — EXP-072 high와 비교, M-65, EN n=3) — 검증 3/3 iter 1(3:19·2:51·2:49, thinking 2.2–3.3K, API 환산 $0.37–0.49). thinking·output은 줄었으나 응답 횟수가 늘어 시간·비용은 high와 겹침, [보고서](experiments/073-agy-gemini-helium-low/report.md)
- [x] EXP-074: Claude Code 2.1.358 × Opus 5.6 네이티브 (effort medium 명시, M-66, EN n=3, 20분 상한, PROMPT v2) — 검증 3/3 iter 1(3:56·3:38·3:42, output 22.4–25.1K, 환산 $1.30–1.39·구독 실행으로 청구 없음). 첫 실행 3 run은 superlite 리뷰 서브에이전트 혼입으로 참고 자료(D-1), [보고서](experiments/074-opus56-ralph/report.md)
- [x] EXP-075: Claude Code 2.1.358 × Sonnet 5.6 네이티브 (effort medium 명시, M-67, EN n=3, 20분 상한, PROMPT v2) — 검증 3/3 iter 1(3:11·4:33·3:46, output 24.8–30.0K, 환산 $0.70–0.85·구독 실행으로 청구 없음). 첫 실행 3 run은 superlite 리뷰 서브에이전트 혼입으로 참고 자료(D-1), [보고서](experiments/075-sonnet56-ralph/report.md)
- [x] EXP-076: pi × 로컬 Qwen4-35B-A3B 3.0bpw (Basalt 0.11.0, RTX 5060 Ti 16GB, 컨텍스트 131K, M-68, EN n=3, 20분 상한, PROMPT v2) — 검증 3/3 iter 1. en-1은 엔진 동시 사용으로 시간을 참고 자료로 내리고 1 run 추가(D-1), 단독 사용 3 run 세션 3:50·3:06·3:11, output 24.1–31.8K, API 과금 없음, [보고서](experiments/076-pi-qwen4-local-basalt/report.md)
- [ ] Codex 하네스에 `approval_policy="never"` 명시 여부 결정 — Codex 0.177.4에서 `codex exec` 기본값이 on-request로 바뀜(EXP-069 D-1)
- [x] 지속 실행 지침을 pi 정본에 포함 (2026-10-28 사용자 결정, 스킬 `assets/pi-persistence.md`·`PI_PERSISTENCE=on` 기본·smoke 주입 탐침)
- [ ] 지침 추가 전 pi 결과(EXP-029–053)를 새 pi 정본으로 재측정할지 검토 — 지침 유무가 기존 pi 비교의 교란 변수
- [ ] DashScope Anthropic 호환 엔드포인트 usage 누락(EXP-042 D-1)이 EXP-013·016·017(qwen3.8-max) 토큰 수치에 준 영향 재점검
- [ ] driver가 iteration마다 `bench.env`의 상한(`MAX_SEC`)을 다시 읽도록 개선 — 실행 중 상한 변경 적용 실패 사례(EXP-043 D-3)
- [ ] DGX Spark 등급 후속: Qwen pi 재측정 중 flash·coder 남음(27b는 EXP-045 완료), Nemotron-3.5-Lightning(HF 크레딧 필요). 256GB·512GB 등급 중 GLM-5.3-Flash는 Z.ai API로 EXP-046 완료(로컬 실행은 미측정), MiniMax-M3는 키 확보 후 — [후보 조사](docs/2026-10-10-local-runnable-open-weight-models.md)
- [ ] 에이전트 실행 격리(별도 사용자·컨테이너) — 에이전트가 `ps`/`pgrep`으로 같은 머신의 다른 프로세스 비밀값을 읽은 사례(EXP-038 D-1)
- [ ] 하네스 디렉터리와 run 디렉터리 분리 — 에이전트가 채점기·이전 run 기록에 접근한 사례(EXP-035 D-1, EXP-036 D-2, EXP-029 3개 세션) 재발 방지. pi는 EXP-064에서 `PI_SANDBOX=on`(macOS sandbox-exec 읽기 격리)으로 부분 해결 — 디렉터리 이동만으로는 막지 못함(EXP-064 D-8). pi 정본 기본값으로 할지, 다른 하네스(Claude Code·Codex·agy)에도 적용할지 결정 필요
- [ ] `/tmp`의 과거 실험 잔존물 정리와 다른 하네스(Claude Code·Codex·agy)의 공용 임시 디렉터리 노출 점검 — pi는 EXP-067에서 run 시작 시점 항목 거부로 차단했으나 이름 충돌로 clone이 거부되는 부작용이 있다(EXP-067 D-4). EXP-064 격리 run·EXP-065·066은 의심 경로 8건 조사에서 run 간 읽기를 찾지 못함
- [ ] Codex, Cursor 등 동일 과제 기반 도구 간 토큰 효율 비교
- [ ] 도구별 측정 방법 표준화
