# Deployment standard

Environments, approvals, feature flags, rollback, post-deploy verification and promotion. Workflows: [deploy-reusable.yml](../../automation/github-actions/deploy-reusable.yml), [deploy-production.yml](../../automation/github-actions/deploy-production.yml), [post-deploy-smoke.yml](../../automation/github-actions/post-deploy-smoke.yml). Process: [release-workflow.md](../../methodology/release-workflow.md).

## Environment separation
| Environment | Purpose | Data | Deployed | Approval |
|---|---|---|---|---|
| Local | Development | Seed/fake data, emulators, containers | By the developer | — |
| CI | Tests | Throwaway service containers | Every PR | — |
| Preview (optional) | Review a PR | Fake data | Per PR, auto-expiring | — |
| Staging (recommended before real users) | Production-like verification, DAST, load tests | Synthetic or anonymised | Automatically from `main` | — |
| Production | Users | Real | From CI only | **Human approval** |

- **MUST** isolate environments: separate cloud projects/accounts, databases, secrets and identities. A staging credential cannot reach production.
- **MUST** use the same build artefact or commit for staging and production (promote, don't rebuild differently).
- **MAY** skip staging in an early pilot when cost matters; then record it as an accepted risk in an ADR and compensate with emulator-based full-stack tests in CI and a stronger smoke test.

## Deployment approvals
- **MUST** deploy only from CI/CD. Production runs are triggered manually or by a release tag and gated by:
  - a GitHub **environment** with required reviewers where the plan supports it, **or**
  - an allow-list check of the triggering actor (repository variable `PROD_DEPLOYERS`) as the first step of the deploy job — the fallback the reference project used on a plan without enforced protection.
- **MUST** require a typed confirmation input (`confirm: production`) for manual production runs.
- **MUST** use `concurrency` so two deploys to the same environment never overlap (`cancel-in-progress: false`).
- **MUST** record the SHA, actor and result of every deploy (the workflow run is the record).

GitHub plan note: environments with protection rules and enforced branch protection on **private** repositories depend on the GitHub plan. Check the current plan documentation and use the allow-list fallback where they are not available.

## Deploy sequence
1. Verify the actor and the confirmation.
2. Check out the exact commit; build and verify (same checks as CI, quick subset).
3. Validate platform configuration.
4. Run database migrations (expand-only) with the migration role.
5. Deploy application artefacts.
6. Run the read-only smoke test against the deployed URL (poll health first, then checks).
7. On smoke failure: **open or update a GitHub issue** with environment, SHA, run URL and failing checks; do **not** roll back automatically once migrations have run — a human decides.
8. Write a job summary (version, URL, smoke result).

## Feature flags
- **SHOULD** release risky or incomplete features behind a flag stored in runtime configuration (database table or config service), changeable without a deploy, defaulting to *off*.
- **MUST** audit flag changes (who, when, old → new value).
- **MUST** remove a flag (code and config) once the feature is fully on or abandoned; each flag has an owner and an issue for its removal.
- **MUST NOT** use flags to hide security fixes or to bypass review.
- A flag system is a cross-cutting pattern: the first one in a project needs an ADR.

## Rollback
- **MUST** state the rollback in every PR and every release: normally "redeploy the previous good commit".
- **MUST** keep rollback safe by design: expand-only migrations, backward-compatible APIs, flags for behaviour.
- **MUST** know what does **not** roll back: data written, migrations applied, messages/emails/webhooks sent, payments made, resources deleted by a deploy tool that removes what the old commit does not define. Guard destructive deploy behaviour (e.g. require the operator to confirm resources that would be deleted).
- **MUST** run a rollback drill before the first production launch and after major pipeline changes.
- Decision rule: roll back when users are affected and the cause is not understood within 15 minutes, or a fix needs more than a small, low-risk change; otherwise fix forward through the normal PR flow (expedited review).

## Post-deployment verification
- **MUST** run the smoke test automatically ([smoke-test.sh](../../automation/smoke-tests/smoke-test.sh)): health, readiness (database), main pages, auth required on private endpoints, security headers, an invalid write rejected (no data written).
- **SHOULD** watch error rate and latency dashboards for 30 minutes after a production deploy and note it in the release issue.
- **MUST** close the loop: a smoke-failure issue is closed only with a note on the cause and the fix or rollback.

## Production promotion
1. Merge to `main` (CI green, reviews done) → deploy to staging automatically (if staging exists) → smoke + optional e2e against staging.
2. Release notes drafted from the merged PRs (`/deploy-assess`).
3. Human approves the production run (environment approval or allow-listed actor).
4. Production deploy of the **same commit**, smoke test, monitoring window.
5. Tag the release (`vYYYY.MM.DD` or semver) and close the release issue.
