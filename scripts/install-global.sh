#!/usr/bin/env bash
# Install the standard's global instructions as the user-level CLAUDE.md (once per machine,
# and again after updating the standard). Backs up an existing, different file.
#   scripts/install-global.sh [--dry-run]
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
src="$here/.claude/CLAUDE.md"
config_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
dest="$config_dir/CLAUDE.md"

if [[ "${1:-}" == "--dry-run" ]]; then
  echo "Would install $src -> $dest"
  exit 0
fi
mkdir -p "$config_dir"
if [[ -f "$dest" ]]; then
  if cmp -s "$src" "$dest"; then
    echo "Already up to date: $dest"
    exit 0
  fi
  backup="$dest.bak.$(date +%Y%m%d%H%M%S)"
  cp "$dest" "$backup"
  echo "Backed up the existing file to $backup (merge any personal instructions back by hand)"
fi
cp "$src" "$dest"
echo "Installed $dest (standard v$(cat "$here/VERSION"))"
