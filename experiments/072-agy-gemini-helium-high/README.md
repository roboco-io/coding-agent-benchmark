# EXP-072: agy × Gemini Helium (effort high) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-12-19, 판정 검증 — 3/3). 결과: [report.md](report.md). [실험 품질 규칙](../../docs/experiment-quality-rules.md)을 적용한다.

## 가설

- 가설 코드·문장: [M-64](../../hypotheses/catalog.md) — Antigravity CLI(agy) × `gemini-helium`(effort high, Google 계정 구독 인증)은 EN 정본(PROMPT v2) 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 run 상한 20분·30 iteration 안에 무개입 완주할 수 있다 (EN n=3).
- 질문 유형: **완주 가능성**, 보조로 **effort 비교**. 사용자 지시(2026-12-19 "구글 제미나이 헬륨으로 벤치마크 진행해", 조건 선택 "agy 구독·high+low 각 3 run")에 따른 실험이다. effort high는 EXP-072, low는 EXP-073이며 두 실험은 effort만 다르다. 하네스가 effort를 실험 단위로만 지정하므로 두 실험으로 나눴다(EXP-069·070과 같은 방식).
- 주 지표: 완주 수. 보조 지표: 완주 iteration, 세션 시간, 토큰 대리지표(`usage_agy.py`, thinking은 output 포함), API 단가 환산 비용(청구 비용 아님).
- 판정: 게이트 `pass`와 독립 재검증 2회 `13,154`가 모두 성립한 run을 완주로 센다. 3/3 **검증**, 1–2/3 **부분 검증**, 0/3 **기각**, 제공자·하네스 장애나 구독 사용량 한도·인증 만료로 끝난 run은 **run 단위 보류**.

## 조건

| 조건 | 모델·추론 설정 | 실행 도구 | 인증·연결 | 원자료 |
|---|---|---|---|---|
| heliumhigh | `gemini-helium`, `--effort high` | Antigravity CLI(agy) 1.6.1 | Google 계정 구독 OAuth(`AGY_AUTH=subscription`, `authMethod=consumer`), 격리 HOME | `runs/` |

- 모델: Gemini Helium은 2026-12-18 GA이며 공식 문서상 `gemini-4-hydrogen`의 후속이다. Gemini API 모델 목록에는 `gemini-4-helium`도 있으나 공식 문서에 없어 `gemini-helium`만 쓴다. agy 구독 목록에 `gemini-helium-{low,medium,high,xhigh}`가 있다(2026-12-19 확인). 사양·단가는 [runs/model-specs.json](runs/model-specs.json).
- agy 버전: 조사 시점(2026-12-19 07시대) `agy --version`은 1.5.30이었고, 같은 날 07:51 자동 업데이트로 1.6.1이 됐다. smoke(08:22)와 run은 1.6.1로 실행했다. model-specs.json의 provider 문구는 승인 시점 값(1.5.30)을 그대로 둔다.
- 격리: agy 하네스는 격리 HOME만 쓰며 pi의 `PI_SANDBOX`(파일 시스템·`/tmp` 격리)는 없다. 사후에 세션 기록의 하네스·`/tmp` 경로 참조를 검사한다.

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 정본과 같다(EN 정본 v2, Hurl 13파일·154 요청, 30 iteration, run당 20분, 정체 감시 300초). EXP-072 3 run을 끝낸 뒤 EXP-073 3 run을 순차 실행한다.
- 비용: 구독 실행이라 run별 실제 지출은 없다. 하네스 단가 0, `RUN_BUDGET_USD=1`·`EXP_BUDGET_USD=3`은 형식상 둔다(EXP-054·063 방식). API 환산(입력 $1.50·캐시 $0.075·출력 $7.50/1M, 2026-12-19 AI Studio 가격 페이지)은 보고 단계에서만 계산한다.
- 비교 기준선: EXP-063 `gemini-4-hydrogen`(agy 1.5.14, 구독, effort high, 3/3 iteration 1, 세션 4:04–4:24, 환산 $0.48–0.52). agy 버전과 실행일이 다르므로 차이는 조합 전체의 차이로 서술한다. effort 비교 상대는 EXP-073.
- usage는 토큰 대리지표이며 청구 비용이 아니다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-12-19, "진행 (권장)") — [runs/preflight-report.md](runs/preflight-report.md)
- [x] 스모크 PASS (2026-12-19 08:22, `authMethod=consumer`) — [runs/phase0.md](runs/phase0.md)
