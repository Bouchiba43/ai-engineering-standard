# Security rules

Detail: [standards/security/README.md](../../../standards/security/README.md); controls: [standards/soc2/controls.md](../../../standards/soc2/controls.md).

1. **MUST NOT** put secrets (keys, tokens, passwords, connection strings) in code, committed `.env` files, logs, issues, PRs, test fixtures or client bundles. Secrets live in the platform secret manager and CI environment secrets.
2. **MUST** keep clients talking only to the project's own backend; no database URLs or privileged keys in frontend or mobile code.
3. **MUST** validate every external input with the project's schema layer; compute prices, amounts, permissions and totals server-side.
4. **MUST** enforce authorization on the server, deny by default, take roles and ownership from the server's data (never from client claims), and answer 404 (not 403) for other users' objects where enumeration matters.
5. **MUST** route requests to user-supplied URLs (webhooks, callbacks, imports) through the project's outbound-URL guard (https only, public addresses only, no redirects, timeout, size cap). Never fetch them directly.
6. **MUST** record sensitive actions (role changes, data reveals, money movements, deletions on someone's behalf) in an append-only audit log in the same transaction.
7. **MUST** keep tests that write data on throwaway databases only; never point a test at production or a shared database.
8. **MUST** add new personal data (fields, files, log fields, third parties) to the project's data inventory in the same PR.
9. **MUST** treat changes to IAM, CI permissions, security headers, authentication and secret handling as E5 (security review required).
10. **MUST** report a suspected secret leak immediately and follow the project's rotation runbook; never "fix" it by only deleting the commit.
