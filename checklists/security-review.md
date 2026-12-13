# Security review checklist

For E5 changes, phase gates and quarterly audits. Standards: [security](../standards/security/README.md), [controls](../standards/soc2/controls.md). Never record secret values; never test against production.

## Change-level (E5 PRs)
- [ ] Authentication: tokens verified server-side; revocation respected; no new auth path without ADR
- [ ] Authorization: deny by default; route in the right group; roles/ownership from server data; 404 for others' objects; authorization matrix updated
- [ ] Input validated with schemas; sizes capped; server computes amounts/permissions
- [ ] Outbound requests to user-supplied URLs go through the guard
- [ ] No secrets in code, config, fixtures, logs, bundles; new secrets in the secret manager with a rotation entry
- [ ] No personal data in logs/URLs/analytics; data inventory updated
- [ ] Sensitive actions write audit events in the same transaction
- [ ] Security headers/CSP unchanged or strengthened; validator passes
- [ ] CI/workflow changes: SHA-pinned actions, minimal permissions, no untrusted interpolation, no secrets to forks
- [ ] IAM changes least-privilege; documented; reviewed by the security owner
- [ ] Negative tests added (forged token, wrong role, other owner, injection payloads)

## Project-level (phase gates / quarterly)
- [ ] Control table refreshed with statuses and evidence (documented ≠ implemented)
- [ ] Secret scanning/push protection status verified via API; gitleaks green
- [ ] Dependabot and code-scanning alerts within SLA, or risk-accepted with owner and date
- [ ] Access review done this quarter (repo, cloud, database, third parties)
- [ ] Backups green and restore check green within its schedule
- [ ] Alerts route to a person; last test alert date
- [ ] Incident runbook current; drill within 12 months
- [ ] Threat model updated for features shipped since the last review
- [ ] ASVS (L1/L2) review within 12 months; DAST baseline run on non-production
- [ ] Organizational controls have named owners
