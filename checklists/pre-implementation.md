# Pre-implementation checklist (approval gate)

Planning stage 12 and before each phase/issue. Command: `/approval-gate`. Nothing is implemented until a human answers **yes**.

## Plan
- [ ] Goal, scope and non-goals confirmed by the human
- [ ] Requirements have measurable acceptance criteria
- [ ] Architecture README current; required ADRs **Accepted** (none still Proposed for this scope)
- [ ] Pending decisions affecting this scope are resolved (no open `decision-needed` blocking it)
- [ ] Skeptic review done; blockers resolved and listed

## Issues
- [ ] Every actionable step has an issue with scope, out of scope, acceptance criteria, dependencies, validation commands, rollback notes, labels, size ≤ L
- [ ] Blockers of the first issues are closed; dependency order makes sense
- [ ] Escalations (E1–E5) labelled; each has the approach approved by the human
- [ ] Hot spots (contract, schema, CI, IaC) have one owner at a time

## Safety
- [ ] Rollback is clear for every issue in scope (or escalated)
- [ ] No new infrastructure, service, data store or paid dependency without an accepted ADR
- [ ] Security assessment done for sensitive features; threat model updated
- [ ] Test strategy defined; test enablers scheduled before features that need them

## Environment
- [ ] CI green on `main`; local commands in `CLAUDE.md` work
- [ ] Throwaway test database/emulators available; no test points at shared systems

## Approval record
- Approved scope: … · Roadmap commit: `<sha>` · By: @… · Date: …
