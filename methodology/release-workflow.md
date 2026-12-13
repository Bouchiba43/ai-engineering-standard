# Release workflow

From merged PRs to verified production. Standard: [deployment.md](../standards/devops/deployment.md). Command: `/deploy-assess <range>`. Checklist before the first launch: [production-readiness.md](../checklists/production-readiness.md).

## 1. Prepare
- Decide what ships: `git log --oneline <last-deployed-sha>..origin/main` (the last deployed SHA is in the last successful deploy run).
- Run `/deploy-assess <last-deployed>..main`: migrations, config/flags, infra changes, resources added/removed, external effects, rollback plan.
- For releases with E-labelled changes, open a release issue: scope, risks, rollback, monitoring window, deployer.

## 2. Approve
- The human deployer reads the assessment and approves (environment approval, or triggering the workflow as an allow-listed actor).
- Releases with destructive migrations (E4) or breaking contract steps (E1) need the approver to confirm that the expand step and caller migration shipped earlier and are verified.

## 3. Deploy
```bash
# Example: manual production deploy of the current main
gh workflow run deploy-production.yml --ref main -f confirm=production
gh run watch "$(gh run list --workflow deploy-production.yml --limit 1 --json databaseId --jq '.[0].databaseId')"
```
The workflow: actor check → build/verify → config validation → migrations → deploy → smoke test → failure issue if needed → summary.

## 4. Verify
- Smoke test green in the run.
- Watch error rate, latency and business signals for 30 minutes (longer for risky releases).
- Flip feature flags gradually if the release is behind a flag; record flips (audited).

## 5. Roll back if needed
```bash
gh workflow run deploy-production.yml --ref main -f confirm=production -f ref=<last-good-sha>
```
Remember what does not roll back (data, sent messages, applied migrations, deleted resources). Turn off flags first when the problem is behind one — it is faster than a redeploy.

## 6. Close
- Tag the release; update the release issue with SHA, time, result, anomalies.
- Close or update any smoke-failure issue with cause and resolution.
- Post-incident review if users were affected ([incident runbook](../templates/security/incident-runbook.md)).

## Mobile and other client releases
Store releases cannot be rolled back instantly: ship server changes first and keep them compatible with all supported app versions (E3), use remote config/flags, staged rollouts, and a minimum-supported-version mechanism.
