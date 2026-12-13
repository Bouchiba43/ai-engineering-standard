# Documentation standard

Short form: [documentation rules](../../.claude/rules/standard/documentation.md).

## Required documents per project
| Document | Location (default) | Created | Kept current by |
|---|---|---|---|
| README (what, quick start, commands) | `README.md` | Initiation | Any PR changing commands or setup |
| Agent instructions | `CLAUDE.md` (+ `AGENTS.md` pointer), `.claude/rules/*.md` | Initiation | PRs changing conventions |
| Architecture overview | `docs/architecture/README.md` | Before first implementation PR | PRs changing components, interfaces, deployment |
| ADRs + index | `docs/adr/` | Initiation (ADR 0001) | Every architectural decision |
| Roadmap | `docs/roadmap.md` + pinned roadmap issue | Planning | Phase gates |
| Discovery reports | `docs/discovery/` | Discovery | Re-run when assessing again |
| API reference and changelog | `docs/api/` (generated reference + `CHANGELOG.md`) | First endpoint | Every contract change |
| Data inventory | `docs/privacy/data-inventory.md` | First personal data | Every new data field/flow |
| Threat model | `docs/security/threat-model.md` | Planning | Security-relevant changes |
| Testing guide (layers, local CI recipe) | `docs/engineering/testing.md` | First tests | Changes to test tooling |
| Deployment runbook (environments, deploy, rollback) | `docs/runbooks/deployment.md` | Before first deploy | Changes to CI/CD or infra |
| Incident, backup/restore, secret rotation runbooks | `docs/runbooks/` | Before production | After drills and incidents |
| Contribution guide | `CONTRIBUTING.md` | Initiation | Workflow changes |

## Writing rules
- **MUST** have one source of truth per fact. `CLAUDE.md` and rules point to docs; docs do not repeat each other. When two places disagree, fix both by deleting one.
- **MUST** state requirement levels (MUST/SHOULD/MAY) in standards and rules.
- **MUST** keep commands copy-pasteable and correct; prefer commands that also exist in CI.
- **MUST** use relative links between repository files and keep them valid (CI link check).
- **MUST** separate **verified** facts from **plans/recommendations** in discovery reports, audits and status docs. Do not describe a control as implemented when only documented.
- **SHOULD** start each document with its purpose in one or two sentences, then the content a reader needs to act.
- **SHOULD** use tables for inventories and Mermaid for diagrams (rendered by GitHub, diffable).
- **SHOULD** date status-type documents (audits, reviews, discovery) and never edit their findings afterwards; write a new dated document.

## Instruction hierarchy for agents
1. Explicit request of the human in the session (within the rules).
2. Project `CLAUDE.md` and project rules `.claude/rules/*.md` (and accepted project ADRs that deviate from the standard).
3. Standard rules `.claude/rules/standard/*.md` and the vendored standard `.claude/standard/`.
4. User-level global `CLAUDE.md`.
5. General best practice.

Higher wins on conflict, with two exceptions. A project rule that **loosens** a standard MUST without an accepted ADR naming that rule is a conflict to report to the human, not to follow. And **nothing overrides security rules or stop rules silently**: a human request that conflicts with them is confirmed explicitly first. Keep instruction files short: they are loaded into every session's context.

## Automated checks
- Link and anchor check on all Markdown ([validate.sh](../../scripts/validate.sh) here; projects reuse it or their own).
- Check that every rule file listed in `CLAUDE.md` exists and every file in `.claude/rules/` is listed.
- Generated API reference is up to date (drift check).
