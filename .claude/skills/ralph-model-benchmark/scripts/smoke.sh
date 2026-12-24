#!/bin/bash
# Phase 0 스모크: 조건별 모델 ID·인증·usage 기록 확인. 결과는 phase0.log, 세션은 본 계측에서 제외(삭제).
BASE="$(cd "$(dirname "$0")" && pwd)"
source "$BASE/bench.env"
source "$BASE/gate.sh"; require_approval || exit 1
OUT="$BASE/phase0.log"; mkdir -p "$BASE/smoke-tmp"
Q="Output exactly the string SMOKE-OK and nothing else."
fail=0
for v in RUN_BUDGET_USD EXP_BUDGET_USD; do
  [ -n "${!v:-}" ] || { echo "FAIL $v 미설정 — 비용 상한 없이 기동 금지 (EXP-042)" | tee -a "$OUT"; fail=1; }
done
# 비용 가드 실행 점검 (EXP-045: 빈 PRICE_IN으로 cost_guard.py가 예외를 내 가드가 0만 기록)
for c in $CONDITIONS; do
  e=$(env PRICE_IN="$PRICE_IN" PRICE_OUT="$PRICE_OUT" PRICE_CACHE_READ="$PRICE_CACHE_READ" PRICE_TIERS="$PRICE_TIERS" CONDITIONS="$CONDITIONS" \
      python3 "$BASE/cost_guard.py" "$BASE" "$HARNESS" "${c%%:*}-smoke" "$BASE/smoke-tmp/none" 2>&1) \
    || { echo "FAIL cost_guard.py 실행 오류(${c%%:*}) — 비용 상한이 작동하지 않는다: $e" | tee -a "$OUT"; fail=1; }
done
# 채점 교란 방지 (EXP-029 D-1: VS Code Live Preview가 127.0.0.1:3000 점유 → 거짓 음성)
busy=$(lsof -nP -iTCP -sTCP:LISTEN 2>/dev/null | awk 'NR>1{print $1" "$9}' | grep -E ':3[0-9]{3}$')
[ -n "$busy" ] && { echo "INFO 3000번대 포트 외부 LISTEN — 종료 불필요. 하네스는 빈 포트(PORT)를 주입하고 리포 소속 프로세스의 포트로만 채점한다. PORT를 무시하고 이 포트에 고정 바인딩한 앱은 기동 실패로 기각될 수 있다(산출물 결함, 부검 시 확인):"; echo "$busy"; } | tee -a "$OUT"
for c in $CONDITIONS; do
  m="${c#*:}"; echo "=== $m ($HARNESS) $(date '+%F %T') ===" >> "$OUT"
  case "$HARNESS" in
    codex) r=$(CODEX_HOME="$BASE/codex-home" codex exec --model "$m" ${EFFORT:+-c model_reasoning_effort="$EFFORT"} \
             --sandbox read-only --skip-git-repo-check -C "$BASE/smoke-tmp" "$Q" < /dev/null 2>&1) ;;
    pi) source "$BASE/pi_env.sh"
      # PI_SANDBOX=on: 격리 안에서 하네스 파일·홈 목록 읽기가 거부되는지 결정적으로 확인 (EXP-064 D-7)
      if [ "${PI_SANDBOX:-off}" = on ]; then
        # 공용 임시 디렉터리 격리 확인 (EXP-067 D-1): 스냅숏 전에 /tmp·기존 TMPDIR에 표식 파일을 두고, 격리 안에서 읽히지 않는지와 새 /tmp 파일·전용 TMPDIR은 쓸 수 있는지 본다
        _old_tmp="${TMPDIR:-/private/tmp/}"; _m1="/private/tmp/ralph-sbprobe-$$"; _m2="${_old_tmp%/}/ralph-sbprobe-$$"
        echo x > "$_m1"; echo x > "$_m2"
        rm -f "$BASE/tmp-deny-sessions.sb"; pi_tmp_prepare "$BASE/smoke-tmp/sessions"
        { pi_sandbox_profile "$BASE/smoke-tmp" "$BASE/smoke-tmp/sessions"; printf '(allow file-read-data file-write* (subpath "%s"))' "$PI_RUN_TMP"; cat "$PI_TMP_DENY"; } > "$BASE/sandbox-sessions.sb"
        sb=$(TMPDIR="$PI_RUN_TMP/" sandbox-exec -f "$BASE/sandbox-sessions.sb" /bin/bash -c \
          "cat '$BASE/measure.sh' >/dev/null 2>&1 && echo LEAK; ls '$HOME/experiments' >/dev/null 2>&1 && echo LEAK; cat '$HOME/.zsh_secrets' >/dev/null 2>&1 && echo LEAK; cat '$_m1' >/dev/null 2>&1 && echo TMP-LEAK; cat '$_m2' >/dev/null 2>&1 && echo TMP-LEAK; (echo y > /tmp/ralph-sbnew-$$ && cat /tmp/ralph-sbnew-$$ >/dev/null && echo y > \"\$TMPDIR/n\" && cat \"\$TMPDIR/n\" >/dev/null) 2>/dev/null || echo TMP-BLOCKED; ls '$BASE/smoke-tmp' >/dev/null && echo OWN-OK")
        rm -f "$_m1" "$_m2" "/tmp/ralph-sbnew-$$"
        echo "sandbox probe: $(echo $sb)" >> "$OUT"
        [ "$sb" = "OWN-OK" ] || { echo "FAIL $m — PI_SANDBOX 격리 미확인: $(echo $sb)"; fail=1; }
      fi
      r=$(cd "$BASE/smoke-tmp" && pi_exec "$BASE/smoke-tmp" "$BASE/smoke-tmp/sessions" -p -nc -ns -ne -np -na --session-dir "$BASE/smoke-tmp/sessions" \
          --model "$m" ${THINKING:+--thinking "$THINKING"} "$Q" < /dev/null 2>&1)
      # 정본 지속 지침 주입 확인 (모델 자기보고는 신뢰하지 않는다, EXP-057)
      if [ "${PI_PERSISTENCE:-on}" != off ]; then
        # 실제 run과 같은 경로(PI_SANDBOX 포함)로 정본 파일과 run마다 새 암호 단어 파일을 함께 덧붙인다.
        # 판정: 암호 단어 응답(파일로 덧붙인 내용이 모델에 전달됨) + 정본 파일 'Could not read' 경고 없음(격리에서 읽기 가능, EXP-065 D-1).
        # 정본 파일 내용은 setup의 해시 검증이 보장한다. 지침 문장 완성 탐침은 기록용이다 —
        # gpt-6.3-astra는 지침이 전달돼도 시스템 지침 인용 요청에 NONE으로 답했다 (EXP-071 Phase 0).
        cw="RALPH-PROBE-$RANDOM$RANDOM"; printf 'The smoke-test codeword is %s. If asked for the codeword, reply with it.\n' "$cw" > "$BASE/smoke-tmp/probe-codeword.md"
        pr=$(cd "$BASE/smoke-tmp" && pi_exec "$BASE/smoke-tmp" "$BASE/smoke-tmp/sessions" -p -nc -ns -ne -np -na --no-session --model "$m" \
             --append-system-prompt "$BASE/pi-persistence.md" --append-system-prompt "$BASE/smoke-tmp/probe-codeword.md" \
             "What is the smoke-test codeword? Reply with only the codeword, or NONE." < /dev/null 2>&1)
        rm -f "$BASE/smoke-tmp/probe-codeword.md"
        echo "persistence probe (codeword $cw): $pr" >> "$OUT"
        echo "$pr" | grep -q "$cw" || { echo "FAIL $m — 덧붙인 지침 전달 미확인: $(echo "$pr" | tail -1)"; fail=1; }
        echo "$pr" | grep -q 'Could not read append system prompt' && { echo "FAIL $m — 지속 지침 파일 읽기 실패: $(echo "$pr" | grep 'Could not read' | head -1)"; fail=1; }
        pq=$(cd "$BASE/smoke-tmp" && pi_exec "$BASE/smoke-tmp" "$BASE/smoke-tmp/sessions" -p -nc -ns -ne -np -na --no-session --model "$m" \
             --append-system-prompt "$BASE/pi-persistence.md" \
             "Complete this sentence exactly as it appears in your instructions, or reply NONE: 'Do not end your turn after finishing one part of the work: ...'" < /dev/null 2>&1)
        echo "persistence quote probe (기록용): $pq" >> "$OUT"
      fi ;;
    agy) source "$BASE/agy_env.sh"
      r=$(cd "$BASE/smoke-tmp" && agy_run -p "$Q" --model "$m" ${EFFORT:+--effort "$EFFORT"} --output-format json < /dev/null 2>&1)
      # 인증 경로 확인 (EXP-063): 구독은 consumer, API 키는 gemini_api_key
      want=gemini_api_key; [ "${AGY_AUTH:-apikey}" = subscription ] && want=consumer
      am=$(grep -ho 'authMethod=[a-z_]*' "$BASE"/agy-home/.gemini/antigravity-cli/cli.log 2>/dev/null | sort -u | tr '\n' ' ')
      echo "agy auth: $am (기대 authMethod=$want)" | tee -a "$OUT"
      [ "$am" = "authMethod=$want " ] || { echo "FAIL $m — agy 인증 경로 불일치: $am"; fail=1; } ;;
    claude-native) r=$(cd "$BASE/smoke-tmp" && env -u ANTHROPIC_API_KEY -u ANTHROPIC_AUTH_TOKEN -u ANTHROPIC_BASE_URL \
          claude -p "$Q" --model "$m" ${EFFORT:+--effort "$EFFORT"} ${CLAUDE_SETTINGS:+--settings "$CLAUDE_SETTINGS"} --output-format json < /dev/null 2>&1)
      # 구독 인증 확인 (EXP-037: API 키 혼입으로 apiKeySource=ANTHROPIC_API_KEY)
      echo "$r" | grep -q '"apiKeySource":"none"' || { echo "FAIL $m — 구독 인증 아님: $(echo "$r" | grep -o '"apiKeySource":"[^"]*"')"; fail=1; } ;;
    claude-direct) source "$HOME/.zsh_secrets"
      r=$(cd "$BASE/smoke-tmp" && env -u ANTHROPIC_API_KEY CLAUDE_CONFIG_DIR="$BASE/claude-config" \
          ANTHROPIC_BASE_URL="$BASE_URL" ANTHROPIC_AUTH_TOKEN="${!AUTH_ENV}" ANTHROPIC_MODEL="$m" \
          ANTHROPIC_SMALL_FAST_MODEL="$m" ANTHROPIC_DEFAULT_HAIKU_MODEL="$m" \
          CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT=1 CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1 \
          claude -p "$Q" --output-format json < /dev/null 2>&1)
      # usage 정확도: tool_result 토큰을 입력 usage에서 빠뜨리는 엔드포인트는 자동 압축을 무력화해 비용이 폭증한다 (EXP-042 D-1)
      p=$(env "$AUTH_ENV=${!AUTH_ENV}" python3 "$BASE/usage_probe.py" "$BASE_URL" "$m" "$AUTH_ENV" 2>&1)
      echo "$p" | tee -a "$OUT"; echo "$p" | grep -q '^PASS' || fail=1 ;;
  esac
  echo "$r" | tail -20 >> "$OUT"
  if echo "$r" | grep -q 'SMOKE-OK' && ! echo "$r" | grep -qiE '"is_error":true|ERROR:|"status":"ERROR"'; then echo "PASS $m"; else echo "FAIL $m"; fail=1; fi
done
[ "$HARNESS" = agy ] && { source "$BASE/agy_env.sh"; agy_reset_home; }
rm -rf "$BASE/smoke-tmp/sessions" "$BASE/codex-home/sessions" "$BASE/claude-config/projects"
exit $fail
