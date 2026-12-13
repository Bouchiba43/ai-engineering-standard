# Global engineering rules

Applies to every project and every language. Short form: [engineering rules](../../.claude/rules/standard/engineering.md). API and data rules have their own pages: [api.md](api.md), [data.md](data.md).

## 1. Clean code and maintainability
- **MUST** pass the project's formatter, linter and type checker in CI. New lint suppressions carry a comment explaining why.
- **MUST** name things for what they mean in the domain; one concept, one name across code, API, database and docs.
- **MUST** keep functions and modules focused; a function that needs "and" to describe it is usually two.
- **MUST NOT** leave dead code, commented-out code, or `TODO` without an issue number.
- **SHOULD** prefer explicit, boring code over clever code; optimise for the next reader (often an agent with no context).

## 2. SOLID, where it helps
- **SHOULD** apply single responsibility and dependency inversion at module boundaries (domain logic does not import HTTP, database drivers or UI frameworks directly; it receives what it needs).
- **SHOULD** keep interfaces small (interface segregation) and extend by adding code rather than editing stable code where practical (open/closed).
- **MUST NOT** add abstraction layers (service/repository/controller stacks, DI containers, plugin systems) that the project's architecture has not adopted. An unused abstraction is debt.

## 3. Separation of concerns and modularity
- **MUST** separate: transport (HTTP/CLI/UI) → application logic → persistence/integrations. Transport handlers stay thin: parse, call logic, map the result.
- **MUST** respect package/module boundaries documented in the project's architecture; no cycles; deployable apps depend on libraries, never the reverse.
- **SHOULD** organise by domain (feature folders) rather than by technical type once a project has more than a handful of domains.

## 4. Reusability
- **MUST** search for an existing helper, component, client or schema before writing one (`grep`, the project's architecture doc).
- **MUST NOT** duplicate business rules (prices, permissions, state transitions) across layers or apps; one implementation, called from where it is needed.
- **SHOULD** extract shared code only when it has two or more real consumers.

## 5. Error handling
- **MUST** validate input at every trust boundary (HTTP, queue messages, files, environment) with a schema.
- **MUST** distinguish expected errors (validation, not found, conflict, permission) from unexpected ones (bugs, outages); expected errors map to stable, documented error codes; unexpected ones are logged with context and return a generic error.
- **MUST NOT** swallow exceptions, use exceptions for normal control flow, or expose stack traces, SQL or internal identifiers to clients.
- **MUST** set timeouts on every network call and bound retries (exponential backoff with jitter, retry only idempotent operations).
- **SHOULD** make failure modes explicit in types where the language allows (result types, typed errors).

## 6. Logging and observability
- **MUST** emit structured logs (JSON or key-value) with timestamp, severity, message, request/correlation id and component.
- **MUST** log at the right level: `error` = needs a human, `warn` = degraded but handled, `info` = significant business or lifecycle events, `debug` = off in production.
- **MUST NOT** log secrets, tokens, passwords, session ids, full request/response bodies, or personal data (emails, phones, addresses, government ids, card data). Redact by allow-list, and test the redaction.
- **MUST** expose health and readiness signals for services and alert on error rate and failed jobs (see [DevOps](../devops/README.md#observability)).
- **SHOULD** emit metrics for latency, throughput and errors per endpoint/job, and trace across services when there is more than one.

## 7. Configuration management
- **MUST** read configuration from the environment (or a config service), validate it at startup or first use, and fail clearly when required values are missing.
- **MUST** keep one code path across environments; environment differences are configuration, not `if (env === "prod")` branches.
- **MUST** load modules without requiring secrets or live connections at import time (create clients lazily); build and deploy tooling often imports code without secrets.
- **SHOULD** use feature flags for behaviour that must change without a deploy ([deployment](../devops/deployment.md#feature-flags)).

## 8. Secrets management
- **MUST** store secrets only in a secret manager (cloud secret manager, CI environment secrets, a vault); never in the repository, images, client bundles, logs, tickets or chat.
- **MUST** scope each secret to the environment and identity that needs it; production secrets are readable only by production runtime and the deploy job.
- **MUST** have a rotation runbook per secret ([template](../../templates/security/secret-rotation-runbook.md)) and rotate on suspected exposure.
- **MUST** enable secret scanning with push protection on every repository where the plan supports it, otherwise run a secret scanner in CI ([security workflow](../../automation/github-actions/security.yml)).

## 9. API design
See [api.md](api.md). Contract first, additive changes, one error model, idempotency, pagination, explicit versioning.

## 10. Database conventions
See [data.md](data.md). Versioned migrations, expand → contract, least-privilege roles, integrity in the database.

## 11. Testing
See [the testing standard](../testing/README.md). Every behaviour change ships with tests; bug fixes ship with a regression test.

## 12. Security by design
See [the security standard](../security/README.md). Threat-model new features that touch auth, money, personal data or external input; deny by default.

## 13. Documentation
See [the documentation standard](../documentation/README.md). Docs change in the same PR as the code they describe.

## 14. Code review
- **MUST** have every change reviewed before merge: by a human for E1–E5 changes, infrastructure and security-sensitive paths (enforced with CODEOWNERS where possible); an agent review ([workflow](../../methodology/code-review-workflow.md)) is the minimum for everything else.
- **MUST** review for correctness first, then scope, architecture, security, tests, docs.
- **MUST NOT** approve your own change as the only reviewer when the project has more than one maintainer.
- **SHOULD** keep PRs under ~400 changed lines (excluding generated code) so they can be reviewed properly.

## 15. Git conventions
See [the git standard](../git/README.md).

## 16. Dependency management
- **MUST** use a lockfile and install from it in CI (`npm ci`, `pnpm install --frozen-lockfile`, `pip install -r requirements.lock` / `uv sync --frozen`, `go mod download`, …).
- **MUST** justify each new dependency in the PR: purpose, maintenance status, licence, size, alternatives (including "write 20 lines ourselves").
- **MUST** run automated update PRs (Dependabot or equivalent) and a vulnerability audit in CI that fails on high/critical findings, with documented, dated exceptions.
- **SHOULD** apply a release cooldown (do not adopt versions younger than a few days) to reduce exposure to compromised releases.
- **MUST NOT** add a dependency that duplicates one already in the project for the same purpose.

## 17. Backward compatibility
- **MUST** treat every interface someone else depends on as a contract: APIs, events, database schema read by older code, CLIs, file formats, mobile app versions in the field.
- **MUST** change contracts additively; removal goes through deprecation → migration of callers → removal in a later release, with the `E1-breaking-change` label and approval.
- **MUST** keep the previous release working against the new schema (rollback safety).

## 18. Performance and scalability
- **MUST** bound everything that grows with data or users: pagination, payload sizes, batch sizes, queue consumers, connection pools.
- **MUST** avoid N+1 queries and unindexed lookups on hot paths; check query plans for new queries on large tables.
- **SHOULD** define latency and throughput expectations for critical paths in the issue, and load-test before launches that change them.
- **SHOULD** measure before optimising; record the measurement in the PR.

## 19. Ownership of decisions
- **MUST** follow the stop rules in [the workflow rules](../../.claude/rules/standard/workflow.md#stop-rules-escalate-to-a-human): agents escalate, humans decide on E1–E5, new infrastructure and unclear rollbacks.
