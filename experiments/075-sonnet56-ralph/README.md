# EXP-075 설계: Claude Code × Sonnet 5.6 네이티브 랄프 루프 완주 검증 (EN n=3)

## 배경

Anthropic이 2026-12-21에 `claude-sonnet-5-6`(Claude Sonnet 5.6)을 공개했다. 2026-12-22에 Models API(`GET /v1/models/claude-sonnet-5-6`)로 ID·입력 한도 1,000,000·최대 출력 128,000·adaptive thinking 전용·effort 5단계(low–max)임을 확인했다. 리포의 Sonnet 계열 직전 기준선은 EXP-031 Sonnet 5.5(EN 3/3 iter 1, 2.5–4.2분, PROMPT v1)다. 이 실험은 `ralph-model-benchmark` 스킬의 `claude-native` 하네스로 Sonnet 5.6이 같은 과제를 무개입 완주하는지 확인한다. 같은 날 공개된 Opus 5.6은 [EXP-074](../074-opus56-ralph/README.md)에서 같은 하네스로 먼저 실행한다.

## 가설

- [M-67](../../hypotheses/catalog.md) — Claude Code 네이티브 하네스에서 Sonnet 5.6(`claude-sonnet-5-6`, thinking adaptive, effort medium)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3).
- 질문 유형: 완주 가능성. 실험 단계: 탐색 파일럿.
- 판정 기준(사전 등록): 검증(3/3 완주) / 부분 검증(1–2/3, run별 사실 보고) / 기각(0/3) / run 단위 보류(모델 외적 장애).
- 보조 지표: 세션 시간, iteration 수, output 토큰, API 호출 수, 커밋 수, API 환산 비용. EXP-031 Sonnet 5.5·EXP-074 Opus 5.6·EXP-059 Fable 5.2와 병치한다. EXP-031과는 PROMPT 버전(v1→v2)·Claude Code 버전·시점 차이가 교락하고, EXP-059와는 Claude Code 버전(2.1.321→2.1.356)·시점 차이가 교락하므로 방향성 기록만 한다.

## 조건

| 조건 | 모델·추론 설정 | 실행 도구 | 연결 | 원자료 |
|---|---|---|---|---|
| sonnet56 | `claude-sonnet-5-6`, thinking adaptive, effort medium(`EFFORT="medium"` → `claude --effort medium`) | Claude Code 2.1.356 (`claude -p`) | 구독 OAuth(`apiKeySource=none`), 비격리 `~/.claude` | `runs/` |

- PROMPT: 스킬 정본 v2 EN (md5 `3d11ae8d28546ac730d482d015cfd6d9`). 채점: 스킬 Hurl 13파일, `/opt/homebrew/bin/hurl` 절대 경로.
- 상한: run 20분(`MAX_SEC=1200`), 정체 300초, 30 iteration. 순차 3 run, 다른 실험과 동시 실행 금지(EXP-074가 끝난 뒤 기동).
- 비용: 구독 실행이라 하네스 비용 상한은 단가 0으로 실질 미적용(EXP-054·059와 같은 방식). API 환산 단가(입력 $2·출력 $10·캐시 읽기 $0.10·캐시 쓰기 5m $2.50·1h $4, 장문맥 구간 단가 없음, 2026-12-22 pricing 페이지)는 보고용으로만 쓴다.
- usage: 세션 jsonl `message.id` dedup(`scripts/aggregate_tokens.py`), 서브에이전트 jsonl 별도 집계. 토큰 대리지표이며 청구 비용이 아니다.

## 리스크·한계

- 비격리 조건이라 글로벌 CLAUDE.md·플러그인·MCP가 노출된다. 노출 상태는 `runs/phase0.md`에 기록한다.
- 조율 세션(이 실험을 관리하는 Claude Code 대화)도 같은 구독 계정을 쓰므로 run 중 사용량 한도를 공유한다. 한도 도달은 run 단위 보류 사유로 기록한다.
- effort: Claude Code 문서(model-config, 2026-12-22 확인)는 기본 effort를 "Sonnet 5.5 and later"에 대해 medium으로 적는다. 그런데 이 하네스는 비격리라 `~/.claude/settings.json`의 `"effortLevel": "high"`(2026-12-23 확인)가 적용된다. 사용자 결정(2026-12-23)에 따라 하네스가 `--effort medium`을 명시해 문서상 기본값이자 EXP-059(세션 기록상 medium)와 같은 effort로 고정한다. 스킬의 `claude-native` 실행부가 `EFFORT`를 넘기도록 이 실험에서 고쳤고, smoke 세션 jsonl의 `"effort":"medium"`으로 적용을 확인했다. EXP-026·031 등 이전 네이티브 실험의 effort는 이 설계 시점에 대조하지 않았다.
- n=3은 완주 가능성 확인용이다. 분포·우열을 단정하지 않는다.

## 설계 변경 기록

- 2026-12-23 (기동 전): effort를 `claude --effort medium`으로 명시했다(위 "리스크·한계"의 effort 항목).
- 2026-12-23 (첫 실행 뒤): 첫 실행 3 run(`sonnet56-en-1`–`3`, Claude Code 2.1.356)에서 superlite 플러그인의 `superlite:final-reviewer` 서브에이전트(`claude-opus-5-6`, effort high)가 run마다 한 번씩 호출된 것을 확인했다. 사용자 결정으로 첫 실행을 참고 자료(`runs/first/`)로 내리고 판정에서 제외했다.
- 2026-12-25 (재실행): 조건 이름을 `sonnet56r`로 바꾸고 `CLAUDE_SETTINGS='{"enabledPlugins":{"superlite@superlite-dev":false}}'`(`claude --settings`)로 실험 프로세스에서만 superlite를 껐다. 다른 조건(모델, effort medium, PROMPT, 상한, n=3, 판정 기준)은 그대로다. 그사이 Claude Code가 2.1.358로 자동 업데이트되어 재실행은 2.1.358로 실행했다. 판정은 재실행 3 run으로 한다.
