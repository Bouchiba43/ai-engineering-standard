#!/usr/bin/env bash
# Open (or update) a GitHub issue when an automated check fails: a post-deploy smoke test
# (KIND=smoke) or a scheduled job such as a backup, restore check or scan (KIND=scheduled).
#
# Duplicates are prevented: one open issue per environment and commit (smoke) or per job
# (scheduled). A rerun adds a comment to the open issue instead of opening a second one.
# Never rolls anything back: a person decides (see the deployment standard).
#
# Needs: gh, jq, GH_TOKEN with issues:write. Inputs (environment variables):
#   REPO          owner/name                                  (required)
#   RUN_URL       URL of the workflow run                     (required)
#   KIND          smoke | scheduled                           (default: smoke)
#   ENVIRONMENT   environment deployed (smoke)                (required for smoke)
#   SHA           full commit SHA (smoke)                     (required for smoke)
#   URL           URL that was tested (smoke)                 (optional)
#   JOB_NAME      name of the scheduled job (scheduled)       (required for scheduled)
#   DETAILS_FILE  file with failing checks, one per line      (optional)
#   FAILED_CHECKS same, as a string (used if DETAILS_FILE is absent)
#   LOG_FILE      log whose last lines are attached           (optional; must not contain secrets)
#   LOG_LINES     number of log lines to attach               (default: 40)
#   ROLLBACK_HINT command to roll back, shown in the issue    (optional)
#   DRY_RUN=1     print the gh commands instead of running them
set -euo pipefail

: "${REPO:?}" "${RUN_URL:?}"
KIND="${KIND:-smoke}"
LOG_LINES="${LOG_LINES:-40}"

case "$KIND" in
  smoke)
    : "${ENVIRONMENT:?ENVIRONMENT is required for KIND=smoke}" "${SHA:?SHA is required for KIND=smoke}"
    title="Smoke test failed after deploying ${ENVIRONMENT} ${SHA:0:7}"
    label="smoke-test-failure"
    ;;
  scheduled)
    : "${JOB_NAME:?JOB_NAME is required for KIND=scheduled}"
    title="Scheduled job failed: ${JOB_NAME}"
    label="scheduled-job-failure"
    ;;
  *) echo "KIND must be smoke or scheduled" >&2; exit 2 ;;
esac

run() {
  if [[ "${DRY_RUN:-}" == "1" ]]; then printf 'DRY_RUN:'; printf ' %q' "$@"; printf '\n'; else "$@"; fi
}

checks=""
if [[ -n "${DETAILS_FILE:-}" && -s "${DETAILS_FILE}" ]]; then checks=$(head -n 30 "$DETAILS_FILE"); fi
[[ -n "$checks" ]] || checks=${FAILED_CHECKS:-}
[[ -n "$checks" ]] || checks="(no individual check reported: see the run log)"

body_file=$(mktemp)
trap 'rm -f "$body_file"' EXIT
{
  if [[ "$KIND" == "smoke" ]]; then
    echo "The post-deploy smoke test failed. **The release is live**; nothing was rolled back automatically."
    echo
    echo "| | |"
    echo "|---|---|"
    echo "| Environment | \`${ENVIRONMENT}\` |"
    echo "| Commit | \`${SHA}\` |"
    [[ -n "${URL:-}" ]] && echo "| URL | ${URL} |"
    echo "| Run | ${RUN_URL} |"
    echo "| Detected (UTC) | $(date -u +%Y-%m-%dT%H:%M:%SZ) |"
  else
    echo "The scheduled job **${JOB_NAME}** failed."
    echo
    echo "| | |"
    echo "|---|---|"
    echo "| Run | ${RUN_URL} |"
    echo "| Detected (UTC) | $(date -u +%Y-%m-%dT%H:%M:%SZ) |"
  fi
  echo
  echo "**Failing checks**"
  echo '```'
  printf '%s\n' "$checks"
  echo '```'
  if [[ -n "${LOG_FILE:-}" && -s "${LOG_FILE}" ]]; then
    echo
    echo "<details><summary>Last ${LOG_LINES} log lines</summary>"
    echo
    echo '```'
    tail -n "$LOG_LINES" "$LOG_FILE" | sed -e 's/\x1b\[[0-9;]*m//g'
    echo '```'
    echo "</details>"
  fi
  echo
  echo "**What to do**"
  if [[ "$KIND" == "smoke" ]]; then
    echo "1. Open the run log and check the live site."
    echo "2. If users are affected, roll back by redeploying the last good commit${ROLLBACK_HINT:+: \`${ROLLBACK_HINT}\`}."
    echo "   Migrations are expand-only, so the previous code works with the new schema. Data written and messages sent do not roll back."
    echo "3. Close this issue with a note on the cause and the fix or rollback."
  else
    echo "1. Open the run log; rerun the job once if the cause is transient, and say so here."
    echo "2. Otherwise fix the cause through a normal PR and link it here."
    echo "3. Close this issue when the next scheduled run is green."
  fi
  echo
  echo "_Opened automatically by the failure reporter._"
} > "$body_file"

# Make sure the label exists (creating it needs issues:write; ignore if it already exists).
run gh label create "$label" -R "$REPO" --color d93f0b \
  --description "Opened automatically by a failed automated check" >/dev/null 2>&1 || true

# Exact title match among open issues. 'gh issue list' rather than search: search is eventually consistent.
if ! open_issues=$(gh issue list -R "$REPO" --state open --limit 200 --json number,title); then
  if [[ "${DRY_RUN:-}" == "1" ]]; then open_issues='[]'; echo "DRY_RUN: could not list issues; assuming none open"; else exit 1; fi
fi
existing=$(jq -r --arg t "$title" '[.[] | select(.title == $t)][0].number // empty' <<<"$open_issues")

if [[ -n "$existing" ]]; then
  echo "Issue #${existing} is already open for this failure: adding a comment."
  run gh issue comment "$existing" -R "$REPO" --body-file "$body_file"
else
  echo "Opening an issue: ${title}"
  run gh issue create -R "$REPO" --title "$title" --label "$label" --body-file "$body_file"
fi
