# <Project> architecture

Status: draft | current (last reviewed YYYY-MM-DD). Standard: [architecture standard](../../.claude/standard/standards/architecture/README.md).

## Context
What the system does, for whom, and the main constraints (budget, region/data residency, regulation, team size, deadlines).

## Compliance scope
SOC 2 categories in scope: Security (always) · Availability: yes/no · Processing Integrity: yes/no · Confidentiality: yes/no · Privacy: yes/no. Other obligations: <data-protection law, payment rules>. Control status: `docs/security/` audits.

## Components
```mermaid
flowchart LR
  user[User browser/app] --> web[Web app]
  web --> api[API service]
  api --> db[(Database)]
  api --> ext[External provider]
```
| Component | Type (deployable/library) | Purpose | Owner | Depends on | Interface |
|---|---|---|---|---|---|
| | | | | | |

## Data
| Store | Owned by | Holds | Personal data? | Backups |
|---|---|---|---|---|
| | | | see [data inventory](../privacy/data-inventory.md) | |

## Interfaces
APIs (link to the contract), events, webhooks, external services.

## Deployment
Environments, hosting, regions, CI/CD and approvals, how secrets reach runtime, rollback. Runbook: `docs/runbooks/deployment.md`.

## Cross-cutting concerns
| Concern | Decision | ADR |
|---|---|---|
| Authentication and authorization | | |
| Error model | | |
| Logging and monitoring | | |
| Configuration and feature flags | | |
| i18n / accessibility | | |

## Decisions
Accepted and proposed ADRs: [docs/adr/](../adr/README.md).

## Pending decisions
| Decision | Issue | Blocks | Needed by |
|---|---|---|---|
| | | | |
