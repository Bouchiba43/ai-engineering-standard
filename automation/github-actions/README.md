# GitHub Actions templates

| Template | Install as | Purpose |
|---|---|---|
| [ci-node.yml](ci-node.yml) / [ci-python.yml](ci-python.yml) | `.github/workflows/ci.yml` | Lint (incl. actionlint, shellcheck), format, types, audit, contract drift, migrations twice, tests with a Postgres service, build, reports on failure |
| [security.yml](security.yml) | `.github/workflows/security.yml` | gitleaks (checksum-verified binary), dependency review and CodeQL (public repos or `CODE_SECURITY=true`) |
| [pr-checks.yml](pr-checks.yml) | `.github/workflows/pr-checks.yml` | PR references an issue and has a rollback section |
| [deploy-reusable.yml](deploy-reusable.yml) | `.github/workflows/_deploy.yml` | The single deploy implementation: allow-list, build, OIDC, migrations, deploy, smoke, failure issue |
| [deploy-production.yml](deploy-production.yml) | `.github/workflows/deploy-production.yml` | Manual production deploy/rollback with typed confirmation and concurrency guard |
| [post-deploy-smoke.yml](post-deploy-smoke.yml) | `.github/workflows/post-deploy-smoke.yml` | Smoke test + failure issue for platforms that deploy outside Actions (`deployment_status`), manual or scheduled |

`adopt.py --ci node|python` installs CI, security, PR checks and the `scripts/ci/` scripts. Deploy workflows are copied by hand when the hosting ADR is accepted, because their `PROVIDER:` steps need the project's commands.

## Conventions used in every template
- Actions pinned to full commit SHAs with a version comment (Dependabot updates them).
- `permissions` read-only at the top; widened per job (`issues: write` and `id-token: write` only on the jobs that need them; a caller of a reusable workflow must grant what the called jobs use, and the reusable workflow narrows it per job).
- Untrusted values reach scripts through `env:` only; never `${{ github.event.* }}` inside `run:`.
- `persist-credentials: false` on checkout; `timeout-minutes` on every job; `concurrency` on CI and deploys.
- The CI job is called `verify` so rulesets can require one stable check name.

## Validation
Every template passes `actionlint` (run by `scripts/validate.sh` in this repository). In a project, CI runs actionlint on its own workflows.

## Cost note
On private repositories GitHub Actions minutes are metered beyond the plan's free quota; keep heavy jobs (e2e, CodeQL, ZAP) on PRs that need them or on schedules.
