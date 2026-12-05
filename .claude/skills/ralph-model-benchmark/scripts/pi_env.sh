# pi 격리 환경 (driver.sh·smoke.sh가 source). 설정은 $BASE/pi-agent, 네트워크 부가 호출 차단.
# 호출 플래그 -nc -ns -ne -np -na: 상위 디렉터리 AGENTS.md/CLAUDE.md·스킬·확장·프롬프트 템플릿·프로젝트 로컬 설정 비노출.
# 비밀값: PI_KEYMAP 대상과 PI_KEEP_ENV에 적은 이름만 에이전트 환경에 남긴다 (EXP-036 D-3).
source "$BASE/key_env.sh"
source "$HOME/.zsh_secrets"
_keep="${PI_KEEP_ENV:-}"
for kv in $PI_KEYMAP; do src="${kv#*=}"; export "${kv%%=*}=${!src}"; _keep="$_keep ${kv%%=*}"; done
_saved=$(for n in $_keep; do printf '%s=%q\n' "$n" "${!n}"; done)
load_secrets $_keep
eval "$_saved"; for n in $_keep; do export "$n"; done
unset _keep _saved
export PI_CODING_AGENT_DIR="$BASE/pi-agent" PI_OFFLINE=1 PI_SKIP_VERSION_CHECK=1

# 파일 시스템 읽기 격리 (PI_SANDBOX=on, EXP-064 D-6·D-7): macOS Seatbelt(sandbox-exec)로 에이전트가 자기 리포·세션·도구 경로 밖의
# 홈 디렉터리 파일 내용을 읽거나 쓰지 못하게 한다(공용 임시 디렉터리는 아래 pi_tmp_prepare). 근거: solar-mini-4-5-preview가 상위 하네스·다른 run·다른 실험 디렉터리를 탐색해
# 채점 정본과 이전 run 코드를 복사했다. 규칙은 "뒤에 오는 같은 연산 규칙이 우선"이므로 홈 전체 거부 뒤에 허용 경로를 둔다.
# 메타데이터(stat)는 막지 않는다(경로 해석·getcwd용). 디렉터리 목록·파일 내용(file-read-data)과 쓰기를 막는다.
pi_sandbox_profile() {  # $1 리포 경로 $2 세션 디렉터리
  local h="$HOME" rw ro
  rw=("$1" "$2" "$BASE/pi-agent" "$h/.npm" "$h/.cache" "$h/.config/prisma" "$h/.node-gyp" "$h/Library/Caches")
  ro=("$h/.asdf" "$h/.config/git")
  printf '(version 1)(allow default)'
  printf '(deny file-read-data file-write* (subpath "%s"))' "$h"
  for p in "${rw[@]}"; do printf '(allow file-read-data file-write* (subpath "%s"))' "$p"; done
  for p in "${ro[@]}"; do printf '(allow file-read-data (subpath "%s"))' "$p"; done
  printf '(allow file-read-data (literal "%s/.gitconfig") (literal "%s/.tool-versions"))' "$h" "$h"
  # --append-system-prompt 지침 파일은 하네스 디렉터리에 있으므로 그 파일만 읽기 허용 (EXP-065 D-1: 미허용 시 EPERM 경고만 내고 지침 없이 실행 — EXP-064 sb run 전부 해당)
  printf '(allow file-read-data (literal "%s/pi-persistence.md"))' "$BASE"
  [ -n "${PI_APPEND_SYSTEM_PROMPT:-}" ] && [ -f "$PI_APPEND_SYSTEM_PROMPT" ] && printf '(allow file-read-data (literal "%s"))' "$PI_APPEND_SYSTEM_PROMPT"
  return 0
}
# 공용 임시 디렉터리 격리 (EXP-067 D-1): 홈 밖의 /tmp·/var/tmp·사용자 TMPDIR은 run·실험 사이에 공유된다. solar-mini-4-5가 이전 실험
# 에이전트가 /tmp에 남긴 스펙 사본과 직전 run의 서버 로그를 읽었다. run 시작 시점에 이미 있던 /tmp·/var/tmp 항목은 읽기·쓰기를 거부하고
# (run 중 새로 만든 파일은 허용 — 에이전트가 /tmp에 로그를 쓰는 흔한 동작은 유지), 기존 사용자 TMPDIR은 통째로 거부한 뒤 run 전용 TMPDIR을 준다.
# 스냅숏은 run당 1회(세션 디렉터리 이름 기준)만 만들어, 같은 run의 뒤 iteration이 앞 iteration에서 만든 자기 파일을 계속 쓸 수 있게 한다.
pi_tmp_prepare() {  # $1 세션 디렉터리 → PI_TMP_DENY(거부 규칙 파일)·PI_RUN_TMP(run 전용 TMPDIR) 설정
  local tag; tag=$(basename "$1")
  [ -n "${BASE:-}" ] && [ -d "$BASE" ] && [ -n "$tag" ] || return 1
  PI_TMP_DENY="$BASE/tmp-deny-$tag.sb"; PI_RUN_TMP="$BASE/tmp-$tag"
  [ -f "$PI_TMP_DENY" ] && [ -d "$PI_RUN_TMP" ] && return 0
  rm -rf "$PI_RUN_TMP"; mkdir -p "$PI_RUN_TMP"
  /usr/bin/python3 - "${TMPDIR:-}" > "$PI_TMP_DENY.new" <<'PY' || return 1
import os, sys
q = lambda s: s.replace("\\", "\\\\").replace('"', '\\"')
out = []
for d in ("/private/tmp", "/private/var/tmp"):
    for n in sorted(os.listdir(d)):
        try: n.encode("utf-8")
        except UnicodeEncodeError: continue
        if "\n" in n: continue
        out.append('(deny file-read-data file-write* (subpath "%s/%s"))' % (d, q(n)))
t = os.path.realpath(sys.argv[1]) if sys.argv[1] else ""
if t and t not in ("/", "/private/tmp", "/private/var/tmp"):
    out.append('(deny file-read-data file-write* (subpath "%s"))' % q(t))
sys.stdout.write("".join(out))
PY
  mv "$PI_TMP_DENY.new" "$PI_TMP_DENY"
}
# 사용: pi_exec <리포> <세션 디렉터리> pi 인자... (PI_SANDBOX=on이면 sandbox-exec로 감싼다)
pi_exec() {
  local repo="$1" sess="$2"; shift 2
  if [ "${PI_SANDBOX:-off}" = on ]; then
    pi_tmp_prepare "$sess" || { echo "pi_exec: 임시 디렉터리 격리 준비 실패" >&2; return 97; }
    local prof="$BASE/sandbox-$(basename "$sess").sb"
    { pi_sandbox_profile "$repo" "$sess"; printf '(allow file-read-data file-write* (subpath "%s"))' "$PI_RUN_TMP"; cat "$PI_TMP_DENY"; } > "$prof"
    TMPDIR="$PI_RUN_TMP/" sandbox-exec -f "$prof" "$PI_BIN" "$@"
  else
    "$PI_BIN" "$@"
  fi
}
