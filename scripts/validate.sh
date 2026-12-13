#!/usr/bin/env bash
# Validate the standard: links and anchors, YAML/JSON syntax, agent/command/skill frontmatter,
# rule index, shell scripts, workflows (actionlint), smoke test and failure reporter behaviour,
# a secret scan, and a full adoption into scratch projects (every --ci variant) re-checked there.
#
#   scripts/validate.sh            # tools that are missing are reported as SKIPPED, not passed
#   STRICT=1 scripts/validate.sh   # missing tools fail (used in CI)
set -uo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root" || exit 1
failures=0 skipped=0
work="$(mktemp -d)"
trap 'rm -rf "$work"; [[ -n "${server_pid:-}" ]] && kill "$server_pid" 2>/dev/null' EXIT

step() { printf '\n== %s\n' "$*"; }
pass() { printf '   PASS %s\n' "$*"; }
fail() { printf '   FAIL %s\n' "$*"; failures=$((failures + 1)); }
skip() {
  if [[ "${STRICT:-}" == "1" ]]; then fail "$* (tool missing, STRICT=1)"; else printf '   SKIPPED %s\n' "$*"; skipped=$((skipped + 1)); fi
}
have() { command -v "$1" >/dev/null 2>&1; }
actionlint_bin() { if have actionlint; then echo actionlint; elif [[ -x "$HOME/go/bin/actionlint" ]]; then echo "$HOME/go/bin/actionlint"; fi; }

step "Markdown links and anchors (templates are checked at their destination, below)"
if python3 scripts/check_links.py . --exclude templates/adr/ --exclude templates/project/ \
     --exclude templates/security/ --exclude templates/testing/ --exclude templates/github/; then pass "links"; else fail "links"; fi

step "YAML and JSON syntax"
if python3 -c "import yaml" 2>/dev/null; then
  if python3 - <<'PY'
import glob, json, sys, yaml
bad = 0
for f in sorted(set(glob.glob("**/*.yml", recursive=True) + glob.glob(".github/**/*.yml", recursive=True))):
    try:
        yaml.safe_load(open(f, encoding="utf-8"))
    except Exception as e:
        print(f"   {f}: {e}"); bad += 1
for eco in ["npm", "pip", "docker", "gomod", "terraform"]:
    text = open("automation/dependabot/dependabot.yml").read().replace(f"#{eco}#", "")
    try:
        d = yaml.safe_load(text); assert any(u["package-ecosystem"] == ("npm" if eco == "npm" else eco) for u in d["updates"])
    except Exception as e:
        print(f"   dependabot variant {eco}: {e}"); bad += 1
# A piped run step (e.g. "| tee") hides failures unless the step uses shell: bash (-eo pipefail).
for f in sorted(glob.glob("automation/github-actions/*.yml") + glob.glob(".github/workflows/*.yml")):
    wf = yaml.safe_load(open(f, encoding="utf-8")) or {}
    for jname, job in (wf.get("jobs") or {}).items():
        for st in job.get("steps") or []:
            if "| tee" in str(st.get("run", "")) and st.get("shell") != "bash":
                print(f"   {f}: job {jname} step '{st.get('name')}' pipes into tee without shell: bash"); bad += 1
for f in sorted(glob.glob("**/*.json", recursive=True)):
    try:
        json.load(open(f, encoding="utf-8"))
    except Exception as e:
        print(f"   {f}: {e}"); bad += 1
sys.exit(1 if bad else 0)
PY
  then pass "YAML/JSON (incl. every Dependabot ecosystem variant; piped steps use pipefail)"; else fail "YAML/JSON"; fi
else
  skip "YAML (PyYAML not installed: pip install pyyaml)"
fi

step "Agent, command and skill frontmatter; rule index"
if python3 - <<'PY'
import glob, os, re, sys
bad = 0
def fm(path):
    text = open(path, encoding="utf-8").read()
    m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    if not m:
        return None
    return dict(re.findall(r"^([A-Za-z_-]+):\s*(.*)$", m.group(1), re.M))
agents = sorted(glob.glob(".claude/agents/*.md"))
if len(agents) != 10:
    print(f"   expected 10 agents, found {len(agents)}"); bad += 1
for a in agents:
    d = fm(a) or {}
    name = os.path.basename(a)[:-3]
    for k in ("name", "description", "tools"):
        if not d.get(k):
            print(f"   {a}: missing {k}"); bad += 1
    if d.get("name") != name:
        print(f"   {a}: name '{d.get('name')}' != file name"); bad += 1
    if re.search(r"\b(Write|Edit|NotebookEdit)\b", d.get("tools", "")):
        print(f"   {a}: specialist agents must be read-only"); bad += 1
    body = open(a, encoding="utf-8").read()
    for section in ("## Boundaries", "## Output"):
        if section not in body:
            print(f"   {a}: missing section {section}"); bad += 1
cmds = sorted(glob.glob(".claude/commands/*.md"))
if len(cmds) != 13:
    print(f"   expected 13 commands, found {len(cmds)}"); bad += 1
for c in cmds:
    d = fm(c) or {}
    if not d.get("description"):
        print(f"   {c}: missing description"); bad += 1
    if "$ARGUMENTS" not in open(c, encoding="utf-8").read():
        print(f"   {c}: does not use $ARGUMENTS"); bad += 1
    if "${ARGUMENTS" in open(c, encoding="utf-8").read():
        print(f"   {c}: uses unsupported ${{ARGUMENTS...}} syntax"); bad += 1
for s in glob.glob(".claude/skills/*/SKILL.md"):
    d = fm(s) or {}
    if not d.get("name") or not d.get("description"):
        print(f"   {s}: missing name/description"); bad += 1
index = open(".claude/rules/standard/README.md", encoding="utf-8").read()
for r in sorted(glob.glob(".claude/rules/standard/*.md")):
    b = os.path.basename(r)
    if b != "README.md" and f"]({b})" not in index:
        print(f"   rule {b} is not listed in the rules README"); bad += 1
prompts = open("prompts/README.md", encoding="utf-8").read()
for c in cmds:
    if os.path.basename(c) not in prompts:
        print(f"   command {c} is not listed in prompts/README.md"); bad += 1
sys.exit(1 if bad else 0)
PY
then pass "10 read-only agents, 13 commands, skill, rule index, prompt index"; else fail "frontmatter/index"; fi

step "No project-specific leftovers outside the provenance and validation docs"
if grep -rniE "dropi|neon\.tech|firebaseapp|web\.app|europe-west1" --include='*' -l . \
     | grep -vE '^\./(docs/provenance\.md|docs/validation-report\.md|\.git/|scripts/validate\.sh)' ; then
  fail "project-specific strings found in the files above"
else
  pass "no reference-project strings in distributed files"
fi

step "Shell scripts (shellcheck)"
mapfile -t shells < <(git ls-files '*.sh' 2>/dev/null; find automation scripts -name '*.sh' 2>/dev/null)
mapfile -t shells < <(printf '%s\n' "${shells[@]}" | sort -u)
if have shellcheck; then
  if shellcheck --severity=warning "${shells[@]}"; then pass "${#shells[@]} scripts"; else fail "shellcheck"; fi
else
  skip "shellcheck"
fi
for s in "${shells[@]}"; do bash -n "$s" || fail "bash -n $s"; done

step "Smoke test and failure reporter behaviour"
mkdir -p "$work/site/api"
printf '{"status":"ok"}' > "$work/site/healthz"
printf '<html><title>Example</title></html>' > "$work/site/index.html"
port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1]); s.close()')
python3 -m http.server "$port" --bind 127.0.0.1 --directory "$work/site" >/dev/null 2>&1 &
server_pid=$!
cat > "$work/ok.txt" <<'EOF'
Health body | GET | /healthz | 200 | "status":"ok"
Home page   | GET | /        | 200 | <title>
Unknown     | GET | /nope    | 404
EOF
printf 'Bad status | GET | /nope | 200\nMissing header | GET | / | 200 | | ^strict-transport-security:\n' > "$work/bad.txt"
if SMOKE_CHECKS="$work/ok.txt" bash automation/smoke-tests/smoke-test.sh "http://127.0.0.1:$port" 10 >/dev/null; then
  pass "smoke test passes on a healthy target"
else
  fail "smoke test should pass on a healthy target"
fi
if SMOKE_CHECKS="$work/bad.txt" SMOKE_FAILURES_FILE="$work/fail.txt" bash automation/smoke-tests/smoke-test.sh "http://127.0.0.1:$port" 10 >/dev/null; then
  fail "smoke test should fail on bad checks"
elif [[ $(wc -l < "$work/fail.txt") -eq 2 ]]; then
  pass "smoke test fails and records 2 failing checks"
else
  fail "smoke test did not record the failing checks"
fi
if have jq; then
  out=$(DRY_RUN=1 GH_TOKEN=invalid REPO=example/repo KIND=smoke ENVIRONMENT=production SHA=0123456789abcdef \
        URL=https://example.com RUN_URL=https://example.com/run DETAILS_FILE="$work/fail.txt" \
        bash automation/failure-reporting/report-failure.sh 2>&1)
  if grep -q 'DRY_RUN: gh issue create -R example/repo --title Smoke\\ test\\ failed\\ after\\ deploying\\ production\\ 0123456' <<<"$out"; then
    pass "failure reporter would open one issue with the expected title"
  else
    fail "failure reporter output unexpected:"; echo "$out" | sed 's/^/     /'
  fi
  out=$(DRY_RUN=1 GH_TOKEN=invalid REPO=example/repo KIND=scheduled JOB_NAME="Nightly backup" RUN_URL=https://example.com/run \
        bash automation/failure-reporting/report-failure.sh 2>&1)
  if grep -q 'Scheduled\\ job\\ failed:\\ Nightly\\ backup' <<<"$out"; then pass "failure reporter scheduled mode"; else fail "failure reporter scheduled mode"; fi
else
  skip "failure reporter (jq missing)"
fi
kill "$server_pid" 2>/dev/null; server_pid=""

step "Adopt into scratch projects and re-validate there"
al="$(actionlint_bin)"
for ci in none node python; do
  p="$work/project-$ci"
  mkdir -p "$p" && git -C "$p" init -q -b main
  if ! python3 scripts/adopt.py "$p" --owner @example --ci "$ci" >"$work/adopt-$ci.log" 2>&1; then
    fail "adopt --ci $ci"; sed 's/^/     /' "$work/adopt-$ci.log"; continue
  fi
  if python3 scripts/check_links.py "$p" --exclude .claude/standard/templates/ >"$work/links-$ci.log"; then
    pass "adopt --ci $ci: $(tail -n1 "$work/links-$ci.log")"
  else
    fail "adopt --ci $ci: broken links"; sed 's/^/     /' "$work/links-$ci.log"
  fi
  grep -q '@OWNER' "$p/.github/CODEOWNERS" && fail "CODEOWNERS owner not filled ($ci)"
  [[ "$(cat "$p/.claude/standard/VERSION")" == "$(cat VERSION)" ]] || fail "vendored VERSION ($ci)"
  # Idempotency: --update after a commit changes nothing.
  git -C "$p" add -A && git -C "$p" -c user.email=v@example.com -c user.name=validate commit -qm adopt
  python3 scripts/adopt.py "$p" --update >/dev/null 2>&1 || fail "adopt --update ($ci)"
  if [[ -z "$(git -C "$p" status --porcelain)" ]]; then pass "adopt --update is idempotent ($ci)"; else fail "adopt --update changed files ($ci)"; git -C "$p" status --short | sed 's/^/     /'; fi
  if [[ "$ci" != "none" ]]; then
    cp automation/github-actions/deploy-reusable.yml "$p/.github/workflows/_deploy.yml"
    cp automation/github-actions/deploy-production.yml automation/github-actions/post-deploy-smoke.yml "$p/.github/workflows/"
    if [[ -n "$al" ]]; then
      if (cd "$p" && "$al" -shellcheck "$(command -v shellcheck || true)" ); then pass "actionlint on all workflows in the $ci project"; else fail "actionlint ($ci)"; fi
    else
      skip "actionlint"
    fi
  fi
done
if [[ -n "$al" ]]; then
  if "$al" .github/workflows/*.yml; then pass "actionlint on this repository's workflows"; else fail "actionlint (repository)"; fi
fi

step "Secret scan (gitleaks)"
gl="$(command -v gitleaks || true)"
if [[ -n "$gl" ]]; then
  if git rev-parse --git-dir >/dev/null 2>&1 && git rev-parse HEAD >/dev/null 2>&1; then
    if "$gl" git --redact --no-banner --exit-code 1 . >/dev/null 2>&1 && "$gl" dir --redact --no-banner --exit-code 1 . >/dev/null 2>&1; then pass "no secrets in history or working tree"; else fail "gitleaks found something: run 'gitleaks git -v .'"; fi
  elif "$gl" dir --redact --no-banner --exit-code 1 . >/dev/null 2>&1; then pass "no secrets in the working tree"; else fail "gitleaks"; fi
else
  skip "gitleaks"
fi

printf '\n%s: %d failure(s), %d skipped\n' "$([[ $failures -eq 0 ]] && echo OK || echo FAILED)" "$failures" "$skipped"
exit $(( failures > 0 ))
