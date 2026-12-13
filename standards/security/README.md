# Security standard

Security requirements for building and running software. Short form: [security rules](../../.claude/rules/standard/security.md). Control objectives, evidence and SOC 2 mapping: [soc2/controls.md](../soc2/controls.md). Review checklist: [security-review.md](../../checklists/security-review.md).

## Secure development lifecycle (SDLC)
| Stage | Security activity | Output |
|---|---|---|
| Discovery / planning | Data inventory, threat model for features touching auth, money, personal data, external input or new infrastructure; classify E5 items | [threat-model.md](../../templates/security/threat-model.md), [data-inventory.md](../../templates/security/data-inventory.md) |
| Design | Security requirements as acceptance criteria; ADR for security-sensitive decisions | Issues, ADRs |
| Implementation | Rules below; security-agent review of the diff for E5 changes | PR |
| Verification | Automated: SAST, dependency audit, secret scanning, authorization matrix tests; DAST baseline on a non-production environment | CI results |
| Release | Production approval, smoke test including security headers | Deploy run |
| Operation | Alerts, vulnerability management SLAs, access reviews, incident response, restore checks | Runbooks, issues, review records |

## Requirements

### Identity, authentication and sessions
- **MUST** use a proven identity provider or framework; never implement password hashing, token signing or MFA yourself.
- **MUST** verify tokens server-side on every request (signature, issuer, audience, expiry) and support revocation (e.g. "tokens valid after" timestamp).
- **MUST** require MFA for staff/admin roles and for all accounts with access to production, source control and cloud consoles.
- **MUST** rate-limit and monitor authentication endpoints; use generic error messages that do not reveal whether an account exists.
- **SHOULD** follow OWASP ASVS level 1 as the minimum verification target (level 2 for systems handling payments or sensitive personal data).

### Authorization
- **MUST** deny by default: every route belongs to an explicit group (public, signed-in, role-based); the public list is reviewed.
- **MUST** take roles and ownership from server-side data, never from client-supplied claims or fields.
- **MUST** check object ownership on every object access (IDOR); answer 404 for objects that are not the caller's when existence is sensitive.
- **MUST** test authorization as a matrix: every operation × every role (including anonymous) — an operation without an explicit rule fails the test.

### Input, output and outbound requests
- **MUST** validate all input with schemas; reject unknown fields where practical; cap sizes.
- **MUST** use parameterised queries, output encoding by the framework, and a strict Content-Security-Policy for web apps.
- **MUST** send security headers on web responses: HSTS, `X-Content-Type-Options: nosniff`, frame protection, `Referrer-Policy`, `Permissions-Policy`, CSP (enforced, not report-only, in production).
- **MUST** guard requests to user-supplied URLs against SSRF: https only, resolve and reject private/link-local/metadata addresses, pin the connection to the validated address, no redirects, timeouts and size caps.
- **MUST** compute prices, totals, permissions and state transitions server-side.

### Data protection
- **MUST** encrypt in transit (TLS 1.2+) everywhere, including to databases and between services.
- **MUST** rely on encryption at rest of managed services and enable it explicitly where optional (databases, buckets, backups, disks).
- **MUST** classify data (public, internal, confidential, personal, sensitive-personal) in the data inventory and apply masking, minimisation and retention accordingly.
- **MUST** hash tokens and codes stored for verification (SHA-256 for high-entropy random tokens; a slow, salted KDF such as scrypt/argon2 for low-entropy codes and passwords).
- **MUST** keep personal data out of logs, analytics events, URLs and error reports.

### Secrets
See [engineering §8](../engineering/README.md#8-secrets-management). Additionally: CI uses short-lived federated credentials (OIDC) where available; secrets are passed to runtime through the platform's secret manager, never baked into images or bundles; a leaked secret is rotated, not just deleted from history.

### Audit logging
- **MUST** write an append-only audit event (actor, action, target, time, request id, outcome; no secrets) for: sign-in of privileged users, role and permission changes, access to sensitive personal data, money movements, data exports, deletions on someone's behalf, configuration and feature-flag changes.
- **MUST** write the audit event in the same transaction as the change it records.
- **MUST** protect audit logs from modification by the application and retain them for the period in the data inventory (default ≥ 1 year).

### Supply chain and CI/CD
- **MUST** use lockfiles, dependency audits in CI (fail on high/critical), automated update PRs and secret scanning.
- **MUST** pin GitHub Actions to commit SHAs, use least-privilege `permissions`, never interpolate untrusted input into `run:`, and never run untrusted PR code with secrets (`pull_request_target` only with care and no checkout of the PR head).
- **MUST** protect the default branch (no direct pushes, required checks, required review on sensitive paths via CODEOWNERS) where the plan supports it; otherwise document the compensating control.
- **SHOULD** run SAST (e.g. CodeQL) and a weekly DAST baseline (e.g. OWASP ZAP) against a non-production environment.

### Vulnerability management
| Severity | Fix or mitigate within | Notes |
|---|---|---|
| Critical (exploitable, internet-facing) | 72 hours | Incident process if exploitation is suspected |
| High | 14 days | |
| Medium | 60 days | Or accept the risk with a dated record |
| Low | Best effort / next maintenance window | |
- **MUST** track each finding as an issue labelled `security` with severity; accepted risks have an owner, a reason and a review date.

### Incident response
- **MUST** have an incident runbook ([template](../../templates/security/incident-runbook.md)) with severity levels, roles, first-hour checklist, containment, notification duties (regulators and users, per the applicable law), recovery and post-incident review.
- **MUST** run at least one tabletop drill per year and record it.

## Security-sensitive changes (E5)
Label `E5-security-sensitive` and require a human security review for changes to: authentication or session handling, authorization rules, cryptography, secret handling, IAM and service accounts, CI/CD permissions and workflows that deploy, security headers/CSP, audit logging, data retention and deletion, and any new external data flow of personal data.
