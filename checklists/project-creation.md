# Project creation checklist

Run at the end of [project initiation](../methodology/project-initiation.md) (step 15).

## Repository
- [ ] Created under the intended account/organization (`gh repo view --json owner,visibility`), visibility as decided (private by default)
- [ ] Default branch `main`; squash merge; delete branch on merge
- [ ] Branch ruleset/protection applied, or its absence recorded as an accepted risk with compensating controls
- [ ] Secret scanning + push protection on (or gitleaks in CI recorded as the control)
- [ ] Dependabot alerts and security updates on
- [ ] Default `GITHUB_TOKEN` permissions read-only
- [ ] `.gitignore` excludes `.env*`, keys, local settings; no secrets in history (`gitleaks git .`)

## Standard and Claude Code
- [ ] `.claude/standard/VERSION` present; rules, 10 agents, 13 commands and the skill installed
- [ ] `CLAUDE.md` filled: purpose, people/approvers, rules table, repository map, real commands, deviations (with ADRs)
- [ ] `AGENTS.md` points to `CLAUDE.md`
- [ ] `.claude/settings.json` reviewed (deny reading secrets, deny force-push)
- [ ] User-level global instructions installed (`install-global.sh`)

## Planning artefacts
- [ ] Discovery report confirmed by the human
- [ ] Architecture README drafted; compliance scope (TSC categories) chosen
- [ ] Foundational ADRs written; accepted or explicitly pending
- [ ] Threat model and data inventory started
- [ ] Roadmap written, skeptic-reviewed, approved with a commit SHA
- [ ] Labels created; milestones per phase; issues created from the approved roadmap; roadmap issue pinned

## Automation
- [ ] CI workflow adapted to real commands and green on `main`
- [ ] Security workflow present (gitleaks at least)
- [ ] PR checks workflow present; PR template and issue forms in `.github/`
- [ ] CODEOWNERS with the right owner
- [ ] Dependabot configured for every ecosystem in use + `github-actions`
- [ ] Deploy workflows planned (issue) or present with smoke test and failure reporting

## Security and compliance
- [ ] Control table produced (`/security-audit`); gaps are issues
- [ ] Owners named for organizational controls (or recorded as gaps)
- [ ] `SECURITY.md` contact filled
- [ ] Incident and secret-rotation runbooks have names/placeholders resolved before production
