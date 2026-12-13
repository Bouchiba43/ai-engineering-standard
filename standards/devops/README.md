# DevOps standard

Short form: [DevOps rules](../../.claude/rules/standard/devops.md). Deployment, environments, flags and rollback: [deployment.md](deployment.md). Ready-to-use workflows: [automation/](../../automation/README.md).

## CI pipeline (every PR and push to `main`)
**MUST** run, in this order so cheap failures come first:
1. Checkout with `persist-credentials: false`.
2. Static checks: formatting, lint, type check, workflow lint (actionlint), shell lint (shellcheck), docs links.
3. Dependency install from the lockfile (frozen) and **vulnerability audit** failing on high/critical.
4. Contract drift (regenerate clients from the spec, `git diff --exit-code`), migration consistency (schema ↔ migrations).
5. Unit tests, then integration tests against service containers (database, broker).
6. Build of every deployable; checks that bundles load without secrets.
7. End-to-end tests on emulators/local stack when the project has a UI.
8. Upload reports (test results, coverage, e2e traces) **on failure** with a retention period.

Plus, in a separate workflow: CodeQL (or another SAST), dependency review on PRs, secret scan (gitleaks) — see [security.yml](../../automation/github-actions/security.yml).

**MUST**: `concurrency` to cancel superseded runs on the same PR; `timeout-minutes` on every job; `permissions: contents: read` at the top and widened per job only when needed.

## Workflow security
- **MUST** pin third-party actions to a full commit SHA with a version comment (`uses: actions/checkout@<sha> # v7.0.1`); Dependabot (`github-actions` ecosystem) keeps them updated.
- **MUST** pass untrusted values (PR titles, branch names, issue bodies, inputs) through `env:` and quote them; never `${{ github.event.* }}` directly inside `run:`.
- **MUST NOT** use `pull_request_target` with a checkout of the PR head, or expose secrets to workflows triggered from forks.
- **MUST** use OIDC federation to the cloud (`id-token: write` only in the deploy job) instead of stored cloud keys when the provider supports it.
- **MUST** route `.github/` changes to the platform owner via CODEOWNERS.
- **SHOULD** extract repeated steps into composite actions (`.github/actions/*`) and deploy logic into one reusable workflow (`_deploy.yml`) so it exists once.

## Infrastructure as code
- **MUST** create cloud resources, APIs, IAM and secrets containers from code (Terraform/OpenTofu, Pulumi, CDK, or an idempotent bootstrap script) committed to the repository.
- **MUST** review infrastructure changes as E5 when they touch IAM or network exposure, and require an ADR for new resource types.
- **SHOULD** validate platform configuration in CI (runtime, region, headers, rewrites) with a script that also runs before deploy.

## Dependabot
Configuration and conventions: [automation/dependabot/](../../automation/dependabot/README.md). **MUST** cover every ecosystem in the repository including `github-actions` and Docker; **SHOULD** group minor/patch updates and apply a cooldown.

## Observability
- **MUST** for services: `/healthz` (process up, no dependencies) and `/readyz` (dependencies reachable) endpoints; structured logs with request id; error-rate alert; alerts for failed scheduled jobs.
- **MUST** route alerts to a person (email, chat, or an auto-created GitHub issue) — an alert nobody receives does not exist.
- **SHOULD** define SLOs for critical journeys once there are users (availability and latency), and dashboards per service.
- **SHOULD** set budget alerts on cloud accounts.

## Scheduled operations
Backups, restore checks, retention jobs, access reports, dependency audits and DAST scans run on schedules; each **MUST** open (or update) an issue when it fails, using [report-failure.sh](../../automation/failure-reporting/report-failure.sh).

## Cost
**MUST** record the expected monthly cost of new infrastructure in its ADR, and **SHOULD** prefer free/managed tiers for early phases with a documented upgrade trigger.
