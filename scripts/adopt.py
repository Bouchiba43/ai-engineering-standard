#!/usr/bin/env python3
"""Install or update the AI-Assisted Engineering Standard in a project.

    python3 adopt.py <project> [--owner @login] [--ci none|node|python] [--update] [--dry-run]

First run (adoption):
  * vendors a pinned copy of the standard into <project>/.claude/standard/ (links rewritten);
  * installs managed files: .claude/rules/standard/, the agents, commands and skills;
  * copies templates to their destinations ONLY when the destination does not exist;
  * with --ci node|python: CI, security workflows and scripts/ci/ smoke + failure-report scripts.
--update refreshes only the managed parts (vendored copy, rules, agents, commands, skills).
Project-owned files are never overwritten. Standard library only (Python >= 3.9).
"""
from __future__ import annotations

import argparse
import datetime as _dt
import os
import posixpath
import re
import shutil
import sys
from pathlib import Path

STD = Path(__file__).resolve().parent.parent
VERSION = (STD / "VERSION").read_text().strip()
REPO_URL = os.environ.get("AES_REPO_URL", "https://github.com/Bouchiba43/ai-engineering-standard")
VENDOR_DIR = ".claude/standard"
MANIFEST = f"{VENDOR_DIR}/MANIFEST"

# Top-level entries of the standard that are NOT vendored into projects.
NOT_VENDORED = {".claude", ".git", ".github", "scripts", "CLAUDE.md", "CONTRIBUTING.md", "LICENSE", ".gitignore", ".gitleaksignore"}
# Files under these prefixes are installed at the same path in the project (managed).
MANAGED_PREFIXES = (".claude/rules/standard/", ".claude/agents/", ".claude/commands/", ".claude/skills/")

# Templates whose links are relative to their destination: copied verbatim, never rewritten.
def is_destination_relative(rel: str) -> bool:
    return rel.startswith("templates/") and rel != "templates/README.md"

# template (standard path) -> destination (project path); copied only if the destination is absent.
TEMPLATES = {
    "templates/project/CLAUDE.md": "CLAUDE.md",
    "templates/project/AGENTS.md": "AGENTS.md",
    "templates/project/claude-settings.json": ".claude/settings.json",
    "templates/project/architecture-README.md": "docs/architecture/README.md",
    "templates/project/roadmap.md": "docs/roadmap.md",
    "templates/adr/template.md": "docs/adr/template.md",
    "templates/adr/README.md": "docs/adr/README.md",
    "examples/adr-examples/0001-record-architecture-decisions.md": "docs/adr/0001-record-architecture-decisions.md",
    "templates/github/issues/config.yml": ".github/ISSUE_TEMPLATE/config.yml",
    "templates/github/issues/implementation-task.yml": ".github/ISSUE_TEMPLATE/implementation-task.yml",
    "templates/github/issues/feature.yml": ".github/ISSUE_TEMPLATE/feature.yml",
    "templates/github/issues/bug.yml": ".github/ISSUE_TEMPLATE/bug.yml",
    "templates/github/issues/decision.yml": ".github/ISSUE_TEMPLATE/decision.yml",
    "templates/github/pull-requests/pull_request_template.md": ".github/pull_request_template.md",
    "templates/github/CODEOWNERS": ".github/CODEOWNERS",
    "templates/github/SECURITY.md": ".github/SECURITY.md",
    "templates/security/threat-model.md": "docs/security/threat-model.md",
    "templates/security/access-review.md": "docs/security/access-review.md",
    "templates/security/data-inventory.md": "docs/privacy/data-inventory.md",
    "templates/security/incident-runbook.md": "docs/runbooks/incident.md",
    "templates/security/secret-rotation-runbook.md": "docs/runbooks/secret-rotation.md",
    "automation/github-actions/pr-checks.yml": ".github/workflows/pr-checks.yml",
    "automation/dependabot/dependabot.yml": ".github/dependabot.yml",
}
CI_FILES = {
    "node": {"automation/github-actions/ci-node.yml": ".github/workflows/ci.yml"},
    "python": {"automation/github-actions/ci-python.yml": ".github/workflows/ci.yml"},
}
CI_COMMON = {
    "automation/github-actions/security.yml": ".github/workflows/security.yml",
    "automation/smoke-tests/smoke-test.sh": "scripts/ci/smoke-test.sh",
    "automation/smoke-tests/smoke-checks.example.txt": "scripts/ci/smoke-checks.txt",
    "automation/failure-reporting/report-failure.sh": "scripts/ci/report-failure.sh",
}
DEPENDABOT_ECOSYSTEM = {"node": "npm", "python": "pip"}
CODEQL_LANGUAGE = {"node": "javascript-typescript", "python": "python"}

LINK_RE = re.compile(r"(\]\()([^)\s]+)(\))")


def project_path(std_rel: str) -> str | None:
    """Where a standard file lives in an adopted project, or None if it is not installed."""
    if std_rel.startswith(MANAGED_PREFIXES):
        return std_rel
    top = std_rel.split("/", 1)[0]
    if top in NOT_VENDORED:
        return None
    return f"{VENDOR_DIR}/{std_rel}"


def rewrite_links(text: str, std_rel: str, dest_rel: str) -> str:
    """Rewrite relative Markdown links of a standard file installed at dest_rel."""
    src_dir = posixpath.dirname(std_rel)
    dest_dir = posixpath.dirname(dest_rel)
    in_fence = False
    out = []
    for line in text.splitlines(keepends=True):
        if line.lstrip().startswith("```"):
            in_fence = not in_fence
        if in_fence:
            out.append(line)
            continue

        def repl(m: re.Match) -> str:
            target = m.group(2)
            if re.match(r"^[a-z][a-z0-9+.-]*:", target) or target.startswith(("#", "/")):
                return m.group(0)
            path, sep, anchor = target.partition("#")
            resolved = posixpath.normpath(posixpath.join(src_dir, path))
            if resolved.startswith(".."):
                return m.group(0)
            mapped = project_path(resolved)
            if mapped is None:
                new = f"{REPO_URL}/blob/v{VERSION}/{resolved}"
            else:
                new = posixpath.relpath(mapped, dest_dir or ".")
            return f"{m.group(1)}{new}{sep}{anchor}{m.group(3)}"

        out.append(LINK_RE.sub(repl, line))
    return "".join(out)


class Installer:
    def __init__(self, project: Path, owner: str, ci: str, dry_run: bool):
        self.project, self.owner, self.ci, self.dry_run = project, owner, ci, dry_run
        self.today = _dt.date.today().isoformat()
        self.written: list[str] = []
        self.kept: list[str] = []
        self.codeowners_placeholder = False

    def write(self, dest_rel: str, data: bytes, mode: int | None = None) -> None:
        dest = self.project / dest_rel
        if self.dry_run:
            print(f"  write {dest_rel}")
        else:
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(data)
            if mode is not None:
                dest.chmod(mode)
        self.written.append(dest_rel)

    def install_managed(self, std_rel: str, dest_rel: str) -> None:
        src = STD / std_rel
        data = src.read_bytes()
        if src.suffix == ".md" and not is_destination_relative(std_rel):
            data = rewrite_links(data.decode(), std_rel, dest_rel).encode()
        self.write(dest_rel, data, 0o755 if os.access(src, os.X_OK) else None)

    def install_template(self, std_rel: str, dest_rel: str) -> None:
        dest = self.project / dest_rel
        if dest.exists():
            # A later --ci run enables the stack's ecosystem in the Dependabot file adopt.py installed.
            if dest_rel == ".github/dependabot.yml" and self.ci in DEPENDABOT_ECOSYSTEM:
                eco = DEPENDABOT_ECOSYSTEM[self.ci]
                text = dest.read_text()
                if re.search(rf"(?m)^#{eco}#", text):
                    self.write(dest_rel, re.sub(rf"(?m)^#{eco}#", "", text).encode())
                    print(f"  enabled the {eco} ecosystem in {dest_rel}")
                    return
            self.kept.append(dest_rel)
            return
        if dest_rel == ".github/CODEOWNERS":
            self.codeowners_placeholder = self.owner == "@OWNER"
        text = (STD / std_rel).read_text()
        text = text.replace("@OWNER", self.owner).replace("<version>", VERSION)
        if dest_rel.startswith("docs/adr/"):
            text = text.replace("YYYY-MM-DD", self.today)
        if dest_rel == ".github/dependabot.yml" and self.ci in DEPENDABOT_ECOSYSTEM:
            text = re.sub(rf"(?m)^#{DEPENDABOT_ECOSYSTEM[self.ci]}#", "", text)
        if dest_rel == ".github/workflows/security.yml" and self.ci in CODEQL_LANGUAGE:
            text = text.replace("[javascript-typescript]", f"[{CODEQL_LANGUAGE[self.ci]}]")
        mode = 0o755 if dest_rel.endswith(".sh") else None
        self.write(dest_rel, text.encode(), mode)

    def standard_files(self) -> list[str]:
        files = []
        for p in sorted(STD.rglob("*")):
            if p.is_file():
                rel = p.relative_to(STD).as_posix()
                if rel.split("/", 1)[0] == ".git":
                    continue
                files.append(rel)
        return files

    def managed(self) -> None:
        old_manifest = self.project / MANIFEST
        previous = set(old_manifest.read_text().split()) if old_manifest.exists() else set()
        vendor = self.project / VENDOR_DIR
        if vendor.exists() and not self.dry_run:
            shutil.rmtree(vendor)
        managed_outside: list[str] = []
        for rel in self.standard_files():
            dest = project_path(rel)
            if dest is None:
                continue
            if dest.startswith(MANAGED_PREFIXES):
                exists = (self.project / dest).exists()
                if exists and dest not in previous:
                    print(f"  ! {dest} exists and is not managed by the standard: kept (rename yours to receive the standard's)")
                    self.kept.append(dest)
                    continue
                managed_outside.append(dest)
            self.install_managed(rel, dest)
        for stale in sorted(previous - set(managed_outside)):
            if self.dry_run:
                print(f"  remove {stale} (no longer in the standard)")
            elif (self.project / stale).exists():
                (self.project / stale).unlink()
                print(f"  removed {stale} (no longer in the standard)")
        self.write(MANIFEST, ("\n".join(sorted(managed_outside)) + "\n").encode())

    def templates(self, ci_only: bool = False) -> None:
        # --update --ci X: only the CI files (plus the Dependabot ecosystem), never other templates.
        mapping = {"automation/dependabot/dependabot.yml": ".github/dependabot.yml"} if ci_only else dict(TEMPLATES)
        if self.ci != "none":
            mapping.update(CI_FILES[self.ci])
            mapping.update(CI_COMMON)
        for std_rel, dest_rel in mapping.items():
            self.install_template(std_rel, dest_rel)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("project", type=Path)
    ap.add_argument("--owner", default="@OWNER", help="GitHub handle for CODEOWNERS, e.g. @octocat")
    ap.add_argument("--ci", choices=["none", "node", "python"], default="none",
                    help="also install CI/security workflows and scripts/ci/ for this stack")
    ap.add_argument("--update", action="store_true", help="refresh managed files of an adopted project")
    ap.add_argument("--dry-run", action="store_true", help="print what would be written")
    args = ap.parse_args()

    project = args.project.resolve()
    if not project.is_dir():
        print(f"error: {project} is not a directory", file=sys.stderr)
        return 2
    if project == STD or STD in project.parents:
        print("error: refusing to adopt the standard into itself", file=sys.stderr)
        return 2
    if args.owner != "@OWNER" and not re.fullmatch(r"@[A-Za-z0-9](?:[A-Za-z0-9-]{0,38})(?:/[A-Za-z0-9._-]+)?", args.owner):
        print("error: --owner must look like @login or @org/team", file=sys.stderr)
        return 2
    adopted = (project / VENDOR_DIR / "VERSION").exists()
    if adopted and not args.update and args.ci == "none":
        current = (project / VENDOR_DIR / "VERSION").read_text().strip()
        print(f"Already adopted (v{current}). Use --update to move to v{VERSION}, or --ci to add CI files.")
        return 1

    inst = Installer(project, args.owner, args.ci, args.dry_run)
    print(f"{'[dry run] ' if args.dry_run else ''}AI-Assisted Engineering Standard v{VERSION} -> {project}")
    if not adopted or args.update:
        inst.managed()
    if not args.update:
        inst.templates()
    elif args.ci != "none":
        inst.templates(ci_only=True)

    print(f"\n{len(inst.written)} file(s) {'would be ' if args.dry_run else ''}written.")
    if inst.kept:
        print(f"{len(inst.kept)} existing file(s) kept (compare with {VENDOR_DIR}/templates/ and merge by hand):")
        for k in inst.kept:
            print(f"  = {k}")
    if inst.codeowners_placeholder:
        print("\nNote: CODEOWNERS uses the placeholder @OWNER; re-run with --owner or edit .github/CODEOWNERS.")
    if not args.dry_run and not args.update:
        print("\nNext: fill CLAUDE.md, run scripts/create-labels.sh from the standard, then /project-init or /project-discover.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
