#!/usr/bin/env bash
# Read-only post-deploy smoke test, driven by a checks file. Safe against production when the
# checks only read, or send deliberately invalid writes that the API rejects before storing anything.
#
#   scripts/ci/smoke-test.sh BASE_URL [max_wait_seconds]
#
# Environment:
#   SMOKE_CHECKS        checks file (default: smoke-checks.txt next to this script)
#   HEALTH_PATH         polled until it answers 200 before the checks run (default: /healthz)
#   SMOKE_FAILURES_FILE if set, the names of failing checks are written there (one per line)
#
# Checks file: one check per line, fields separated by " | ", blank lines and # comments ignored:
#   name | METHOD | /path | expected_status | body_regex (optional) | header_regex (optional) | json_body (optional)
# body_regex and header_regex are extended regexes (grep -E); header_regex is matched
# case-insensitively against the raw response headers. Fields cannot contain "|" (use two checks
# instead of an alternation).
set -uo pipefail

BASE_URL="${1:?usage: smoke-test.sh BASE_URL [max_wait_seconds]}"
BASE_URL="${BASE_URL%/}"
MAX_WAIT="${2:-180}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CHECKS="${SMOKE_CHECKS:-$here/smoke-checks.txt}"
HEALTH_PATH="${HEALTH_PATH:-/healthz}"
FAILURES_FILE="${SMOKE_FAILURES_FILE:-}"
[[ -r "$CHECKS" ]] || { echo "::error::checks file not found: $CHECKS"; exit 2; }
[[ -n "$FAILURES_FILE" ]] && : > "$FAILURES_FILE"

# A fresh deploy can take a while to propagate and warm up: poll the health endpoint first.
echo "Waiting up to ${MAX_WAIT}s for ${BASE_URL}${HEALTH_PATH} ..."
deadline=$((SECONDS + MAX_WAIT))
until [[ "$(curl -sS --max-time 10 -o /dev/null -w '%{http_code}' "${BASE_URL}${HEALTH_PATH}" 2>/dev/null)" == "200" ]]; do
  if (( SECONDS >= deadline )); then
    echo "::error::${BASE_URL}${HEALTH_PATH} did not return 200 within ${MAX_WAIT}s"
    [[ -n "$FAILURES_FILE" ]] && echo "health: ${HEALTH_PATH} not 200 within ${MAX_WAIT}s" >> "$FAILURES_FILE"
    exit 1
  fi
  sleep 5
done

trim() { local s="$1"; s="${s#"${s%%[![:space:]]*}"}"; printf '%s' "${s%"${s##*[![:space:]]}"}"; }

failures=0 total=0
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
while IFS= read -r line || [[ -n "$line" ]]; do
  [[ -z "$(trim "$line")" || "$(trim "$line")" == \#* ]] && continue
  IFS='|' read -r name method path status body_re header_re json <<<"$line"
  name=$(trim "$name"); method=$(trim "${method:-GET}"); path=$(trim "$path"); status=$(trim "$status")
  body_re=$(trim "${body_re:-}"); header_re=$(trim "${header_re:-}"); json=$(trim "${json:-}")
  total=$((total + 1))
  args=(-sS --max-time 20 -X "$method" -D "$tmp/h" -o "$tmp/b" -w '%{http_code}')
  [[ -n "$json" ]] && args+=(-H 'Content-Type: application/json' --data "$json")
  got=$(curl "${args[@]}" "${BASE_URL}${path}" 2>/dev/null || true)
  [[ -n "$got" ]] || got="000"
  problem=""
  [[ "$got" == "$status" ]] || problem="status $got, expected $status"
  if [[ -z "$problem" && -n "$body_re" ]] && ! grep -qE -- "$body_re" "$tmp/b"; then problem="body does not match /$body_re/"; fi
  if [[ -z "$problem" && -n "$header_re" ]] && ! tr -d '\r' < "$tmp/h" | grep -qiE -- "$header_re"; then problem="headers do not match /$header_re/"; fi
  if [[ -z "$problem" ]]; then
    echo "  ✔ $name"
  else
    echo "::error::smoke check failed: $name ($method $path: $problem)"
    [[ -n "$FAILURES_FILE" ]] && echo "$name: $method $path: $problem" >> "$FAILURES_FILE"
    failures=$((failures + 1))
  fi
done < "$CHECKS"

if (( failures > 0 )); then
  echo "::error::${failures} of ${total} smoke check(s) failed against ${BASE_URL}"
  exit 1
fi
echo "All ${total} smoke checks passed against ${BASE_URL}"
