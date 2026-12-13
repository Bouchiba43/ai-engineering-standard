# Architecture standard

How architecture is established, documented and protected from accidental drift. Short form: [architecture rules](../../.claude/rules/standard/architecture.md). Decision records: [adr-process.md](adr-process.md).

## Principles
1. **The existing architecture is the source of truth.** Code, accepted ADRs and the architecture docs describe the system; agents conform to them. Changing them is a decision, not a side effect.
2. **Simplest design that meets the stated requirements.** Start with a modular monolith and one relational database unless requirements (scale, isolation, team topology, compliance) justify more; record the justification in an ADR.
3. **Explicit boundaries.** Each component has an owner, a public interface and a list of what it may depend on.
4. **Decisions have owners.** Humans accept architectural decisions; agents investigate and propose.
5. **Reversibility first.** Prefer decisions that are cheap to undo; for irreversible ones (data store, public API style, identity provider), require stronger evidence and a skeptic review.

## Required architecture documentation (per project)
**MUST** exist from the first implementation PR, in `docs/architecture/` ([template](../../templates/project/architecture-README.md)):
| Section | Content |
|---|---|
| Context | What the system does, for whom, main constraints (budget, region, regulation, team size) |
| Components | Each deployable and shared library: purpose, owner, interfaces, dependencies (table + Mermaid diagram) |
| Data | Data stores, which component owns which data, personal data summary (link to data inventory) |
| Interfaces | APIs, events, external services, with links to contracts |
| Deployment | Environments, hosting, CI/CD, how secrets reach runtime |
| Cross-cutting | Auth, error model, logging, configuration, feature flags, i18n — each pointing at its ADR |
| Decisions | Index of ADRs (accepted, proposed, superseded) and **pending decisions** with their issues |

## Component boundaries
- **MUST** classify components: *deployables* (apps, services, functions, jobs) and *libraries*. Deployables depend on libraries; libraries never depend on deployables; no dependency cycles.
- **MUST** give each data store exactly one owning backend component. Frontends and mobile apps never talk to a database directly.
- **MUST** share contracts, not internals: other components use the owner's API, generated client or published events.
- **SHOULD** enforce boundaries automatically (workspace dependency rules, lint import rules, architecture tests).
- **MUST** add a new shared library only when it has two or more consumers; record why in the PR.

## Where code belongs (default layering)
| Layer | Contains | Must not |
|---|---|---|
| Transport (routes, controllers, CLI, UI event handlers) | Parse input with the generated/declared schema, call application logic, map results to responses | Contain business rules or SQL |
| Application/domain modules | Business rules, state transitions, calculations, orchestration of persistence and integrations | Depend on the transport framework |
| Persistence and integrations | Database access, external APIs (with timeouts, retries, outbound URL guard) | Make business decisions |
| Cross-cutting middleware | Auth, request ids, logging, rate limiting, error mapping | Be duplicated per route |

Projects adapt the names to their stack in their own rules, but keep the separation.

## What agents may not decide alone
New framework, language, runtime, data store, cache, queue, external provider, cloud resource or region; API style or versioning scheme; authentication/authorization model; deployment model; package boundaries; cross-cutting patterns (error model, logging, configuration, flags). Each requires an ADR with status *Proposed* and human acceptance ([ADR process](adr-process.md)).

## Architecture review
Use [the architecture review checklist](../../checklists/architecture-review.md) for new projects, for every *Proposed* ADR, and for PRs that touch boundaries. The [architecture-agent](../../.claude/agents/architecture-agent.md) performs the investigation; the [skeptic-agent](../../.claude/agents/skeptic-agent.md) challenges it.
