#!/usr/bin/env python3
"""Check relative Markdown links and #anchors (GitHub heading slugs). Standard library only.

    python3 check_links.py <root> [--exclude PREFIX ...]

Links inside fenced code blocks and external URLs are ignored. Exit 1 on any broken link.
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path
from urllib.parse import unquote

LINK_RE = re.compile(r"\]\(([^)\s]+)\)")
HEADING_RE = re.compile(r"^(#{1,6})\s+(.*?)\s*#*\s*$")
SKIP_DIRS = {".git", "node_modules"}


def slugify(heading: str) -> str:
    h = re.sub(r"<[^>]+>", "", heading)              # inline HTML
    h = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", h)   # links -> text
    h = h.strip().lower().replace("`", "").replace("*", "").replace("~", "")
    h = re.sub(r"[^\w\s-]", "", h, flags=re.UNICODE)
    return re.sub(r"\s", "-", h)


def anchors(path: Path, cache: dict) -> set[str]:
    if path not in cache:
        seen: dict[str, int] = {}
        result = set()
        in_fence = False
        for line in path.read_text(encoding="utf-8").splitlines():
            if line.lstrip().startswith("```"):
                in_fence = not in_fence
                continue
            m = None if in_fence else HEADING_RE.match(line)
            if m:
                s = slugify(m.group(2))
                n = seen.get(s, 0)
                result.add(s if n == 0 else f"{s}-{n}")
                seen[s] = n + 1
        cache[path] = result
    return cache[path]


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("root", type=Path)
    ap.add_argument("--exclude", action="append", default=[], help="path prefix (relative to root) to skip")
    args = ap.parse_args()
    root = args.root.resolve()
    cache: dict = {}
    errors, checked = [], 0
    for md in sorted(root.rglob("*.md")):
        rel = md.relative_to(root).as_posix()
        if any(part in SKIP_DIRS for part in md.relative_to(root).parts):
            continue
        if any(rel.startswith(p) for p in args.exclude):
            continue
        in_fence = False
        for lineno, line in enumerate(md.read_text(encoding="utf-8").splitlines(), 1):
            if line.lstrip().startswith("```"):
                in_fence = not in_fence
                continue
            if in_fence:
                continue
            for target in LINK_RE.findall(line):
                if re.match(r"^[a-z][a-z0-9+.-]*:", target):
                    continue
                checked += 1
                path_part, _, anchor = target.partition("#")
                dest = md if not path_part else (md.parent / unquote(path_part)).resolve()
                if not dest.exists():
                    errors.append(f"{rel}:{lineno}: missing file: {target}")
                    continue
                if anchor and dest.suffix == ".md" and anchor not in anchors(dest, cache):
                    errors.append(f"{rel}:{lineno}: missing anchor: {target}")
    for e in errors:
        print(e)
    print(f"{checked} relative links checked, {len(errors)} broken")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
