#!/usr/bin/env bash
# Create or update the standard labels (templates/github/labels.yml) in a GitHub repository.
# Idempotent (gh label create --force updates existing labels; other labels are left alone).
#   scripts/create-labels.sh [owner/repo]      # default: the repository of the current directory
#   DRY_RUN=1 scripts/create-labels.sh owner/repo
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
labels="$here/templates/github/labels.yml"
repo="${1:-$(gh repo view --json nameWithOwner --jq .nameWithOwner)}"

python3 - "$labels" <<'PY' |
import re, sys
pat = re.compile(r'name:\s*"([^"]+)",\s*color:\s*"([0-9a-fA-F]{6})",\s*description:\s*"([^"]*)"')
for line in open(sys.argv[1], encoding="utf-8"):
    m = pat.search(line)
    if m:
        print("\t".join(m.groups()))
PY
while IFS=$'\t' read -r name color description; do
  if [[ "${DRY_RUN:-}" == "1" ]]; then
    printf 'DRY_RUN: gh label create %q --color %s --description %q --force -R %s\n' "$name" "$color" "$description" "$repo"
  else
    gh label create "$name" --color "$color" --description "$description" --force -R "$repo" >/dev/null
    echo "  ✔ $name"
  fi
done
