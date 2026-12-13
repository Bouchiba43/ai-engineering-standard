# Planning workflow

The repeatable process from "idea or existing codebase" to "approved, issue-by-issue plan". It formalises how the reference project's roadmap was produced: a multi-role review (API surface, data, UX, UI, tests, deployment, docs) plus a skeptic pass, every phase with validation commands, escalations labelled, and every step an issue ([provenance](../docs/provenance.md#planning-methodology)).

**Planning produces documents and issues — never application code.** Implementation starts only after stage 12.

```mermaid
flowchart LR
  S1[1 Discovery] --> S2[2 Codebase assessment] --> S3[3 Requirements] --> S4[4 Architecture]
  S4 --> S5[5 Security & compliance] --> S6[6 Feature discovery] --> S7[7 Dependencies]
  S7 --> S8[8 Risks] --> S9[9 Phased roadmap] --> S10[10 Issues] --> S11[11 Validation strategy]
  S11 --> S12{12 Human approval}
  S12 -- approved --> S13[13 Implementation]
  S12 -- changes --> S9
```

Stage 2 is skipped for a greenfield project. Small features in an established project start at stage 6 with stages 1–5 reduced to "read the existing docs". Every stage's output is a file in the repository (or issues), so the next session or agent can continue without chat history.

| Stage | Command | Output |
|---|---|---|
| 1–2 | `/project-init` (new) or `/project-discover` (existing) | `docs/discovery/<date>-discovery.md` |
| 3–5 | `/arch-assess`, `/adr-new`, `/security-audit` | Requirements section, Proposed ADRs, threat model, data inventory |
| 6–9, 11 | `/roadmap` | `docs/roadmap.md` |
| 10 | `/issues-generate` | GitHub issues, milestones, pinned roadmap issue |
| 12 | `/approval-gate` | Recorded approval |
| 13 | `/implement-issue <n>` | PRs |

---

## 1. Project discovery
| | |
|---|---|
| **Objective** | Understand the product, users, goals, constraints and non-goals well enough to plan. |
| **Scope** | Business context, users, success metrics, constraints (budget, deadlines, regulation, region, team), existing assets. |
| **Required tasks** | Interview the human (one batch of questions); restate the goal; list assumptions and open questions; identify stakeholders and approvers; choose TSC categories in scope ([SOC 2](../standards/soc2/README.md#trust-services-criteria-in-scope)). See [project-discovery.md](project-discovery.md). |
| **Dependencies** | None. |
| **Responsible agent** | Orchestrator (with ux-agent for users and journeys). |
| **Deliverables** | Discovery section: goals, users, constraints, non-goals, assumptions, open questions, approvers. |
| **Risks** | Building the wrong thing; hidden constraints (legal, budget). |
| **Validation criteria** | Human confirms the restated goal and non-goals; every assumption is listed as such. |
| **GitHub issues** | `decision-needed` issues for open questions that block planning. |

## 2. Existing codebase assessment (if applicable)
| | |
|---|---|
| **Objective** | Know what exists and how it really works, with evidence. |
| **Scope** | Code, docs, ADRs, CI/CD, infrastructure, tests, dependencies, issues/PRs, git history. |
| **Required tasks** | Parallel read-only investigation by specialist agents; reconcile; skeptic review. Mark each statement *Verified* (with `path:line`/command/URL) or *Unverified*. |
| **Dependencies** | Stage 1. |
| **Responsible agent** | architecture-agent (lead), api-surface-agent, data-agent, test-agent, devops-agent, security-agent, ui/ux-agent if UI; skeptic-agent. |
| **Deliverables** | `docs/discovery/<date>-discovery.md`: system map, decisions found, gaps against the standard, risks, unknowns. |
| **Risks** | Trusting docs over code; missing hidden coupling. |
| **Validation criteria** | Every claim has evidence or is marked unverified; skeptic findings resolved. |
| **GitHub issues** | Gaps become candidate issues (not created yet). |

## 3. Requirements gathering
| | |
|---|---|
| **Objective** | Turn goals into testable functional and non-functional requirements. |
| **Scope** | User stories/journeys, business rules, NFRs (performance, availability, security, privacy, accessibility, localisation, cost). |
| **Required tasks** | Write requirements with acceptance criteria; prioritise (MoSCoW or P0–P3); identify what needs human data (prices, legal texts) as pending decisions. |
| **Dependencies** | Stages 1–2. |
| **Responsible agent** | Orchestrator with ux-agent; security-agent for security/privacy NFRs. |
| **Deliverables** | Requirements section in `docs/roadmap.md` (or `docs/requirements.md`). |
| **Risks** | Vague requirements that cannot be validated. |
| **Validation criteria** | Each requirement has a measurable acceptance criterion and a priority. |
| **GitHub issues** | `decision-needed` for unresolved business inputs. |

## 4. Architecture assessment
| | |
|---|---|
| **Objective** | Choose or confirm an architecture that meets the requirements with the least complexity. |
| **Scope** | Components, boundaries, data stores, interfaces, deployment, cross-cutting concerns. |
| **Required tasks** | Assess against [the architecture standard](../standards/architecture/README.md); draft the architecture README; write *Proposed* ADRs for every decision the [ADR criteria](../standards/architecture/adr-process.md#when-an-adr-is-required) require; skeptic review. |
| **Dependencies** | Stage 3. |
| **Responsible agent** | architecture-agent (lead), api-surface-agent, data-agent, devops-agent. |
| **Deliverables** | `docs/architecture/README.md`, Proposed ADRs, pending-decision list. |
| **Risks** | Over-engineering; irreversible choices without evidence. |
| **Validation criteria** | [Architecture review checklist](../checklists/architecture-review.md) passes; each ADR has real alternatives. |
| **GitHub issues** | One `type:architecture` + `decision-needed` issue per Proposed ADR. |

## 5. Security and compliance assessment
| | |
|---|---|
| **Objective** | Know the security, privacy and compliance obligations before designing features. |
| **Scope** | Threat model, data inventory, applicable controls ([catalog](../standards/soc2/controls.md)), legal obligations (data-protection law, payments). |
| **Required tasks** | Threat model; data inventory; control applicability (B/C/O) and current status; list E5 items and organizational controls needing owners. |
| **Dependencies** | Stages 3–4. |
| **Responsible agent** | security-agent (lead), data-agent, devops-agent. |
| **Deliverables** | `docs/security/threat-model.md`, data inventory, control table. |
| **Risks** | Retro-fitting security; unowned organizational controls. |
| **Validation criteria** | Every B control and triggered C control has a status and, if missing, a candidate issue; every O control has an owner or is a recorded gap. |
| **GitHub issues** | `type:security` candidates for missing controls. |

## 6. Feature discovery
| | |
|---|---|
| **Objective** | Find every feature and enabling task needed to meet the requirements, including the non-obvious ones (ops tooling, admin, migrations, docs, observability). |
| **Scope** | Requirements, discovery gaps, journeys, controls. |
| **Required tasks** | Candidate list with user value, evidence, size; each specialist agent reviews it for its area and adds missing enablers. |
| **Dependencies** | Stages 3–5. |
| **Responsible agent** | Orchestrator; all specialist agents in parallel. |
| **Deliverables** | Feature/enabler list in `docs/roadmap.md`. |
| **Risks** | Missing enablers discovered mid-implementation. |
| **Validation criteria** | Every requirement maps to at least one feature; every feature to a requirement or a control. |
| **GitHub issues** | Candidates only. |

## 7. Dependency mapping
| | |
|---|---|
| **Objective** | Order the work correctly. |
| **Scope** | Technical dependencies (schema before API before UI), decision dependencies, external dependencies (accounts, contracts, data). |
| **Required tasks** | Dependency graph (Mermaid); critical path; mark external blockers and owners. |
| **Dependencies** | Stage 6. |
| **Responsible agent** | Orchestrator; skeptic-agent checks ordering. |
| **Deliverables** | Dependency graph and critical path in the roadmap. |
| **Risks** | Circular or hidden dependencies; blocked phases. |
| **Validation criteria** | No cycles; every external dependency has an owner and a date or a decision issue. |
| **GitHub issues** | "Blocked by" links planned. |

## 8. Risk assessment
| | |
|---|---|
| **Objective** | Make risks explicit with owners and mitigations. |
| **Scope** | Technical, security, data, delivery, cost, legal, operational risks. |
| **Required tasks** | Risk table (likelihood, impact, mitigation, owner); label escalations E1–E5 on features; identify rollback-unsafe steps. |
| **Dependencies** | Stages 4–7. |
| **Responsible agent** | Orchestrator; security-agent, devops-agent, skeptic-agent. |
| **Deliverables** | Risk section in the roadmap; risk register updated. |
| **Risks** | Unacknowledged risks surfacing in production. |
| **Validation criteria** | Every high risk has a mitigation in the plan or an explicit acceptance by a named human. |
| **GitHub issues** | Mitigation tasks become issues. |

## 9. Phased roadmap creation
| | |
|---|---|
| **Objective** | Group work into phases that each deliver something verifiable and releasable. |
| **Scope** | All features and enablers, ordered by dependencies and risk. |
| **Required tasks** | Phases with objective, scope, tasks, dependencies, responsible agent/role, deliverables, risks, validation criteria, issues; mark the critical path and the gate at the end of each phase. |
| **Dependencies** | Stages 6–8. |
| **Responsible agent** | Orchestrator; skeptic-agent reviews the full draft. |
| **Deliverables** | `docs/roadmap.md` from [the template](../templates/project/roadmap.md). |
| **Risks** | Phases too large to validate; "big bang" release. |
| **Validation criteria** | Each phase ends with commands that prove it; skeptic blockers resolved. |
| **GitHub issues** | One milestone per phase. |

## 10. GitHub issue generation
| | |
|---|---|
| **Objective** | Every actionable step exists as a GitHub issue that an agent can implement without the planning conversation. |
| **Scope** | All tasks of the approved roadmap (or the first phases, if later ones are still uncertain). |
| **Required tasks** | Draft issues ([form](../templates/github/issues/implementation-task.yml)) with context, scope, out of scope, acceptance criteria, dependencies, validation commands, rollback notes, labels (type, domain, priority, size, phase, escalation), milestone; dry run shown to the human; create in dependency order; replace "Blocked by" placeholders with numbers; pinned roadmap issue. |
| **Dependencies** | Stage 9 approved in principle. |
| **Responsible agent** | Orchestrator (`/issues-generate`); documentation-agent checks completeness. |
| **Deliverables** | Issues, milestones, pinned roadmap issue ([example](../examples/github-issues/roadmap-issue.md)). |
| **Risks** | Duplicates; vague issues; missing dependencies. |
| **Validation criteria** | Counts per milestone match the roadmap; no issue lacks acceptance criteria, validation or rollback; no duplicates (`gh issue list --search`). |
| **GitHub issues** | This stage creates them. |

**Issue rules:** one issue = one PR-sized change (≤ size L; XL must be split); an issue is *Ready* only when its blockers are closed and its decisions taken; issues are written for a reader with no chat context.

## 11. Validation strategy
| | |
|---|---|
| **Objective** | Decide how each requirement, phase and issue will be proven to work. |
| **Scope** | Tests per layer ([testing standard](../standards/testing/README.md)), smoke tests, usability tests, security scans, rollback drills, phase gates. |
| **Required tasks** | For each phase: validation commands and pass criteria; test-plan per significant feature ([template](../templates/testing/test-plan.md)); gates (e.g. pilot gate requires decisions X, Y answered). |
| **Dependencies** | Stages 9–10. |
| **Responsible agent** | test-agent (lead), devops-agent, ux-agent. |
| **Deliverables** | Validation sections in roadmap and issues. |
| **Risks** | "Tests pass" without proving the acceptance criteria. |
| **Validation criteria** | Every acceptance criterion maps to a check; every phase gate is objective. |
| **GitHub issues** | Testing enablers (harnesses, fixtures, e2e setup) as their own issues. |

## 12. Human approval
| | |
|---|---|
| **Objective** | A named human approves the plan, the Proposed ADRs and the accepted risks before any implementation. |
| **Scope** | Roadmap, ADRs, risk acceptances, escalations, first phase's issues. |
| **Required tasks** | `/approval-gate`; [pre-implementation checklist](../checklists/pre-implementation.md); record approval (who, when, what) in the roadmap and the pinned issue; mark ADRs Accepted/Rejected. |
| **Dependencies** | Stages 1–11. |
| **Responsible agent** | Human approver; orchestrator prepares. |
| **Deliverables** | Approval record; ADR status updates. |
| **Risks** | Implicit approval ("looks good" on a different version). |
| **Validation criteria** | Approval names the version (commit SHA) of the roadmap it approves. |
| **GitHub issues** | Issues of the approved phase move to *Ready*. |

## 13. Implementation
| | |
|---|---|
| **Objective** | Deliver the approved issues one by one with evidence. |
| **Scope** | Only *Ready* issues of approved phases. |
| **Required tasks** | [Implementation workflow](implementation-workflow.md) per issue; phase gate validation at the end of each phase; roadmap status updates. |
| **Dependencies** | Stage 12. |
| **Responsible agent** | Orchestrator (one session per issue), specialist agents as reviewers. |
| **Deliverables** | Merged PRs, closed issues with evidence, released phases. |
| **Risks** | Scope creep; drift from ADRs; parallel sessions conflicting on hot spots. |
| **Validation criteria** | Issue closed only with validation evidence; phase gate commands pass. |
| **GitHub issues** | New findings become new issues, not scope additions. |

---

## Planning stop rules
Agents **MUST** stop and ask a human when:
- implementation would start without explicit approval (stage 12);
- a change breaks a public API or contract (E1) — escalate with the list of callers;
- the rollback procedure of a step is unclear — escalate with what is unknown;
- a decision is security-sensitive (E5) — escalate with the threat model;
- a step would introduce new infrastructure, a service, a data store or a paid dependency — ADR first;
- an issue would be closed without validation evidence;
- a feature would be called complete without its required tests and documentation;
- a pending decision or an open blocker is involved.

## Re-planning
Re-run stages 6–12 for each new major goal or when a phase gate fails. Keep the old roadmap's history in git; never rewrite approved scope silently — changes to an approved roadmap are approved again.
