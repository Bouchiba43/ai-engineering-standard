# Workflow rules

Detail: [methodology/implementation-workflow.md](../../../methodology/implementation-workflow.md), [methodology/planning-workflow.md](../../../methodology/planning-workflow.md).

## Planning is separate from implementation
- **MUST NOT** write production code before the plan (or the issue) is approved by a human. Planning output is documents and issues, nothing else.
- **MUST** turn every actionable step into a GitHub issue with scope, out of scope, acceptance criteria, dependencies ("blocked by"), validation commands and rollback notes.

## Implementing an issue
1. Read the whole issue. If a blocker is open or the issue is assigned to someone else, **stop and say so**.
2. Read the project `CLAUDE.md`, the architecture doc for the area and the relevant ADRs; inspect existing code (search before writing).
3. Write a short plan (files, reused modules, tests, risks, architectural impact) in the issue or PR.
4. Branch `<type>/<issue>-<slug>` ([git rules](git.md)) from an up-to-date default branch.
5. Implement **only** the scope. Out-of-scope findings become new issues.
6. Run the issue's validation commands plus the project's lint, type check, tests and docs check.
7. Update the docs you made stale; record approved decisions as ADRs.
8. Open a PR with `Closes #N`, summary, files changed, decisions, test evidence, rollback plan, known limitations.

## Stop rules (escalate to a human)
Breaking public contract (E1) · money or financial logic (E2) · client/app version compatibility (E3) · destructive or contract migration (E4) · security-sensitive decision (E5) · unclear rollback · new infrastructure, service or data store · pending decision · blocker still open. Do not close an issue without validation evidence. A feature without its tests and docs is not complete.

## Definition of done
Acceptance criteria met · tests added and passing · CI green · docs/ADRs updated · no unrelated changes · no secrets or personal data · PR summary lists files, decisions, debt and limitations.
