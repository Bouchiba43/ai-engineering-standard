# SOC 2 engineering and compliance standard

## What this is — and is not
- It is a catalog of **engineering controls** that support the AICPA Trust Services Criteria (TSC, 2017 criteria with revised points of focus, 2022) used in SOC 2 examinations, with the practices, validation and evidence an engineering team needs.
- It is **not** a SOC 2 report, certification, or a guarantee of compliance. A SOC 2 report is an attestation issued by an independent CPA firm after examining a service organization's description and controls (Type I: design at a point in time; Type II: operating effectiveness over a period, typically 3–12 months). Many required controls are organizational (governance, HR, vendor management, risk assessment) and cannot be satisfied by code.
- Never write "SOC 2 compliant" or "SOC 2 certified" about a project because it follows this catalog. Write "implements the engineering controls of the AI Engineering Standard, mapped to SOC 2 TSC" and state the gaps.

## Origin
The reference project this standard was extracted from had **no SOC 2 documentation or control mapping**; it had a security baseline reviewed against OWASP ASVS level 1, security rules for agents, audit logging, incident, backup and secret-rotation runbooks, and CI security automation ([provenance](../../docs/provenance.md#security-and-compliance)). This catalog is built from those verified practices plus the TSC, and marks clearly what each project must add.

## Trust Services Criteria in scope
| Category | Required in a SOC 2 report? | Applies to a project when |
|---|---|---|
| **Security** (Common Criteria CC1–CC9) | Always | Always |
| **Availability** (A1) | Optional | Customers depend on uptime (SLA, operations-critical service) |
| **Processing Integrity** (PI1) | Optional | The system processes transactions whose completeness and accuracy matter (payments, orders, billing, data pipelines) |
| **Confidentiality** (C1) | Optional | The system holds information designated confidential (customer business data, contracts, IP) |
| **Privacy** (P1–P8) | Optional | The system collects or processes personal information |

A project selects its categories in its architecture README (*Compliance scope*) and the controls follow from that choice.

## Control classes
Every control in [controls.md](controls.md) has one class:
| Class | Meaning | Who satisfies it |
|---|---|---|
| **B — Baseline engineering** | Required for every project adopting this standard, whatever the architecture | Engineering, enforced by rules, CI and reviews |
| **C — Conditional** | Required only when the architecture has the trigger (personal data, payments, multi-tenant, mobile app, AI features, Availability/PI/C/P in scope…) | Engineering, once the trigger is recorded |
| **O — Organizational** | A policy or process that needs a named human owner (governance, HR, vendors, risk, legal) | Management / named owner; engineering provides inputs and evidence |

## Roles
| Role | Responsibilities | In a one-person project |
|---|---|---|
| **Project owner** | Accepts ADRs, risks and exceptions; approves production releases; owns O-class controls | You |
| **Security owner** | Maintains the threat model, reviews E5 changes, runs access reviews, leads incidents | You (state the lack of segregation of duties as a known limitation) |
| **Platform/DevOps owner** | CI/CD, environments, IAM, backups, monitoring | You |
| **Developers and agents** | Follow the rules; produce evidence in PRs | You + agents |
| **Privacy contact** | Data inventory, notices, data-subject requests, breach notification | Must be named before launch |

Segregation of duties is expected by auditors (author ≠ approver for production changes). A solo project cannot meet it fully; document the compensating controls (automated checks, agent review, deploy logs, after-the-fact review) as an accepted risk.

## How to apply it in a project
1. In discovery, choose the TSC categories in scope and record them.
2. Run `/security-audit` to produce the control table with statuses **Implemented (verified)**, **Partial**, **Documented only**, **Missing**, **N/A** — documentation alone never counts as implemented.
3. Turn every *Partial/Missing* B and applicable C control into an issue (label `security`, `type:security`).
4. Assign a named owner to every O control, or record it as *not owned* (a gap).
5. Collect evidence continuously ([evidence.md](evidence.md)); re-run the audit before each phase gate and at least quarterly.
6. Before engaging an auditor, run a readiness assessment with them; expect organizational policies, HR and vendor controls to need work beyond this catalog.

## Files
- [controls.md](controls.md) — the control catalog (objective, practices, implementation, validation, evidence, owner, automation).
- [evidence.md](evidence.md) — what to retain, where, for how long, and how to collect it automatically.
