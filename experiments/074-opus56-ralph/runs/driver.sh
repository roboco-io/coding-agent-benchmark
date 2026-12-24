#!/bin/bash
# 사용: bash driver.sh <run>   (run = <조건>-<언어>-<n>, 예: sol-en-1)
# 랄프 루프 1 run: iteration마다 에이전트 1회 호출 → measure.sh 채점 → .ralph-done 게이트.
# EXP-035(agy)·EXP-029(pi)·EXP-011/021(codex)·EXP-025(claude-direct)·EXP-026(claude-native) driver의 공통형.
RUN="$1"
BASE="$(cd "$(dirname "$0")" && pwd)"
source "$BASE/bench.env"
COND="${RUN%%-*}"; REST="${RUN#*-}"; LANG_="${REST%%-*}"
MODEL=""
for c in $CONDITIONS; do [ "${c%%:*}" = "$COND" ] && MODEL="${c#*:}"; done
[ -n "$MODEL" ] || { echo "unknown condition $COND ($RUN)" >> "$BASE/driver.log"; exit 1; }
PROMPT="$BASE/PROMPT-$LANG_.md"
# pi 정본 지속 실행 지침 (2026-10-28 사용자 지시, 근거 EXP-055–057). off는 그 이전 pi 조건 재현용
PI_PERSIST_ARGS=()
[ "${PI_PERSISTENCE:-on}" != off ] && PI_PERSIST_ARGS=(--append-system-prompt "$BASE/pi-persistence.md")
[ -f "$PROMPT" ] || { echo "unknown lang $LANG_ ($RUN)" >> "$BASE/driver.log"; exit 1; }

REPO="$BASE/app-$RUN"; MET="$BASE/metrics-$RUN.csv"; LOG="$BASE/ralph-run-$RUN.log"
[ -f "$BASE/done-$RUN" ] && exit 0

# 빈 포트 선택: 3000번대 고정 포트가 외부 프로세스(VS Code Live Preview 등)와 충돌하지 않도록 (EXP-029 D-1, EXP-031)
free_port() {
  local p
  for _ in $(seq 1 50); do
    p=$(( 40000 + RANDOM % 10000 ))
    lsof -nP -iTCP:"$p" -sTCP:LISTEN >/dev/null 2>&1 || { echo "$p"; return; }
  done
}

source "$BASE/watchdog.sh"
STALL_SEC="${STALL_SEC:-300}"   # iteration 정체 한도(초). 세션·로그·앱 파일이 이 시간 동안 갱신되지 않으면 iteration 종료 (EXP-039)

# 비용 가드 (EXP-042 재발 방지, 2026-10-10): 진행 중 run과 실험 전체의 추정 비용을 30초마다 확인한다.
# 추정은 cost_guard.py — 제공자 보고 usage와 대화 기록 바이트 기반 하한 중 큰 값(보고 누락 대비).
export PRICE_IN PRICE_OUT PRICE_CACHE_READ PRICE_TIERS CONDITIONS
cost_path() {  # 진행 중 run의 세션 기록 위치
  case "$HARNESS" in
    pi) echo "$BASE/sessions-$RUN" ;;
    codex) echo "$BASE/codex-home/sessions" ;;
    claude-direct) echo "$BASE/claude-config/projects" ;;
    claude-native) echo "$HOME/.claude/projects/$(echo "$REPO" | sed 's|[/.]|-|g')" ;;
    agy) echo "$BASE/agy-home" ;;
  esac
}
budget_check() {  # 상한 초과 시 사유를 출력, 아니면 아무것도 출력하지 않음
  local cur prev p others=()
  # 추정 실패는 0으로 보지 않고 run을 멈춘다(fail-closed). EXP-045에서 예외를 0으로 삼켜 가드가 무력화됐다.
  cur=$(python3 "$BASE/cost_guard.py" "$BASE" "$HARNESS" "$RUN" "$(cost_path)" 2>>"$BASE/cost-guard.err") \
    || { echo "$(date '+%F %T'),$RUN,ERR," >> "$BASE/cost-guard.csv"; echo "비용 추정 실패(cost-guard.err 참조)"; return; }
  for p in "$BASE"/sessions-*; do [ -d "$p" ] && [ "$p" != "$BASE/sessions-$RUN" ] && others+=("$p"); done
  prev=0; [ ${#others[@]} -gt 0 ] && { prev=$(python3 "$BASE/cost_guard.py" "$BASE" "$HARNESS" ALL "${others[@]}" 2>>"$BASE/cost-guard.err") \
    || { echo "$(date '+%F %T'),$RUN,$cur,ERR" >> "$BASE/cost-guard.csv"; echo "비용 추정 실패(cost-guard.err 참조)"; return; }; }
  echo "$(date '+%F %T'),$RUN,$cur,$prev" >> "$BASE/cost-guard.csv"
  awk -v c="$cur" -v p="${prev:-0}" -v rb="$RUN_BUDGET_USD" -v eb="$EXP_BUDGET_USD" 'BEGIN{
    if (c+0 >= rb+0) printf "run 추정 $%.2f ≥ RUN_BUDGET_USD $%s", c, rb;
    else if (c+p >= eb+0) printf "실험 누적 추정 $%.2f ≥ EXP_BUDGET_USD $%s", c+p, eb }'
}

# 정체 판단에 쓰는 갱신 감시 경로: 실행 로그·앱 작업 트리·하네스별 세션 기록
watch_paths() {
  echo "$LOG"; echo "$REPO"
  case "$HARNESS" in
    pi) echo "$BASE/sessions-$RUN" ;;
    codex) echo "$BASE/codex-home/sessions" ;;
    claude-direct) echo "$BASE/claude-config/projects" ;;
    claude-native) echo "$HOME/.claude/projects/$(echo "$REPO" | sed 's|[/.]|-|g')" ;;
    agy) echo "$BASE/agy-home" ;;
  esac
}

invoke_agent() {
  case "$HARNESS" in
    codex)
      CODEX_HOME="$BASE/codex-home" codex exec --model "$MODEL" \
        ${EFFORT:+-c model_reasoning_effort="$EFFORT"} \
        --sandbox danger-full-access --skip-git-repo-check -C "$REPO" \
        "$(cat "$REPO/PROMPT.md")" ;;
    pi)
      source "$BASE/pi_env.sh"
      pi_exec "$REPO" "$BASE/sessions-$RUN" -p -nc -ns -ne -np -na --session-dir "$BASE/sessions-$RUN" \
        --model "$MODEL" ${THINKING:+--thinking "$THINKING"} \
        "${PI_PERSIST_ARGS[@]}" \
        ${PI_APPEND_SYSTEM_PROMPT:+--append-system-prompt "$PI_APPEND_SYSTEM_PROMPT"} "$(cat "$REPO/PROMPT.md")" ;;
    agy)
      source "$BASE/agy_env.sh"
      agy_run -p "$(cat "$REPO/PROMPT.md")" --model "$MODEL" ${EFFORT:+--effort "$EFFORT"} \
        --dangerously-skip-permissions --output-format json ;;
    claude-native)
      # 구독 인증 강제: 셸에 API 키·토큰이 있으면 구독 로그인보다 우선해 API 과금·5분 캐시 TTL이 된다 (EXP-037)
      env -u ANTHROPIC_API_KEY -u ANTHROPIC_AUTH_TOKEN -u ANTHROPIC_BASE_URL \
        claude -p "$(cat "$REPO/PROMPT.md")" --model "$MODEL" ${EFFORT:+--effort "$EFFORT"} ${CLAUDE_SETTINGS:+--settings "$CLAUDE_SETTINGS"} --dangerously-skip-permissions ;;
    claude-direct)
      source "$HOME/.zsh_secrets"
      env -u ANTHROPIC_API_KEY \
        CLAUDE_CONFIG_DIR="$BASE/claude-config" \
        ANTHROPIC_BASE_URL="$BASE_URL" \
        ANTHROPIC_AUTH_TOKEN="${!AUTH_ENV}" \
        ANTHROPIC_MODEL="$MODEL" ANTHROPIC_SMALL_FAST_MODEL="$MODEL" ANTHROPIC_DEFAULT_HAIKU_MODEL="$MODEL" \
        CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT=1 \
        CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1 \
        CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1 \
        API_TIMEOUT_MS=600000 \
        claude -p "$(cat "$REPO/PROMPT.md")" --dangerously-skip-permissions ;;
  esac
}

mkdir -p "$REPO"
cp "$PROMPT" "$REPO/PROMPT.md"
git -C "$REPO" rev-parse --git-dir >/dev/null 2>&1 || git -C "$REPO" init -q
cd "$REPO" || exit 1
DONE_ITER=$(grep -c '^[0-9]' "$MET" 2>/dev/null | head -1)
DONE_ITER=${DONE_ITER:-0}
START=$(date +%s)
# 에이전트 세션이 띄우는 서버도 빈 포트를 쓰도록 run 단위로 PORT 주입 (PROMPT는 불변)
export PORT="$(free_port)"
echo "=== RUN $RUN ($HARNESS $MODEL, $(basename "$PROMPT"), PORT=$PORT) start: $(date '+%F %T') ===" >> "$BASE/driver.log"
for i in $(seq $((DONE_ITER + 1)) "$MAX_ITER"); do
  if [ $(( $(date +%s) - START )) -gt "$MAX_SEC" ]; then
    echo "=== [$RUN] wall-clock cap ${MAX_SEC}s reached before iteration $i: $(date '+%F %T') ===" >> "$LOG"
    echo "timeout,$(date '+%F %T')" >> "$MET"
    break
  fi
  OVER=$(budget_check)
  if [ -n "$OVER" ]; then
    echo "=== [$RUN] 비용 상한 도달 — iteration $i 미실행: $OVER : $(date '+%F %T') ===" >> "$LOG"
    echo "budget,$(date '+%F %T')" >> "$MET"; touch "$BASE/budget-stop"
    break
  fi
  echo "=== [$RUN] iteration $i start: $(date '+%F %T') ===" >> "$LOG"
  WATCH=(); while IFS= read -r w; do WATCH+=("$w"); done < <(watch_paths)
  run_with_watchdog "$STALL_SEC" $((START + MAX_SEC)) "${WATCH[@]}" -- invoke_agent < /dev/null >> "$LOG" 2>&1
  EXIT=$?
  [ -n "$WATCHDOG_REASON" ] && echo "=== [$RUN] watchdog: iteration $i 종료 — $WATCHDOG_REASON (exit $EXIT, 124=정체·125=run 상한·126=비용 상한) ===" >> "$LOG"
  echo "=== [$RUN] iteration $i end (exit $EXIT): $(date '+%F %T') ===" >> "$LOG"
  RESULT=$(bash "$BASE/measure.sh" "$REPO")
  CLAIM=0; [ -f "$REPO/.ralph-done" ] && CLAIM=1
  GATE=na
  if [ "$CLAIM" = 1 ]; then
    if [ "${RESULT%%,*}" = "13" ]; then
      GATE=pass
    else
      GATE=rejected
      rm -f "$REPO/.ralph-done"
      echo "=== [$RUN] GATE 기각 (hurl $RESULT) iter $i ===" >> "$LOG"
    fi
  fi
  # metrics 열: iter,종료시각,exit,성공 hurl 파일 수,실행 요청 수,완료 선언,게이트
  echo "$i,$(date '+%F %T'),$EXIT,$RESULT,$CLAIM,$GATE" >> "$MET"
  [ -f "$REPO/.ralph-done" ] && break
  if [ "$EXIT" = 126 ]; then
    echo "budget,$(date '+%F %T')" >> "$MET"; touch "$BASE/budget-stop"
    break
  fi
done
touch "$BASE/done-$RUN"
echo "=== RUN $RUN finished: $(date '+%F %T') | $(tail -1 "$MET") ===" >> "$BASE/driver.log"
