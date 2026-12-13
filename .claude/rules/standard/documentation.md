# Documentation rules

Detail: [standards/documentation/README.md](../../../standards/documentation/README.md).

1. **MUST** update, in the same PR, every document the change makes stale: architecture docs, API reference and changelog, runbooks, data inventory, README commands.
2. **MUST** record accepted architectural decisions as ADRs; never document a decision only in a PR or chat.
3. **MUST** keep one source of truth per fact; link instead of copying. Agent instruction files point to docs rather than restating them.
4. **MUST** keep documented commands runnable; if a command in a doc changes, update the doc.
5. **MUST** keep relative links valid (the project's docs check runs in CI).
6. **SHOULD** write for the next engineer or agent: what, why, how to verify; concise and concrete.
