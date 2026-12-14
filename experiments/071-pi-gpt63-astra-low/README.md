# EXP-071: pi × gpt-6.3-astra (thinking low) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-12-15, 판정 검증 — 3/3). 결과: [report.md](report.md). [실험 품질 규칙](../../docs/experiment-quality-rules.md)을 적용한다.

## 가설

- 가설 코드·문장: [M-63](../../hypotheses/catalog.md) — pi 0.87.1 하네스(openai-codex provider, ChatGPT 구독 OAuth)에서 `gpt-6.3-astra`(thinking low, PROMPT v2)는 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3).
- 질문 유형: **완주 가능성**, 보조로 **하네스 비교**. 사용자 지시(2026-12-15 "이제 effort low 에 pi 에이전트로 해보자")에 따른 실험이다. 모델과 effort는 EXP-069(Codex)와 같고 에이전트 하네스만 pi로 바꾼다.
- 주 지표: 완주 수. 보조 지표: 완주 iteration, 세션 시간, 토큰 대리지표(`usage_pi.py`, responseId dedup, reasoning은 output 포함), API 단가 환산 비용(청구 비용 아님).
- 판정: 게이트 `pass`와 독립 재검증 2회 `13,154`가 모두 성립한 run을 완주로 센다. 3/3 **검증**, 1–2/3 **부분 검증**, 0/3 **기각**, 제공자·하네스 장애나 구독 사용량 한도로 끝난 run은 **run 단위 보류**.
- 하네스 비교의 한계: Codex와 pi는 시스템 프롬프트, 도구 구성, 지속 지침(pi 정본은 `pi-persistence.md` 추가), 파일 시스템 격리(pi만 `PI_SANDBOX`)가 다르다. 그래서 EXP-069와의 차이는 하네스 조합 전체의 차이로만 서술한다. 조건당 n=3이고 실행 날짜도 다르다.

## 조건

| 조건 | 모델·추론 설정 | 실행 도구 | 연결 | 원자료 |
|---|---|---|---|---|
| astra63low | `openai-codex/gpt-6.3-astra`, `--thinking low`(사용자 정의 `thinkingLevelMap` low→`low`) | pi 0.87.1 | ChatGPT 구독 OAuth(격리 `pi-agent`에 `~/.pi/agent/auth.json` 최신본), `PI_SANDBOX=on`, `PI_PERSISTENCE=on` | `runs/` |

- 모델 등록: pi 0.87.1 내장 목록에는 `gpt-6.3-astra`가 없다(2026-12-15 `pi --list-models` 확인). EXP-057의 `gpt-6.1-terra` 항목과 같은 형식의 사용자 정의 항목([runs/pi-models.json](runs/pi-models.json))을 쓴다. 요청이 실제로 이 모델과 effort low로 갔는지는 smoke와 세션 기록으로 확인한다.
- 사양·단가는 EXP-069에서 2026-12-14에 확인한 값을 그대로 쓴다([runs/model-specs.json](runs/model-specs.json)).

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 정본과 같다(EN 정본 v2, Hurl 13파일·154 요청, 30 iteration, run당 20분, 정체 감시 300초). 순차 3 run, 다른 실험과 동시 실행하지 않는다.
- 비용: ChatGPT 구독 OAuth라 run별 실제 지출은 없다. 하네스 단가는 0, `RUN_BUDGET_USD=1`·`EXP_BUDGET_USD=3`은 형식상 둔다(EXP-057·069와 같은 방식). API 환산(Standard 입력 $8·캐시 입력 $0.40·출력 $40/1M)은 보고 단계에서만 계산한다.
- 비교 기준선: EXP-069(Codex CLI 0.177.4, effort low, 세션 2:39–2:55, output 5.2–5.5K). 참고로 pi × OpenAI 구독 조건은 EXP-057(`gpt-6.1-terra`, 지속 지침 추가, 3/3 iteration 1)이 있다.
- usage는 토큰 대리지표이며 청구 비용이 아니다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-12-15, "진행 (권장)") — [runs/preflight-report.md](runs/preflight-report.md)
- [x] 스모크 PASS (2026-12-15 08:08, 2차 — 1차는 지속 지침 탐침 거짓 실패로 스킬 탐침 수정, D-1) — [runs/phase0.md](runs/phase0.md)
