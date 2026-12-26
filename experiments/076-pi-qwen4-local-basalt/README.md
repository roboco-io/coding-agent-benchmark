# EXP-076: pi × 로컬 Qwen 4 (Basalt, RTX 5060 Ti 16GB) 랄프 루프 완주 검증 (EN n=3)

> 상태: **완료** (2026-12-26, 판정 M-68 검증 3/3). 결과: [report.md](report.md). 실행 뒤 시간 측정용 1 run을 추가했다(이탈 D-1·D-2).

## 가설

- 가설 코드·문장: [M-68](../../hypotheses/catalog.md) — pi coding agent(`pi -p` 0.87.1)로 소비자용 GPU(RTX 5060 Ti 16GB) 한 대에서 실행한 Qwen4-35B-A3B 3.0bpw 양자화(Basalt 0.11.0, 컨텍스트 131,072, reasoning effort high, pi 정본 지속 지침, 파일 시스템 격리)는 격리·무개입 랄프 루프로 RealWorld 백엔드(Hurl 13/13·154/154)를 상한 30 iteration·20분 안에 완주할 수 있다 (EN n=3).
- 질문 유형: **완주 가능성**. 사용자 지시(2026-12-26 "local llm 으로 QWEN 4 벤치마크 진행해줘")에 따른 실험이다.
- 판정: 게이트 통과와 독립 재검증 2회 일치(13/13·154/154)를 함께 충족한 run을 완주로 센다. **검증** 3/3, **부분 검증** 1–2/3, **기각** 0/3. 모델 외적 장애(PC·엔진 중단, 네트워크 단절, 다른 사용자의 엔진 동시 사용, 하네스 결함)로 끝난 run은 **run 단위 보류**.
- EXP-068의 `qwen4-35b-a3b`(DashScope)와 병치하되 우열을 단정하지 않는다. 두 실험은 가중치 양자화, 추론 엔진, 샘플링, 컨텍스트 한도, 최대 출력, 실행 시점이 다르다. 차이를 양자화 하나로 귀속하지 않는다.

## 조건

| 항목 | 값 |
|---|---|
| pi 모델 ID | `basalt/qwen4` (조건 이름 `q4local`) |
| 가중치 | `Qwen4-35B-A3B-STQ-3.000bpw-16GB.basalt` (커뮤니티 제작 양자화) |
| 엔진 | Basalt 0.11.0, KV 캐시 int8, 컨텍스트 131,072 |
| 하드웨어 | Windows 11 PC, RTX 5060 Ti 16GB, RAM 32GB, PCIe Gen2 고정 |
| 샘플링·추론 | 중계 서버가 모든 요청에 temperature 1.0, top_p 0.95, top_k 20, `reasoning_effort: high`를 강제한다 |
| 연결 | 에이전트와 채점기는 맥북에서 실행하고, 추론만 Tailscale 경유로 PC의 중계 서버(18081)를 호출한다. 중계 서버는 메시지와 도구 호출을 변환하지 않는다 |
| 최대 출력 | 32,000 (pi 설정) |
| 하네스 | pi 0.87.1, `PI_PERSISTENCE=on`, `PI_SANDBOX=on`, PROMPT EN 정본 v2 |

- 컨텍스트 131,072는 사전 점검 기준(200,000 이상)에 미달해 **부적합**으로 판정된다. 다만 EXP-068의 같은 계열 모델 3 run은 최대 프롬프트가 52K–79K였다. 이를 근거로 진행 여부를 사용자에게 묻는다.
- 2026-12-26 맥북에서 보낸 탐침의 생성 속도는 194 tok/s(4,000 토큰, 1회)였고, `completion_tokens`가 `reasoning_tokens`를 포함했다.
- 설정 파일: [runs/pi-models.json](runs/pi-models.json), [runs/model-specs.json](runs/model-specs.json), [runs/bench.env](runs/bench.env).

## 과제·예산·계측

- 과제, 채점기, 완료 기준은 정본과 같다(Hurl 13파일, 30 iteration, run당 20분, 정체 감시 300초). 3 run을 순차 실행한다.
- API 과금은 없다. 단가를 0으로 두며 비용 가드는 형식상 유지한다. 전력 비용은 측정하지 않는다.
- usage는 `usage_pi.py`(responseId dedup)로 집계하고, PC 중계 서버의 요청 기록(`requests.jsonl`)과 대조한다. 같은 기록으로 실험 외 요청이 섞였는지도 확인한다.

## Phase 0 기록

- [x] preflight 보고서·사용자 승인 (2026-12-26, "부적합 감수하고 진행 (Recommended)")
- [x] 스모크 PASS (2026-12-26 12:56, sandbox 탐침 OWN-OK·지속 지침 암호 단어 일치)
