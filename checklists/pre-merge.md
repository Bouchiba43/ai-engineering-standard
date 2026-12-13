# Pre-merge checklist

Every PR. Command: `/review-change`. Process: [code review workflow](../methodology/code-review-workflow.md).

- [ ] PR references its issue (`Closes #N`) and does only that issue's scope
- [ ] Acceptance criteria each demonstrated (test, output, screenshot)
- [ ] CI green (lint, format, types, audit, drift, migrations, tests, build, docs, security)
- [ ] Branch rebased on `main`; generated code and migrations regenerated after rebase
- [ ] Tests: new behaviour covered; regression test for a fix; authz tests for new operations; none weakened
- [ ] Contracts: additive, or `E1-breaking-change` approved; changelog updated
- [ ] Migrations: expand-only, lock timeout, or `E4-destructive-migration` approved; previous release compatible
- [ ] Architecture: right place, no new pattern without ADR, reuse over duplication
- [ ] Security: no secrets/personal data; input validated; audit events; E5 reviewed by the owner
- [ ] Docs: stale docs updated; ADR status; data inventory
- [ ] Rollback section filled and realistic
- [ ] Required human reviews obtained (escalations, CODEOWNERS paths)
- [ ] Release note / deployer informed if the change needs a release action (flag, migration, config)
