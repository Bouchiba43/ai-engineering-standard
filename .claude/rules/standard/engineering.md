# Engineering rules

Detail and rationale: [standards/engineering/README.md](../../../standards/engineering/README.md).

1. **MUST** follow the project's existing structure, naming and patterns; reuse an existing module, helper or generated client before writing a new one. No duplicated business logic.
2. **MUST** keep units small and single-purpose; separate I/O (HTTP, database, queues, UI) from domain logic so the logic is testable without the I/O.
3. **MUST** handle errors explicitly: validate at boundaries, fail fast on programmer errors, return typed/structured errors to callers, never swallow an exception silently, never leak stack traces or internals to clients.
4. **MUST** log structured events with a request/correlation id and severity; **never** log secrets, tokens, passwords, full request bodies or personal data (emails, phones, addresses, card data).
5. **MUST** read configuration from the environment or a config service, validated at startup or first use; no environment-specific values hard-coded; code **MUST** import/load without secrets (create clients lazily).
6. **MUST** keep changes backward compatible by default (additive APIs, expand-then-contract schemas); a breaking change needs the `E1-breaking-change` label and human approval.
7. **MUST** add dependencies only when justified (maintained, licence-compatible, no lighter existing alternative) and through the lockfile; pin versions; no unpinned installs in CI.
8. **SHOULD** apply SOLID where it reduces coupling, not as ceremony: no speculative abstractions, layers or DI frameworks the project has not adopted.
9. **SHOULD** consider performance at design time for hot paths (N+1 queries, unbounded lists, missing pagination, missing timeouts); measure before optimising.
10. **MUST** pass the project's formatter, linter and type checker with no new suppressions unless justified in a comment.
