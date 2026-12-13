# Architecture rules

Detail: [standards/architecture/README.md](../../../standards/architecture/README.md), [ADR process](../../../standards/architecture/adr-process.md).

1. **MUST** treat the project's accepted ADRs and architecture docs as the source of truth. Do not re-open an accepted decision without a new ADR that supersedes it.
2. **MUST** write an ADR with status *Proposed* and wait for approval before: adding a framework, language, data store, queue, cache, external service or cloud resource; changing an API style, auth mechanism, deployment model or package boundary; introducing a cross-cutting pattern (error model, logging, config, feature flags).
3. **MUST NOT** introduce an architectural change inside a feature PR. Split: ADR PR first, implementation after acceptance.
4. **MUST** respect component boundaries: deployable apps depend on shared libraries, never the reverse; only the designated backend talks to the database; clients call backends through the generated or designated client.
5. **MUST** keep generated code generated: change the source (spec, schema) and regenerate; never hand-edit generated files.
6. Specialist agents **MUST NOT** make architectural decisions on their own; they return options with evidence to the orchestrator, which proposes an ADR.
7. **SHOULD** prefer the simplest design that meets the stated requirements; avoid speculative generality.
