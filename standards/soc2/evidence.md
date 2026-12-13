# Evidence collection

Auditors (and your future self during an incident) need proof that controls operate **over time**, not that they were described once. This page says what to keep, where, for how long, and how to collect it with little effort.

## Principles
1. **Prefer system-generated evidence** (CI runs, PR reviews, API exports, scheduled job logs) over screenshots and statements.
2. **Evidence is dated and attributable**: who, what, when, which commit.
3. **Never store secrets or personal data as evidence.** Redact samples; keep exports to metadata.
4. **Retention**: keep evidence for at least the audit period plus 12 months (default 2 years); audit logs as the data inventory says.
5. **Most evidence already lives in GitHub**: the job is to make sure it is produced (CI, templates, labels) and exported periodically, because GitHub Actions logs and artifacts expire (90 days by default for logs, configurable for artifacts).

## Evidence map
| Control area | Evidence | Source | Collection |
|---|---|---|---|
| Change management (SDL-02/03) | PRs with linked issue, review, green checks, merge actor | GitHub | Quarterly export: `gh pr list --state merged --search "merged:>=YYYY-MM-DD" --json number,title,author,mergedBy,reviews,mergedAt --limit 1000 > evidence/YYYY-QN/prs.json` |
| Deploys (CICD-02, AVL-04) | Deploy runs with actor, SHA, environment, smoke result | GitHub Actions | `gh run list --workflow deploy-production.yml --json databaseId,headSha,conclusion,createdAt,event,displayTitle --limit 500` (the run's `actor` is visible via `gh api repos/{o}/{r}/actions/runs/{id} --jq .triggering_actor.login`) |
| Branch protection / rulesets (SDL-02) | Ruleset definitions | GitHub API | `gh api repos/{o}/{r}/rulesets` and `.../branches/main/protection` |
| Secret scanning (SEC-02) | Settings and alert history | GitHub API | `gh api repos/{o}/{r} --jq .security_and_analysis`; `gh api repos/{o}/{r}/secret-scanning/alerts` |
| Dependencies (VUL-01/02) | Dependabot PRs, alerts with dates, CI audit logs | GitHub | `gh api repos/{o}/{r}/dependabot/alerts --paginate` |
| Code scanning (SDL-04) | CodeQL alerts and SARIF | GitHub | `gh api repos/{o}/{r}/code-scanning/alerts --paginate` |
| Access (IAM-01/02/06) | Collaborators and permissions, cloud IAM export, review record | GitHub, cloud | `gh api repos/{o}/{r}/collaborators --jq '.[]|{login,role_name}'`; cloud IAM policy export; signed review note in `docs/security/access-reviews/` |
| Backups and restore (AVL-01/02) | Backup and restore-check runs | Scheduled workflows | `gh run list --workflow restore-check.yml --json conclusion,createdAt` |
| Monitoring (LOG-02) | Alert policies, alert/issue history | Cloud monitoring, GitHub issues | Policy export; `gh issue list --label incident --state all` |
| Incidents (INC-01) | Timelines, post-incident reviews, drills | Repository/issues | `docs/runbooks/incidents/` or private issue tracker |
| Risk and vendors (GOV-02/03) | Risk register, vendor list, reviews | Repository | git history of the files |
| Threat models, ASVS reviews (SDL-01/04) | Documents with dates | Repository | git history |

## Automating collection
- Use a scheduled workflow (monthly or quarterly) that runs the export commands with a read-only token and uploads the results as an artifact **with a retention period long enough** (or commits them to a private evidence repository). Keep the workflow's `permissions` read-only.
- Use the `/security-audit` command each quarter; commit the report in `docs/security/`.
- Keep a simple evidence index (`docs/security/evidence-index.md`) listing period, control, file or URL.

## Before an audit
1. Agree scope (systems, TSC categories, period) with the auditor.
2. Run `/security-audit` and close or risk-accept every gap.
3. Check that each control has evidence for the **whole** period (Type II): gaps in time are findings.
4. Prepare the system description (architecture README, data flows, vendors, roles).
