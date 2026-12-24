# EXP-075 결과 보고: Claude Code × Sonnet 5.6 네이티브 랄프 루프 완주 검증 (EN n=3)

- 실험일: 2026-12-25 (06:45–06:57 KST, 순차 3 run). 참고 자료로 내린 첫 실행은 2026-12-23
- 가설: [M-67](../../hypotheses/catalog.md) — Claude Code 네이티브 하네스에서 Sonnet 5.6(`claude-sonnet-5-6`, effort medium)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3).
- 클라이언트: Claude Code 2.1.358 (참고 자료인 첫 실행 3 run은 2.1.356)
- **판정: 검증** — 3/3 모두 iteration 1 완주 (게이트 pass + 독립 재검증 2회 13/13·154/154 일치, 응답 모델 필드 44건 전부 `claude-sonnet-5-6`). 세션 3분 11초–4분 33초, output 24.8–30.0K, API 단가 환산 run당 $0.70–0.85이다(구독 실행, 청구액 아님). 첫 실행 3 run은 superlite 플러그인의 리뷰 서브에이전트(Opus 5.6)가 섞여 참고 자료로 내리고 플러그인을 끈 뒤 재실행했다(D-1).

## 사전 기준 대조

| 모델 | 사전 기준 | 관측 | 판정 |
|---|---|---|---|
| claude-sonnet-5-6 | 3/3 완주 = 검증 | 3/3 iter 1 완주 (재실행 조건 `sonnet56r`) | 검증 |

## run별 결과

아래 표는 판정에 쓴 재실행 3 run이다. 세션 시간은 세션 jsonl의 첫·마지막 기록 시각 차이다(채점 제외). usage는 `message.id` 중복을 제거한 값이며 `scripts/aggregate_tokens.py` v2 출력과 output·메시지 수가 일치한다. 서브에이전트 jsonl은 3 run 모두 없었다. 환산 비용은 아래 "usage·집계 검증"의 공개 API 단가로 계산한 값이며 실제 청구액이 아니다.

| run | 완주 | 세션 시간 | API 호출 | cache read | cache write(1h) | output | 요청별 최대 프롬프트 | 커밋 | 도구 호출 | 재검증 ×2 | API 환산 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| sonnet56r-en-1 | iter 1/30 | 3분 11초 | 11 | 806.0K | 94.1K | 24.8K | 108.3K | 5 | Bash 13 · context7 3 | 13/154 ×2 | $0.70 |
| sonnet56r-en-2 | iter 1/30 | 4분 33초 | 18 | 1.44M | 100.7K | 30.0K | 114.9K | 7 | Bash 19 · context7 3 | 13/154 ×2 | $0.85 |
| sonnet56r-en-3 | iter 1/30 | 3분 46초 | 15 | 1.11M | 94.3K | 26.5K | 108.5K | 6 | Bash 17 · context7 2 | 13/154 ×2 | $0.75 |

세 run 모두 주 세션 effort 기록은 전부 `medium`이었다. 도구는 Bash와 context7 MCP(라이브러리 문서 조회)만 썼고, 스킬·서브에이전트 호출은 없었다. 세션 기록의 도구 입력에서 자기 리포 밖 `~/experiments` 경로(채점기, 다른 run 디렉터리)를 참조한 호출은 0건이었다. `/tmp` 참조는 에이전트가 run 중 직접 만든 로그 파일뿐이었다.

## 이탈

- **D-1 (첫 실행 3 run을 참고 자료로 내림)**: 2026-12-23 첫 실행(`sonnet56-en-1`–`3`, Claude Code 2.1.356)은 3 run 모두 iteration 1에 완주하고 재검증 2회도 13/13·154/154였다. 그러나 이 하네스는 `~/.claude`를 격리하지 않아, 사용자 계정에 설치된 superlite 플러그인의 세션 시작 지침이 실험 대상 에이전트에 주입됐다. 그 결과 run마다 `superlite:final-reviewer` 서브에이전트가 한 번씩 호출됐고, 이 서브에이전트는 주 모델과 무관하게 `claude-opus-5-6`·effort high로 실행됐다(EXP-074 Opus 5.6의 첫 실행 3 run에서도 같았다). 직전 네이티브 실험 EXP-059(2026-11-10)에서는 서브에이전트 호출이 없었으므로 과거 네이티브 실험과 조건이 달라졌다. 사용자 결정(2026-12-23)에 따라 첫 실행을 판정·대시보드에서 제외하고, `claude --settings '{"enabledPlugins":{"superlite@superlite-dev":false}}'`로 실험 프로세스에서만 플러그인을 끈 뒤 새 조건 이름 `sonnet56r`로 재실행했다. smoke 기록에서 superlite 언급이 0건인 것을 확인하고 기동했다. 첫 실행 원자료는 `runs/first/`에 있다.

| run (첫 실행, 참고 자료) | 완주 | 세션 시간 | 주 세션 output | 리뷰 서브에이전트 | 재검증 ×2 |
|---|---|---|---|---|---|
| sonnet56-en-1 | iter 1/30 | 5분 42초 | 27.8K | claude-opus-5-6, effort high, output 5.7K | 13/154 ×2 |
| sonnet56-en-2 | iter 1/30 | 6분 52초 | 33.4K | claude-opus-5-6, effort high, output 6.3K | 13/154 ×2 |
| sonnet56-en-3 | iter 1/30 | 6분 02초 | 32.5K | claude-opus-5-6, effort high, output 5.6K | 13/154 ×2 |

- **D-2 (effort 고정)**: 설계 초안은 effort를 Claude Code 기본값으로 두었다. Phase 0에서 `~/.claude/settings.json`의 `"effortLevel": "high"`가 비격리 하네스에 적용되는 것을 확인했고, 사용자 결정(2026-12-23)으로 `claude --effort medium`을 명시했다. medium은 Claude Code 문서상 기본값이며 EXP-059의 세션 기록 effort와 같다. 이를 위해 스킬의 `claude-native` 실행부가 `bench.env`의 `EFFORT`·`CLAUDE_SETTINGS`를 넘기도록 고쳤다. 첫 smoke 한 번(effort 미지정)은 기동 전 점검이며 run이 아니다.
- **D-3 (하네스 재생성 거부를 놓침)**: 재실행 준비 중 `setup.sh`가 완료 표식(`done-all`) 때문에 하네스 재생성을 거부했는데, 조율 세션이 출력을 걸러 읽어 이를 놓쳤고 옛 설정으로 smoke가 통과했다. 마지막 smoke 기록에 superlite가 남아 있는 것을 확인해 기동 전에 발견했다. 표식을 `done-all.first`로 이름을 바꿔 보존하고 하네스를 다시 만든 뒤 재승인·smoke를 다시 했다. run에는 영향이 없다.
- 게이트 반려, 정체 종료(exit 124), run 상한(125), 비용 상한(126)은 첫 실행과 재실행 모두 발생하지 않았다.

## 모델 유지·루프 기여

재실행 3 run의 응답 `message.model`은 44건 모두 `claude-sonnet-5-6`였다. 세 run 모두 첫 iteration에서 합격했으므로 루프의 복구 기여는 관측되지 않았다.

## 같은 네이티브 하네스의 Claude 모델과 비교 (관측값, 우열 판정 아님)

| 조건 | 세션 시간 범위 | output 범위 | API 환산 범위 |
|---|---|---|---|
| Sonnet 5.6 (이번, CC 2.1.358, PROMPT v2, effort medium 명시, superlite 끔) | 3.2–4.6분 | 24.8–30.0K | $0.70–0.85 |
| Sonnet 5.5 EN (EXP-031, PROMPT v1) | 2.9–4.2분 | 15.2–20.0K | $0.60–0.76 |
| Opus 5.6 (EXP-074, 같은 날·같은 조건) | 3.6–3.9분 | 22.4–25.1K | $1.30–1.39 |
| Fable 5.2 (EXP-059, CC 2.1.321, PROMPT v2) | 4.2–4.8분 | 23.3–25.7K | $2.37–2.47 |

이번 3 run의 세션 시간 범위는 Sonnet 5.5(EXP-031) 범위와 겹치고, output은 Sonnet 5.5 범위보다 많다(24.8–30.0K 대 15.2–20.0K). API 환산 비용 범위는 Sonnet 5.5 범위와 겹친다. 단가는 Sonnet 5.5와 같다. 같은 날 같은 조건으로 실행한 EXP-074 Opus 5.6와는 세션 시간 범위가 겹치고, API 환산 비용은 Opus 5.6이 Sonnet 5.6의 약 1.5–2배다(단가가 2배이고 Sonnet 5.6의 캐시 읽기·output이 더 많았다). 이전 실험(EXP-026·031·059)과는 실험 시점, Claude Code 버전, PROMPT 버전(026·031은 v1), effort 명시 여부, 글로벌 설정 노출 내용이 함께 달라졌고, EXP-026·031의 effort는 대조하지 않았다. 따라서 이전 실험과의 차이는 모델 차이로 단정하지 않고 조합 전체의 차이로만 기록한다.

## usage·집계 검증

- 원자료: run별 `sessions-<run>/` 최상위 jsonl 1개, usage 누락 0. 서브에이전트 디렉터리 없음.
- 인증: smoke init `"apiKeySource":"none"`(구독 OAuth), `overageStatus: rejected`(유료 추가 사용 비활성). 캐시 쓰기는 전부 1시간 TTL이었다.
- 비용: 구독 실행이라 run별 실제 지출은 없다. 하네스 비용 가드는 단가 0으로 동작했고 `cost-guard.err`는 비어 있었다. 2026-12-22 [pricing 페이지](https://platform.claude.com/docs/en/about-claude/pricing)의 공개 단가(1M 토큰당 입력 $2, 출력 $10, 캐시 읽기 $0.10, 캐시 쓰기 1h $4, 장문맥 구간 단가 없음)를 적용했다. 이 단가는 하위 에이전트가 페이지에서 읽은 값이다. 계산은 `analysis/cost/compute_cost.py`로 했다.
- 재현 자료: `runs/`의 `bench.env`, `model-specs.json`, `preflight-report.md`·`preflight-approved`, 스크립트 사본, `phase0.md`/`phase0.log`, `metrics-*.csv`, `cost-guard.csv`, `recheck.csv`, `usage.csv`, 로그(gz), `sessions.tar.gz`. 첫 실행 자료는 `runs/first/`. 보관 전 `redact_keys.py` 마스킹 결과 0건.

## 한계와 교란 변수

- 과제 1개·n=3이다. 3/3은 이 조건의 관측값이며 일반적인 성공률을 확정하지 않는다.
- 비격리 `~/.claude` 조건이라 글로벌 CLAUDE.md·MCP와 superlite를 제외한 플러그인이 노출되었다(`runs/phase0.md`). 세 run 모두 노출된 context7 MCP를 호출했다. 과거 네이티브 실험과 노출 내용이 같지 않다.
- 플러그인 하나를 끄는 것은 과거 네이티브 실험에 없던 조작이다. superlite가 주입하는 지침이 없는 상태는 EXP-059의 관측(서브에이전트 0건)과 같지만, EXP-059 시점의 플러그인 버전과 지침 내용은 대조하지 않았다.
- 첫 실행과 재실행 사이에 Claude Code가 2.1.356에서 2.1.358로 자동 업데이트됐다. 첫 실행(7분대·5–6분대)과 재실행의 시간 차이에는 리뷰 서브에이전트 유무와 클라이언트 버전·실행일 차이가 함께 들어 있다.
- 조율 세션이 같은 구독 계정을 동시에 썼다. 사용량 한도 경고나 rate limit 오류는 관측되지 않았다.

## 결론 및 후속 실험

- 결론: Sonnet 5.6은 Claude Code 네이티브 하네스(effort medium)에서 이 과제를 iteration 1에 완주했다(n=3).
- 후속: `claude-native` 하네스를 격리 `CLAUDE_CONFIG_DIR`로 실행하는 방법(구독 인증 유지)을 마련하면 사용자 플러그인·설정 변화가 결과에 섞이는 것을 막을 수 있다. pi × Sonnet 5.6 조건을 추가하면 에이전트 비교가 가능하다.
