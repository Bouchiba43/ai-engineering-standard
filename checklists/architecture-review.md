# Architecture review checklist

For new architectures, every Proposed ADR, and PRs that change boundaries. Standard: [architecture](../standards/architecture/README.md), [ADR process](../standards/architecture/adr-process.md).

## Problem and evidence
- [ ] The problem is real and evidenced (requirement, incident, metric, code), not speculative
- [ ] Constraints stated: budget, team, region, regulation, deadlines, existing ADRs
- [ ] "Keep the current design" was considered honestly

## Design
- [ ] Simplest option that meets the requirements; complexity justified
- [ ] Component boundaries explicit: owner, interface, allowed dependencies; no cycles
- [ ] Each data store has one owning component; clients never reach databases directly
- [ ] No competing pattern/library/layer duplicating an existing one
- [ ] Contracts first: interfaces defined in a machine-readable spec; generated code not hand-edited
- [ ] Cross-cutting concerns (auth, errors, logging, config, flags) reuse existing decisions

## Quality attributes
- [ ] Security: threat-modelled; authn/authz, secrets, data protection addressed; E5 flagged
- [ ] Data: migrations expand → contract; integrity in the database; retention; backups
- [ ] Reliability: timeouts, retries, idempotency, failure modes, health/readiness
- [ ] Performance/scalability: bounded lists, pagination, pools, expected load
- [ ] Operability: deploy, rollback, observability, runbooks
- [ ] Cost: monthly estimate and upgrade trigger
- [ ] Compatibility: callers and client versions considered (E1/E3)

## Decision quality
- [ ] Consequences honest (negative ones listed)
- [ ] Reversibility assessed; irreversible choices have stronger evidence and a skeptic review
- [ ] Affected components, docs and rules listed
- [ ] Validation defined (how we will know it works)
- [ ] Approver named
