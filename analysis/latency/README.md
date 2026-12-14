# 호출당 관측 대기 시간·세션 시간 분해 (2026-10-03)

대시보드 성능 매트릭스의 "호출당 관측 대기"와 "세션 중 모델 대기 비중" 열, 원 수치 표의 모델 대기·도구 시간·모델 호출·모델 대기 1초당 output 열의 근거다. 모델 속도 측정이 아니라, 각 실험 run의 세션 기록에서 관측한 대기 시간이다.

## 정의

- 세션 기록을 시간순으로 읽는다. 직전 이벤트부터 다음 이벤트까지의 구간을, 다음 이벤트가 모델 산출물(응답·도구 호출·reasoning·메시지)이면 **모델 대기**, 도구 결과이면 **도구 실행**으로 귀속한다.
- **모델 호출 수**는 서로 다른 모델 응답의 수다. Codex는 `last_token_usage`가 있는 `token_count` 이벤트 수, pi는 assistant 메시지 수, Claude Code는 assistant 레코드의 고유 `message.id` 수다. Claude Code는 스트리밍 때문에 같은 `message.id`가 여러 줄로 기록되므로 한 번만 세고, output 토큰은 `message.id`별 최댓값으로 중복을 제거해 합산한다.
- **호출당 대기** = 모델 대기 / 모델 호출 수(run 단위). **모델 대기 비중** = 모델 대기 /(모델 대기 + 도구 실행). **모델 대기 1초당 output** = output 토큰 / 모델 대기.
- 대상 세션은 run의 소요 시간으로 기록된 iteration까지다. run에 세션이 여러 개이면(iteration 재시작) 앞쪽부터 기록된 소요 시간에 가장 가까운 개수까지를 합산한다(`collect.py`의 `select`). 완주 뒤에 추가된 재검증 세션(예: EXP-010 48-1의 두 번째 세션 84초)은 제외한다. Solar Open 2(EXP-015)는 대시보드 iter 표기(2)에 맞춰 2개로 고정했다. 세션 시간 합은 기록된 소요 시간과 -0.7분 이내(EXP-015 -0.67, gpt-5.6-sol sol-2 -0.53, pi × qwen3.8-max run 1 -0.72, 나머지 대부분 0.5분 이내)로 맞는다.
- Claude Code 서브에이전트 세션(`<세션 id>/subagents/*.jsonl`, EXP-028 en-2, EXP-015 solar-1, EXP-020 pro4-2)은 별도 세션으로 분해해 run에 합산한다. 부모 세션이 서브에이전트를 기다리는 시간은 부모 쪽에서도 도구 실행으로 잡히므로 이 run들의 도구 시간과 `wall_s`(부모 세션 합)에는 겹침이 있다. `wall_s`는 부모 세션만의 합이고, `model_s`·`model_calls`·`output_tokens`에는 서브에이전트가 포함된다.

## 방법과 검증

- `timeline.py`: Codex·pi·Claude Code 세션 파서와 구간 귀속(`analyze`). 기존 `analysis/gpt61-sol-slowdown/timeline.py`는 이 스크립트를 호출하는 래퍼이며 같은 출력(codex, pi)을 낸다.
- `collect.py`: `analysis/cost/usage_all_runs.csv`의 EN run과 `source_path`로 세션을 찾아 `runs.csv`를 만든다. tar.gz는 임시 디렉터리에 풀어서 읽는다. 실행: `python3 analysis/latency/collect.py <임시 디렉터리>`.
- `build_dashboard_data.py`: `runs.csv`를 `dashboard/index.html`의 `LAT` 상수로 반영한다.
- **2026-10-08 추가 (EXP-035/036 gemini-3.8-flash)**: 두 실험은 대시보드 반영 때 이 분석에 추가되지 않아 해당 열이 비어 있었다. EXP-036(pi)은 기존 pi 파서로, EXP-035(Antigravity CLI)는 새 `agy` 파서로 분해해 `runs.csv`에 6 run을 추가했다.
  - `agy` 파서: `transcript_full.jsonl`의 도구 결과 단계(GENERIC) 본문 `Created At`(도구 시작 = 직전 모델 응답 완료)을 모델 이벤트로, `Completed At`(도구 종료)을 도구 이벤트로 쓴다. 백그라운드 작업 대기(`schedule` 타이머)는 결과에 `Completed At`이 없으므로, 타이머 만료를 알리는 SYSTEM_MESSAGE 시각을 도구 이벤트로 써서 대기를 도구 쪽에 넣는다(이 처리를 빼면 EXP-035 run 2의 모델 대기가 54초 많게 잡혔다).
  - 한계: agy 시각은 초 단위이고, 도구 호출이 없는 마지막 응답의 생성 시간은 완료 시각이 없어 빠진다. 세션 시간 합은 기록된 소요 시간과 -0.5분 이내로 맞는다(17.3/17.5, 15.3/15.5, 22.0/22.4분).
  - 교차 확인: 같은 모델을 밀리초 단위로 기록하는 pi(EXP-036)의 호출당 대기 6.1–7.7초·모델 대기 비중 86–94%가 agy(EXP-035)의 6.5–8.1초·88–95%와 같은 범위다.
- **2026-10-11 추가 (EXP-045 pi × qwen3.8-27b)**: 3 run을 `runs.csv`에 덧붙였다. 같은 날 `collect.py`가 2026-10-08 하네스 이동(`~/ralph-expNNN` → `~/experiments/ralph-expNNN`) 뒤 원자료를 찾지 못해 전체 실행이 실패하던 문제를 경로 대체로 고쳤다. 단 전체 재생성은 agy 행(EXP-035)을 다루지 못하므로, 이번에는 EXP-045 행만 계산해 덧붙였다.
- **2026-10-11 추가 (EXP-046 pi × GLM-5.3-Flash)**: 3 run을 `runs.csv`에 덧붙였다. EXP-045와 같은 이유(전체 재생성은 agy 행을 다루지 못함)로 `collect.py`의 `runfiles`·`select`를 EXP-046 행에만 적용해 계산했다. 세션 시간 합(537·425·661초)은 기록된 소요 시간(8.97·7.08·11.03분)과 0.1분 이내로 맞는다.
- **2026-10-16 추가 (EXP-047 pi × gemini-4-argon)**: 3 run을 `runs.csv`에 덧붙였다. EXP-045·046과 같은 이유로 EXP-047 행만 계산했다. 원자료는 리포에 보관된 마스킹본 `experiments/047-pi-gemini4-argon/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `timeline.py`의 pi 파서(`analyze`)로 읽었다(로컬 원본 세션에는 키가 남아 있어 쓰지 않았다). 세션 시간 합(968·778·730초)은 기록된 소요 시간(16.15·12.97·12.17분)과 0.1분 이내로 맞는다.
- **2026-10-18 추가 (EXP-048 DeepSeek V4.1-Flash-1017)**: 3 run을 `runs.csv`에 덧붙였다. EXP-045–047과 같은 이유로 `collect.py`의 `runfiles`·`select`를 EXP-048 행에만 적용했다. 원자료는 리포 보관본 `experiments/048-deepseek-flash-1017/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `timeline.py`의 Claude Code 파서로 읽었다. 세션 시간 합(242·178·292초)은 기록된 소요 시간(4.07·2.97·4.88분)과 0.1분 이내로 맞는다.
- **2026-10-19 추가 (EXP-049 pi × Muse Spark Open)**: 3 run을 `runs.csv`에 덧붙였다. EXP-045–048과 같은 이유로 `collect.py`의 `runfiles`·`select`를 EXP-049 행에만 적용했다. 원자료는 리포 보관 마스킹본 `experiments/049-pi-muse-spark-open/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `timeline.py`의 pi 파서로 읽었다(로컬 원본 run 2 세션에는 키가 남아 있어 쓰지 않았다). 세션 시간 합(371·402·313초)은 기록된 소요 시간(6.18·6.70·5.22분)과 0.1분 이내로 맞는다.
- **2026-10-19 추가 (EXP-050 pi × DeepSeek V4.1-Flash-1017)**: 3 run을 `runs.csv`에 덧붙였다. EXP-045–049와 같은 이유로 `collect.py`의 `runfiles`·`select`를 EXP-050 행에만 적용했다. 원자료는 리포 보관본 `experiments/050-pi-deepseek-flash-1017/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `timeline.py`의 pi 파서로 읽었다. 세션 시간 합(266·293·268초)은 기록된 소요 시간(4.43·4.88·4.47분)과 0.1분 이내로 맞는다.
- **2026-10-25 추가 (EXP-051 pi × Kimi K3.1 Pro·Pro Highspeed)**: 6 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × kimi-k3.1-pro`·`pi × kimi-k3.1-pro-highspeed`다. 보관본 `experiments/051-pi-kimi-k31/runs/sessions.tar.gz` 하나에 두 조건이 함께 들어 있어, `collect.py`의 `runfiles`가 쓰는 `en-<번호>` 필터로는 k31pro-en-N과 k31hs-en-N이 섞인다. 그래서 EXP-051 행에만 `sessions-<run_id>/` 디렉터리 이름으로 파일을 거른 뒤 `select`와 `timeline.py`의 pi 파서를 적용했다(run마다 세션 1개). 세션 시간 합(611·438·546·313·224·256초)은 기록된 소요 시간(10.18·7.29·9.09·5.21·3.74·4.26분)과 0.1분 이내로 맞는다.
- **2026-10-25 추가 (EXP-052 Claude Code × Kimi K3.1 Pro·Pro Highspeed 직결)**: 완주한 5 run을 `runs.csv`에 덧붙였다. 행 이름은 `kimi-k3.1-pro`·`kimi-k3.1-pro-highspeed`다. 미완주한 k31pro-en-3(run 상한 도달, 완료 미선언)은 대시보드 행의 run 목록에서 빠지므로 여기에도 넣지 않았다. 보관본 `experiments/052-kimi-k31-direct/runs/sessions.tar.gz`에 두 조건이 함께 들어 있어 `collect.py`의 `en-<번호>` 필터 대신 `sessions-<run_id>/` 경로로 걸렀다. 기록 시간은 iteration별 활성 세션 시간 합이다. 정체 감시(300초)로 끝난 iteration의 대기 시간은 응답이 없는 구간이라 `timeline.analyze`의 wall에서도 빠지며, 계산한 wall이 기록 시간과 일치한다(예: k31pro-en-1 843초 = 14.05분). k31hs-en-3은 iteration 2개(세션 2개)를 합쳤다.
- **2026-10-25 추가 (EXP-053 pi × glm-5.3·glm-5.3-prime, OpenRouter)**: 6 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × glm-5.3`·`pi × glm-5.3-prime`이다. 보관본 `experiments/053-pi-glm53/runs/sessions.tar.gz` 하나에 두 조건이 함께 들어 있어 EXP-051과 같이 `sessions-<run_id>/` 디렉터리로 파일을 거른 뒤 `timeline.py`의 pi 파서를 적용했다(run마다 세션 파일 1개, 모두 iteration 1 완주라 `select` 없이 전체를 썼다). 6 run 모두 분해한 wall이 기록된 세션 시간(`recorded_min`)과 일치했다.
- **2026-10-27 추가 (EXP-054 Codex × gpt-6.1-terra)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `gpt-6.1-terra`다. 원자료는 리포 보관본 `experiments/054-gpt61-terra-codex/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `timeline.py`의 Codex 파서로 읽었다(run마다 rollout 1개, 모두 iteration 1 완주라 `select` 없이 전체를 썼다). 세션 시간 합(97·128·120초)은 기록된 소요 시간(1.67·2.17·2.03분)과 0.1분 이내로 맞는다.
- **2026-10-28 추가 (EXP-055 pi × gpt-6.1-terra, EXP-057 pi × gpt-6.1-terra + 지속 지침)**: 6 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × gpt-6.1-terra`(EXP-055)와 `pi × gpt-6.1-terra + persistence`(EXP-057, 지속 지침이 들어간 행 — 2026-10-28부터 pi 정본)다. 원자료는 각 실험의 `runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-<run_id>/` 아래 전체 세션을 `timeline.py`의 pi 파서로 읽었다. EXP-055는 run마다 세션이 6·5·7개(iteration 수와 같음)이고 EXP-057은 1개다. 호출 수(57·48·63, 22·22·24)와 output(10,960·9,050·11,427, 5,611·5,703·5,382)이 `usage-pi.csv`와 일치했다. 주의: `wall_s`는 세션 시간의 합이라 iteration 사이의 채점 대기를 포함하지 않으므로, EXP-055의 `wall_s`(187·169·196초)는 기록된 세션 시간(261·243·284초)보다 짧다. 이 차이(74·74·88초)는 5-6번의 iteration 사이 채점·재시작 시간이다. EXP-057은 세션 하나라 차이가 4-8초(103/107, 95/98, 100/104)다. EXP-056(PROMPT v1, 중단)은 완주 run이 없어 넣지 않았다.
- **2026-11-10 추가 (EXP-059 Claude Code × Fable 5.2 네이티브)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `Fable 5.2`다. 원자료는 리포 보관본 `experiments/059-fable52-ralph/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-<run_id>/` 아래 세션을 `timeline.py`의 Claude Code 파서로 읽었다(run마다 세션 1개, 서브에이전트 세션 없음, 모두 iteration 1 완주라 `select` 없이 전체를 썼다). 호출 수(19·19·18)와 output(25,673·23,657·23,300)이 `runs/usage.csv`와 일치하고, 세션 시간 합(283·274·248초)은 기록된 소요 시간(4.78·4.63·4.20분)과 0.1분 이내로 맞는다.
- **2026-11-11 추가 (EXP-060 pi × Muse Ember, OpenRouter Meta 고정)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × muse-ember`다. 원자료는 리포 보관본 `experiments/060-pi-muse-ember/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-<run_id>/` 아래 세션을 `timeline.py`의 pi 파서로 읽었다(run마다 세션 1개, 모두 iteration 1 완주라 `select` 없이 전체를 썼다). 호출 수(26·37·51)와 output(15,138·18,429·22,057)이 `runs/usage-pi.csv`와 일치하고, 세션 시간 합(모델+도구 108·131·219초)은 기록된 소요 시간(1.80·2.20·3.65분)과 0.1분 이내로 맞는다. 이 3 run은 AC 전원 재실행 결과다. 같은 날 배터리 저전력 모드로 먼저 실행한 3 run은 로컬 도구 시간 중앙값이 62초(AC는 30초)로 약 2배였고, 원자료를 `experiments/060-pi-muse-ember/runs/lowpower/`로 옮겨 `runs.csv`와 대시보드에서 뺐다. 전원 조건 비교는 [EXP-060 보고서](../../experiments/060-pi-muse-ember/report.md)의 "전원 조건 비교" 절에 있다.
- **2026-11-22 추가 (EXP-063 agy × Gemini 4 Carbon·Neon·Hydrogen, 구독 인증)**: 9 run을 `runs.csv`에 덧붙였다. 행 이름은 `gemini-4-carbon`·`gemini-4-neon`·`gemini-4-hydrogen`이다. 원자료는 `~/experiments/ralph-exp063/sessions-<run_id>/.gemini/antigravity-cli/brain/*/.system_generated/logs/transcript_full.jsonl`(보관본 `experiments/063-agy-gemini4/runs/sessions.tar.gz`)을 `timeline.py`의 agy 파서로 읽었다(run마다 대화 1개, 모두 iteration 1 완주). 응답 수와 output이 `runs/usage-agy.csv`와 일치한다. 세션 시간 합은 기록된 소요 시간보다 0.3–0.5분 짧다(agy의 마지막 응답 생성 시간이 빠지는 기존 한계). 응답당 모델 대기는 Carbon 28–41초, Neon 17–21초, Hydrogen 7–9초였다.
- **2026-11-24 추가 (EXP-064 pi × Solar Mini 4.5 Preview·Solar Pro 4·Solar Pro 4 Contributor, Upstage 직결)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × solar-mini-4-5-preview`·`pi × solar-pro-4`·`pi × solar-pro-4-contributor`다. 원자료는 리포 보관본 `experiments/064-pi-upstage-solar/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-<run_id>/` 아래 전체 세션을 `timeline.py`의 pi 파서로 읽었다. mini45·pro4c는 세션 1개, pro4는 iteration 1·2의 세션 2개를 합산했다. 호출 수(199·301·158)와 output(74,787·146,559·63,262)이 `runs/usage-pi.csv`와 일치한다. mini45의 호출 199건에는 요청 한도 초과(429) 오류 응답 100건이 들어 있어 호출당 대기(3.1초)는 오류 응답을 포함한 평균이고, 세션 시간 합(679초)이 기록된 소요 시간(11.57분)과 0.3분 이내로 맞는다. pro4는 세션 시간 합(2157초 = 35.9분)이 기록된 소요 시간(38.43분)보다 2.5분 짧다. 두 iteration 사이의 하네스 채점·재시작 시간이 세션 기록에 없기 때문이며, 모델 대기·도구 시간 분해에는 영향이 없다. pro4c는 1025초(17.1분) 대 17.37분이다. 이 3 run은 run 상한 40분(비정본)에서 실행했고 n=1이다.
- **2026-11-24 추가 (EXP-064 pi × Solar Mini 4.5 Preview 추가 2 run)**: 사용자 지시로 늘린 mini45-en-2·en-3 2 run을 `runs.csv`에 덧붙였다(보관본 `sessions.tar.gz`의 `sessions-<run_id>/`, `timeline.py` pi 파서, run마다 세션 1개). 호출 수(96·79)와 output(47,973·38,928)이 `runs/usage-pi.csv`와 일치하고, 세션 시간 합(404·303초)은 기록된 소요 시간(7.0·5.33분)과 0.3분 이내로 맞는다. 두 run 모두 429 오류 응답이 29건씩 들어 있다. en-3은 하네스 디렉터리와 이전 run을 읽은 노출 run(D-6)이라 독립 시행이 아니지만 EXP-036 run 3과 같이 행에 포함했다.
- **2026-11-24 정정 (EXP-064 Mini 4.5 Preview)**: 공개 결과가 파일 시스템 격리 조건 `mini45sb` 3 run으로 바뀌어, 비격리 mini45 3 run 행(en-1·2·3)을 `runs.csv`에서 빼고 `mini45sb-en-1·2·3` 3 run을 보관본 `sessions.tar.gz`의 `sessions-<run_id>/`에서 `timeline.py` pi 파서로 계산해 넣었다. 호출 수(52·152·179)와 output이 `runs/usage-pi.csv`와 일치한다. 세 run 모두 429 오류 응답(4·62·77건)을 호출 수에 포함한다.
- **2026-11-24 추가 정정 (EXP-064 Mini 4.5 Preview 429 대기 제외)**: 사용자 지시로 Mini 4.5 Preview(`mini45sb`) 공개 시간에서 요청 한도 초과(HTTP 429) 대기를 뺐다. 대기 시간은 429 응답마다 (실패한 요청 시작 → 다음 요청 시작)의 합이며 pi 세션의 assistant message 타임스탬프로 구했다(en-1 12.3초, en-2 200.8초, en-3 264.9초). 이 행에서는 `wall_s`와 `model_s`에서 그 대기를 뺐고(`tool_s`·호출 수·output은 그대로), `s_per_call`·`out_per_model_s`·`model_share`를 다시 계산했으며 `recorded_min`을 공개 시간(4.10·7.07·7.63분)으로 바꿨다. 호출 수에는 429 오류 응답이 그대로 들어 있다. Pro 4·Contributor는 429가 없어 그대로다.
- **2026-11-24 재정정 (EXP-064 Mini 4.5 Preview, phase6 2 run만 공개)**: 사용자 지시로 429 스로틀링(en-1·2·3은 4·62·77건)을 받은 격리 run은 공개 지표에서 참고 자료로 내렸다. 그래서 `mini45sb-en-1·2·3` 행을 `runs.csv`에서 빼고, 6단계(phase6)에서 새로 실행한 `mini45sb-en-4·5` 2 run을 보관본 `sessions.tar.gz`의 `sessions-<run_id>/`에서 `timeline.py` pi 파서로 계산해 넣었다. 호출 수(62·129)와 output(52,749·69,086)이 `runs/usage-pi.csv`와 일치한다. en-4는 429가 0건이라 보정이 없고(세션 시간 334초, 기록 5:49), en-5는 429 오류 응답 13건의 스로틀링 대기 37.1초(429 응답마다 실패한 요청 시작 → 다음 요청 시작의 합, pi 메시지 타임스탬프 기준)를 `wall_s`와 `model_s`에서 뺐다(`tool_s`·호출 수·output은 그대로, 계산한 세션 시간 432.5초에서 395초). `s_per_call`·`out_per_model_s`·`model_share`는 다시 계산했고 `recorded_min`은 공개 시간(5.82·6.87분, 기록값 5:49·7:29)이다. 호출 수에는 en-5의 429 오류 응답 13건이 들어 있다.
- **2026-11-30 추가 (EXP-065 pi × Inkling 2 Mini, OpenRouter PrimeIntellect 고정)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × inkling-2-mini`다. 원자료는 리포 보관본 `experiments/065-pi-inkling2-mini/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-<run_id>/` 아래 세션을 `timeline.py`의 pi 파서로 읽었다(run마다 세션 1개, 모두 iteration 1 완주라 `select` 없이 전체를 썼다. 보관본에 함께 든 중단 run `aborted-d1-sessions-ink2mini-en-1`은 제외). 호출 수(58·64·72)와 output(39,090·55,707·68,903)이 `runs/usage-pi.csv`와 일치하고, 세션 시간 합(229·261·373초)은 기록된 소요 시간(3.82·4.33·6.21분)과 일치한다. 호출당 대기는 2.5–3.8초, 모델 대기 비중은 61–74%다.
- **2026-11-30 추가 (EXP-066 pi × Inkling 2 Mini, OpenRouter PrimeIntellect fast 엔드포인트 고정)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 EXP-065와 구분하려고 `pi × inkling-2-mini (fast)`로 했다. 원자료는 리포 보관본 `experiments/066-pi-inkling2-mini-fast/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-<run_id>/` 아래 세션을 `timeline.py`의 pi 파서로 읽었다(run마다 세션 1개, 모두 iteration 1 완주). 호출 수(56·95·61)와 output(34,345·59,181·42,466)이 `runs/usage-pi.csv`와 일치하고, 세션 시간 합(157·258·195초)은 기록된 소요 시간(2.62·4.31·3.24분)과 일치한다. 호출당 대기는 1.9–2.0초(EXP-065 표준 fp4 엔드포인트 2.5–3.8초), 모델 대기 1초당 output은 317–349토큰(EXP-065 249–348), 모델 대기 비중은 63–73%다. 조건별 3 run이라 엔드포인트 간 차이를 검증한 것은 아니다.
- **2026-12-05 추가 (EXP-067 pi × Solar Mini 4.5 정식 출시판, Upstage 직결)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × solar-mini-4-5`다(EXP-064 `pi × solar-mini-4-5-preview` 행과 별개). 원자료는 리포 보관본 `experiments/067-pi-solar-mini45/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-mini45u-en-N/` 아래 세션을 `timeline.py`의 pi 파서로 읽었다(run마다 세션 1개, 모두 iteration 1 완주라 `select` 없이 전체를 썼다. 보관본에 함께 든 2026-12-04 참고 run `mini45`·`mini45t`는 제외). 호출 수(72·98·60)와 output(66,489·77,035·54,039)이 `runs/usage-pi.csv`와 일치하고, 세션 시간 합(400·434·380초)은 기록된 소요 시간(6.67·7.22·6.33분)과 0.02분 이내로 맞는다. 호출당 대기는 3.6-4.6초, 모델 대기 1초당 output은 197-221토큰, 모델 대기 비중은 72-82%다. HTTP 429는 0건이라 대기 보정은 없다. 조건별 3 run이라 EXP-064 preview 행과의 속도 차이는 판정하지 않는다.
- **2026-12-08 추가 (EXP-068 pi × Qwen4 35B-A3B·Qwen4 Max, DashScope intl 직결)**: 6 run을 `runs.csv`에 덧붙였다. 행 이름은 `pi × qwen4-35b-a3b`·`pi × qwen4-max`다. 원자료는 리포 보관본 `experiments/068-pi-qwen4/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `sessions-<run_id>/` 아래 세션을 `timeline.py`의 pi 파서로 읽었다(run마다 세션 1개, 모두 iteration 1 완주라 `select` 없이 전체를 썼다). 호출 수(58·37·55, 28·33·31)와 output(51,066·27,539·31,046, 22,032·20,060·21,468)이 `runs/usage-pi.csv`와 일치하고, 세션 시간 합(596·321·362·278·267·263초)은 기록된 소요 시간(9.93·5.33·6.02·4.63·4.43·4.38분)과 0.1분 이내로 맞는다. `build_dashboard_data.py`로 `LAT`를 다시 만들었고 바뀐 항목은 이 두 행뿐이다.
- 검증: Codex EXP-033은 기존 분석(587/557/31초, 31호출, 16.2K)과 일치했다. 전체 73 run에서 `wall_s`가 대시보드 소요 시간과 거의 일치했다(대부분 -0.2분 이내). Claude Code는 EXP-026 en-1이 494초(기록 8.35분), output 28,166으로 대시보드의 28.2K와 일치했고 EXP-023 fable-1은 408초(6.9분), 31,102 토큰이었다.

## 범위

- 영어 프롬프트(EN) run만 분석했다. 대시보드의 EN 중앙값에 쓰인 24개 행, 73개 run 모두 원자료를 찾았다. 이 수는 최초 분석 시점 기준이며, 이후 실험을 덧붙여 2026-11-11 현재 `runs.csv`는 45개 행·135 run이다(대시보드에서 제외한 Solar 2개 행·4 run과 EXP-055 1개 행·3 run을 빼면 42개 행·128 run). 한국어(KO) 행은 분석하지 않아 대시보드에서 "—"로 표시한다.
- 원자료 위치: 홈 디렉터리의 `ralph-exp0NN/…`(Codex rollout, Claude Code 프로젝트 jsonl), 리포의 `experiments/*/runs`(logs 디렉터리, `sessions.tar.gz`). 사용한 파일 경로는 `usage_all_runs.csv`의 `source_path`와 같다.

## 결과 요약 (EN, 호출당 대기 run 중앙값 순)

| 행 | 하네스 | run | 호출당 대기(초) | run 범위(초) | 모델 대기 비중 | 모델 대기 1초당 output |
|---|---|---|---|---|---|---|
| DeepSeek V4.1-Flash | Claude Code 직결 | 3 | 3.6 | 3.4-4.0 | 70% | 200 |
| pi × DeepSeek V4.1-Flash | pi | 3 | 4.6 | 3.1-4.7 | 76% | 230 |
| pi × Sonnet 5.5 | pi | 3 | 4.9 | 4.5-5.5 | 58% | 151 |
| Sonnet 5.5 | Claude Code | 3 | 6.0 | 4.3-6.3 | 65% | 158 |
| Opus 5.5 | Claude Code | 3 | 6.6 | 5.9-7.2 | 67% | 113 |
| pi × gpt-6-sol | pi | 3 | 7.1 | 6.7-8.4 | 86% | 32 |
| Sonnet 5 | Claude Code | 3 | 7.2 | 5.3-7.6 | 74% | 98 |
| pi × Opus 5.5 | pi | 3 | 7.3 | 7.2-8.9 | 75% | 109 |
| gpt-6-luna | Codex | 3 | 8.3 | 5.1-8.3 | 85% | 42 |
| gpt-6-sol | Codex | 3 | 8.7 | 7.3-9.5 | 84% | 43 |
| Solar Open 2 | Claude Code 직결 | 1 | 8.7 | 8.7 | 84% | 76 |
| Opus 4.8 | Claude Code | 3 | 9.3 | 9.2-10.8 | 92% | 71 |
| gpt-5.6-sol | Codex | 3 | 9.6 | 8.9-11.9 | 88% | 45 |
| Opus 5 | Claude Code | 6 | 9.6 | 7.6-11.3 | 90% | 79 |
| kimi-k3 | Claude Code 직결 | 3 | 12.9 | 11.5-24.8 | 95% | 32 |
| Fable 5.1 | Claude Code | 3 | 13.5 | 12.1-14.8 | 89% | 88 |
| pi × kimi-k3 | pi | 3 | 14.2 | 13.5-17.7 | 93% | 34 |
| pi × gpt-6.1-sol | pi | 3 | 14.3 | 14.3-15.2 | 89% | 28 |
| DeepSeek V4-Pro | Claude Code 직결 | 3 | 15.1 | 14.2-28.4 | 94% | 83 |
| qwen3.8-max | Claude Code 직결 | 3 | 16.2 | 14.5-22.2 | 96% | 46 |
| gpt-6.1-sol | Codex | 3 | 18.0 | 16.4-23.0 | 93% | 29 |
| pi × qwen3.8-max | pi | 3 | 19.9 | 10.2-24.8 | 89% | 36 |
| gpt-6-astra | Codex | 3 | 20.4 | 18.4-20.4 | 95% | 30 |
| Solar Pro 4 | Claude Code 직결 | 3 | 34.5 | 33.3-43.4 | 97% | 11 |

(대시보드에는 실험 코드와 run별 값이 `runs.csv` 기준으로 함께 반영된다. Solar Open 2·Solar Pro 4는 프리뷰 API다.)

## 해석상 주의

- **호출당 대기는 모델 속도가 아니다.** 호출 한 번이 생성한 토큰 수(출력이 길수록 길다), 컨텍스트 크기, 하네스가 도구 호출을 묶는 방식(병렬·배치 여부로 모델 호출 수 자체가 달라진다), 제공자 엔드포인트, 측정 시간대의 서버 부하, 네트워크·대기열 시간이 모두 들어 있다. 모델 대기 1초당 output은 이 중 출력 길이 영향을 일부 덜어내지만 reasoning 토큰이 output에 포함되는지는 제공자마다 다르다.
- 구간 귀속은 기록 시각 기준 근사다. Claude Code는 한 응답의 여러 content block이 각각 다른 줄·시각에 기록되므로, 블록 사이 간격도 모델 대기에 들어간다. 병렬 도구 호출의 결과가 여러 줄로 기록되면 첫 결과까지의 구간만 도구 실행에 크게 반영된다.
- 실험은 서로 다른 날짜(2026-07-24 이후 약 10주)와 클라이언트 버전에서 수행했다(`analysis/client-versions.md`). 날짜가 다른 행 사이의 차이에는 서버 부하와 클라이언트 변경이 섞여 있다. 같은 모델의 두 하네스(Codex와 pi 등) 비교만 하네스 차이를 일부 분리해 보여 준다.
- 모델 대기 비중은 도구 실행(설치·빌드·채점 실행)과 모델 응답 시간의 상대 비율이라, 도구 시간이 긴 run은 모델이 빨라도 비중이 낮게 나온다(예: Opus 5.5 en-1은 도구 252초로 비중 49%).
- **2026-12-14 추가 (EXP-069 Codex × gpt-6.3-astra, effort low)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `gpt-6.3-astra`다(대시보드 표시는 `gpt-6.3-astra (low)`). 원자료는 리포 보관본 `experiments/069-gpt63-astra-low-codex/runs/sessions.tar.gz`를 임시 디렉터리에 풀어 `timeline.py`의 Codex 파서로 읽었다(run마다 rollout 1개, 모두 iteration 1 완주라 `select` 없이 전체를 썼다). output(5,471·5,378·5,234)이 `runs/usage.csv`와 일치하고, 세션 시간 합(175·159·160초)은 기록된 소요 시간(2.92·2.65·2.65분)과 0.1분 이내로 맞는다. `build_dashboard_data.py`로 `LAT`를 다시 만들었고 바뀐 항목은 이 행뿐이다.
- **2026-12-15 추가 (EXP-070 Codex × gpt-6.3-astra, effort medium)**: 3 run을 `runs.csv`에 덧붙였다. 행 이름은 `gpt-6.3-astra (medium)`이다. 대시보드의 `LAT`가 행 이름으로 조회되므로 EXP-069(low) 행과 이름을 구분했다(대시보드 `M` 항목도 같은 이름에 `base:"gpt-6.3-astra"`). 원자료는 로컬 하네스 `~/experiments/ralph-exp070/sessions-*`의 rollout을 `timeline.py`의 Codex 파서로 읽었다(run마다 rollout 1개, 모두 iteration 1 완주). output(7,504·7,046·7,205)이 `runs/usage.csv`와 일치하고, 세션 시간 합(228·223·235초)은 기록된 소요 시간(3.80·3.72·3.92분)과 0.1분 이내로 맞는다. `build_dashboard_data.py`로 `LAT`를 다시 만들었고 바뀐 항목은 이 행뿐이다.
