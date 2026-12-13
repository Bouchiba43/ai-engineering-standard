# Threat model — <system or feature>

- Date: YYYY-MM-DD · Author: <agent/person> · Reviewed by: @<security owner>
- Scope: <system / feature / issue #>
- Method: assets → actors → entry points and trust boundaries → threats (STRIDE checklist) → mitigations → residual risk. Controls: [catalog](../../.claude/standard/standards/soc2/controls.md).

## Assets
| Asset | Classification (public/internal/confidential/personal/sensitive) | Where it lives |
|---|---|---|

## Actors
Anonymous visitor, signed-in user, other user (IDOR), staff roles, admin, partner/integration, CI pipeline, cloud provider, attacker with a stolen token.

## Data flow and trust boundaries
```mermaid
flowchart LR
  subgraph Internet
    U[User]
  end
  subgraph Platform
    A[API] --> D[(DB)]
  end
  U -- HTTPS + token --> A
  A -- outbound guard --> X[Third party]
```

## Threats
| # | Entry point | STRIDE | Threat | Likelihood | Impact | Mitigation (existing → evidence / planned → issue) | Residual |
|---|---|---|---|---|---|---|---|
| T1 | | S/T/R/I/D/E | | L/M/H | L/M/H | | |

STRIDE prompts: **S**poofing (token forgery, weak sign-in), **T**ampering (client-computed prices, mass assignment), **R**epudiation (missing audit events), **I**nformation disclosure (IDOR, logs, verbose errors, URLs), **D**enial of service (unbounded lists, expensive endpoints, SMS/email cost abuse), **E**levation of privilege (role from client claims, missing checks on staff routes).

## Decisions and accepted risks
| Risk | Accepted by | Date | Review date |
|---|---|---|---|
