# <Project name> — instructions for Claude Code and every coding agent

<One paragraph: what the product is, for whom, and its current stage (planning / pilot / production).>

This project follows the **AI-Assisted Engineering Standard** v<version> ([`.claude/standard/`](.claude/standard/README.md), mandatory rules auto-loaded from [`.claude/rules/standard/`](.claude/rules/standard/README.md)). This file adds the project's concrete choices. Where this project deviates from a standard MUST, the accepted ADR is named here.

## Non-negotiable rules
1. **The existing architecture is the source of truth.** Read [docs/architecture/README.md](docs/architecture/README.md) and the ADRs in [docs/adr/](docs/adr/README.md) that touch your area before changing anything.
2. **Reuse before you add.** Search for an existing module, helper, component or generated client first.
3. **Stay in scope**: implement only the assigned issue ([workflow](.claude/standard/methodology/implementation-workflow.md)).
4. **Architectural change = ADR first** (status *Proposed*), then wait for approval.
5. **Pending decisions are not yours to make**: see [Pending decisions](docs/architecture/README.md#pending-decisions).
6. **Never** commit secrets, put credentials in client code, point tests at a shared or production database, deploy from a laptop, or bypass CI and reviews.

## People
| Role | Who |
|---|---|
| Project owner (accepts ADRs, risks, roadmap) | @<handle> |
| Security owner | @<handle> |
| Production deployers | @<handle> |
| Privacy contact | <name or "not yet named"> |

## Project rules (`.claude/rules/`)
| Rule file | Applies to |
|---|---|
| <!-- e.g. .claude/rules/api.md --> | <!-- e.g. apps/api/** --> |

## Repository map
| Path | What it is |
|---|---|
| <!-- apps/api --> | <!-- … --> |

## Commands
```bash
# install, format, lint, typecheck, test, build, docs check — exact commands, all of which exist
```

## Deviations from the standard
| Standard rule | Deviation | ADR |
|---|---|---|
| — | — | — |

## Before you finish
Run the commands above, update the docs you made stale, and apply the definition of done ([skill](.claude/skills/definition-of-done/SKILL.md)).
