# Architecture Decision Records (ADR) process

An ADR records one significant decision: its context, the options considered, the choice and its consequences. ADRs are how a project remembers *why*, and how agents are kept from silently re-deciding things. Template: [templates/adr/template.md](../../templates/adr/template.md). Examples: [examples/adr-examples/](../../examples/adr-examples/README.md).

## When an ADR is required
An ADR **MUST** be written (and accepted before implementation) when a change:
- adds or replaces a framework, language, runtime, data store, cache, queue, search engine, external provider (payments, email, SMS, maps, auth, AI model provider) or cloud resource type;
- changes the deployment model, hosting, region, environments or CI/CD authentication;
- changes an API style, versioning scheme, error model, or makes a planned breaking change to a public contract;
- changes authentication, authorization model, session handling, encryption, secret management or audit logging;
- changes package/component boundaries or adds a deployable;
- introduces a cross-cutting pattern (logging, configuration, feature flags, i18n, state management, background jobs);
- deviates from a MUST of this standard (the ADR names the rule);
- is expensive to reverse, or a reasonable engineer would ask "why did we do it this way?" a year later.

An ADR is **not** needed for: choosing between equivalent implementations inside one module, bug fixes, dependency bumps within a major version, or anything already decided by an accepted ADR.

## Location and naming
- **MUST** live in `docs/adr/` as `NNNN-kebab-case-title.md`, `NNNN` a zero-padded sequence (`0001`, `0002`, …). Numbers are never reused or renumbered.
- **MUST** have an index `docs/adr/README.md` listing number, title, status and date.
- The title states the decision, not the problem: `0007-postgres-as-the-system-of-record`, not `0007-database`.
- ADR 0001 in every project is *Record architecture decisions* ([example](../../examples/adr-examples/0001-record-architecture-decisions.md)).

## Lifecycle and status
```mermaid
stateDiagram-v2
  [*] --> Proposed: agent or engineer drafts
  Proposed --> Accepted: human approver accepts
  Proposed --> Rejected: human approver rejects
  Accepted --> Deprecated: no longer relevant
  Accepted --> Superseded: a newer ADR replaces it
```
| Status | Meaning | Who sets it |
|---|---|---|
| Proposed | Draft under discussion; **must not be implemented** | Author (agent or human) |
| Accepted | Binding; implementation may start | Project owner / architecture approver |
| Rejected | Considered and declined; kept for the record | Approver |
| Deprecated | No longer applies, nothing replaces it | Approver |
| Superseded by NNNN | Replaced by a newer ADR | Set when the newer ADR is accepted |

- **MUST NOT** delete ADRs or rewrite the decision of an accepted ADR. Corrections of typos and links are fine; a change of decision is a new ADR.
- **MAY** append a dated "Notes" section to an accepted ADR for clarifications that do not change the decision.

## How agents propose a decision
1. Detect the need (an ADR trigger above, or the architecture-agent/skeptic-agent flags it). Stop implementation work.
2. Gather evidence: current design (files, ADRs), forces and constraints, the issue. Delegate to the specialist that owns the area for facts.
3. Draft the ADR with **Status: Proposed**, at least two real alternatives (usually including "keep the current design"), consequences, affected components, reversibility, validation, and open questions. Use `/adr-new`.
4. Skeptic-agent review; fix blockers.
5. Open a PR containing only the ADR (and index row), labelled `type:architecture` and `decision-needed`, linked from the issue. Escalation labels if relevant (E1–E5).

## Review and approval
- **MUST** be accepted by a named human with authority over the project (the project's `CLAUDE.md` names the approvers). Approval is recorded in the ADR (`Accepted: YYYY-MM-DD by @handle`) and the PR review.
- The reviewer checks [the architecture review checklist](../../checklists/architecture-review.md): problem real and evidenced, alternatives fair, consequences honest, security/data/cost/rollback addressed, affected components complete.
- After acceptance: update the status, the index, the architecture docs and any rules that should now enforce the decision (e.g. a line in the project's `.claude/rules/`), then implement in separate PRs.

## Superseding a decision
1. Write a new ADR that states which ADR it supersedes and why the context changed.
2. When it is accepted, set the old ADR's status to `Superseded by NNNN` and add a link back. Do not edit the old decision text.
3. Update architecture docs and rules; create issues for the migration from the old to the new decision.

## Pending decisions
Decisions that block work but are not yet ready for an ADR are tracked as GitHub issues labelled `decision-needed` and listed in the architecture README under "Pending decisions". Agents **MUST NOT** pre-empt them: they follow the issue and stop when a task depends on the outcome.
