# Production readiness checklist

Before the first production launch and before major releases. Command: `/prod-readiness`. Standards: [deployment](../standards/devops/deployment.md), [security](../standards/security/README.md).

## Release process
- [ ] Deploys only from CI; production approval (environment rules or deployer allow-list) tested
- [ ] Typed confirmation and concurrency guard on production deploys
- [ ] Migrations run in the deploy before the code; expand-only verified
- [ ] Smoke test runs after every deploy and opens an issue on failure (tested with a deliberate failure in staging or a dry run)
- [ ] Rollback drill done: previous version redeployed and smoke-tested; what doesn't roll back is documented
- [ ] Feature flags for risky features; kill switches tested

## Reliability and operations
- [ ] Health and readiness endpoints; uptime check
- [ ] Error-rate and failed-job alerts routed to a person; test alert received
- [ ] Logs structured, retained, without personal data
- [ ] Backups automated; restore check green; RPO/RTO documented
- [ ] Capacity: expected load tested or estimated; quotas and limits known; rate limits on abusable endpoints
- [ ] Cost: budget alerts set; expected monthly cost known
- [ ] Runbooks: deployment/rollback, incident, backup/restore, secret rotation — names filled, commands verified
- [ ] On-call/owner for the launch window named

## Security and privacy
- [ ] Security review checklist (project-level) passed; no open high/critical findings
- [ ] Secrets only in the secret manager; rotation runbook complete
- [ ] MFA on all accounts with production access
- [ ] Security headers/CSP enforced; DAST baseline clean of high findings
- [ ] Privacy notice, terms, data inventory and retention jobs in place (if personal data)
- [ ] Vendors listed with their attestations/DPAs

## Product
- [ ] Critical journeys pass e2e tests; usability checked with real users where planned
- [ ] Accessibility and localisation requirements met
- [ ] Support channel and `SECURITY.md` contact live

## Sign-off
Accepted risks (each with owner and review date): … · Go/no-go by: @… · Date: …
