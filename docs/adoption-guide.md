# Adopting the standard in an existing project

For a codebase that already has history, conventions and maybe its own `CLAUDE.md`. Principle: **the existing architecture stays the source of truth**; the standard adds process, agents and gates, and differences are resolved deliberately, never silently.

## 1. Preview and install
```bash
cd ~/projects/existing-app && git switch -c chore/adopt-engineering-standard
python3 ~/ai-engineering-standard/scripts/adopt.py . --owner @<you> --dry-run
python3 ~/ai-engineering-standard/scripts/adopt.py . --owner @<you>
git status --short
```
Existing files (`CLAUDE.md`, `.github/pull_request_template.md`, `dependabot.yml`, workflows…) are **kept**; the script reports each one it skipped. Compare them with the templates in `.claude/standard/templates/` and merge by hand what is useful.

## 2. Reconcile instructions
- Keep the project's `CLAUDE.md`; add a line that the project follows the standard (version) and link `.claude/rules/standard/`.
- Move project-specific rules into `.claude/rules/<area>.md` (path-scoped with `paths:` frontmatter if useful).
- Where a project rule **conflicts** with a standard MUST: either change the project (issue) or record the deviation in an ADR and list it under "Deviations from the standard" in `CLAUDE.md`.
- Remove duplicated text: rules point to docs, not copies.

## 3. Discover and measure the gap
```text
/project-discover
/security-audit
```
The discovery report lists gaps against the standard with evidence; the audit gives the control table. Do not fix anything during discovery.

## 4. Plan the adoption
```text
/roadmap Close the gaps against the engineering standard found in docs/discovery/<date>-discovery.md, highest risk first
```
Typical first issues: issue forms and PR template, labels (`create-labels.sh`), CI gaps (audit, drift, actionlint), secret scan, smoke test + failure issue, ruleset or documented fallback, data inventory, runbooks.

## 5. Approve and implement
`/approval-gate`, then `/implement-issue <n>` as usual. Merge the adoption PR itself first (it changes only `.claude/`, docs and templates).

## 6. Keep it current
Re-run `adopt.py . --update` after each standard release; review the diff of `.claude/` in a PR named `chore: adopt engineering standard vX.Y.Z`.
