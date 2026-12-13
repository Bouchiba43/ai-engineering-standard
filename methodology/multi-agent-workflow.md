# Multi-agent workflow

How the orchestrator (the main Claude Code session) and ten specialist agents work together without making conflicting decisions. Agent definitions: [`.claude/agents/`](../.claude/agents/architecture-agent.md).

## Design in one paragraph
One **orchestrator** owns the task, the plan, every decision proposal and every file change. **Specialist agents are read-only advisers**: they investigate one area in their own context window and return a structured report with evidence. Because only the orchestrator writes, and only humans accept decisions, two agents can disagree but can never both act on their disagreement. (This mirrors the reference project, where planning used multi-role reviews plus a skeptic pass and its one custom agent was a read-only reviewer — see [provenance](../docs/provenance.md#claude-code-configuration). Recorded as [ADR 0003](../docs/adr/0003-read-only-specialists-single-writer.md).)

## Roles
| Agent | Owns | Typical questions | Must escalate |
|---|---|---|---|
| **Orchestrator** (main session) | The task, plan, delegation, reconciliation, file changes, PRs, ADR drafts | — | Everything in the stop rules |
| [architecture-agent](../.claude/agents/architecture-agent.md) | Components, boundaries, technical decisions, ADR options | Does this fit? Is an ADR needed? What depends on what? | New infra, pattern or boundary change |
| [api-surface-agent](../.claude/agents/api-surface-agent.md) | Public interfaces and their callers | Is this breaking? Who calls this? Is the contract in sync? | E1 |
| [data-agent](../.claude/agents/data-agent.md) | Schema, migrations, integrity, retention, backups | Is this migration safe to roll back? Is the data in the inventory? | E4, personal data |
| [ux-agent](../.claude/agents/ux-agent.md) | User journeys, usability, accessibility | Can users do X? Where do they fail? | Untested assumptions about users |
| [ui-agent](../.claude/agents/ui-agent.md) | Frontend code, design system, i18n, performance | Does it reuse components/tokens? Are states handled? | New UI library or pattern |
| [security-agent](../.claude/agents/security-agent.md) | Threats, vulnerabilities, SOC 2 engineering controls | What can go wrong? Is the control implemented? | E5 |
| [test-agent](../.claude/agents/test-agent.md) | Test strategy, gaps, validation commands | What proves this works? What is untested? | Tests touching shared systems |
| [devops-agent](../.claude/agents/devops-agent.md) | CI/CD, infra, environments, observability, rollback | How is it deployed and undone? What alerts? | New infra, IAM (E5), cost |
| [documentation-agent](../.claude/agents/documentation-agent.md) | Accuracy of docs and instructions | What is stale? Are commands real? | Contradictions between docs |
| [skeptic-agent](../.claude/agents/skeptic-agent.md) | Independent challenge | What is assumed, missing, contradictory, unproven? | Blockers before approval |

## Orchestrator responsibilities
1. Understand the task and the stage of the [planning workflow](planning-workflow.md) or [implementation workflow](implementation-workflow.md) it belongs to.
2. Decide whether delegation is worth it (below). Write each brief.
3. Run independent agents **in parallel**; run dependent ones in sequence.
4. Reconcile reports: merge findings, resolve conflicts (below), discard unsupported claims.
5. Produce the deliverable (document, issue drafts, code) and record decisions (ADR drafts, decision issues).
6. Run the skeptic-agent on significant deliverables (plans, roadmaps, ADRs, audits, large diffs) **last**, on the merged result.
7. Present to the human with evidence, open questions and a recommendation; respect the approval gates.

## Delegation rules
- **Delegate** when the investigation is broad (many files), needs a specialist lens, or would flood the main context with file dumps. Typical: discovery, roadmap reviews, audits, reviews of large or sensitive diffs.
- **Don't delegate** a small, local question you can answer by reading two files; agents start with no context and cost time and tokens.
- **Only delegate within an agent's area.** If a question spans areas, split it.
- Agents **do not delegate further** (subagents cannot spawn subagents in Claude Code); the orchestrator coordinates.
- Use the minimum set: a backend-only change does not need ux/ui agents.

## Brief format (orchestrator → agent)
```text
Objective: <what decision or deliverable this feeds>
Scope: <paths, issue #, diff range, phase>
Known: <facts already verified, with evidence; ADRs that apply>
Questions: <numbered, specific>
Out of scope: <what not to investigate>
Time box: <e.g. "answer within ~30 tool calls">
Return: the standard agent report.
```

## Agent report format
Every specialist returns exactly these sections:
```markdown
## Summary
2–5 sentences: the answer to the objective.

## Findings
| # | Finding | Evidence | Severity | Confidence |
|---|---|---|---|---|
| 1 | … | `path/to/file.ts:42`, `command → output`, URL | blocker/major/minor/info | verified/likely/unverified |

## Unknowns
What could not be verified, and how to find out (command, person, document).

## Recommendations
- MUST: …
- SHOULD: …

## Proposed issues
Title — one-line scope — labels — blocked by.

## Decisions needed from a human
Question — options — the agent's recommendation — why.
```

## Context-sharing conventions
- **Files are the shared memory.** Briefs reference files (`docs/discovery/…`, `docs/roadmap.md`, ADRs, issue numbers), not chat history. Agents read them directly.
- Write intermediate results to the repository (discovery report, roadmap draft) before delegating the next round, so agents and later sessions see the same state.
- Keep briefs and reports concise; the orchestrator's context is the bottleneck.
- Never paste secrets or personal data into briefs.

## Evidence requirements
- A finding is **verified** only with a pointer the orchestrator can check: `path:line`, a command and its output, a URL (CI run, issue, PR), or a quoted document section.
- "The docs say X" is evidence that docs say X, not that X is implemented.
- Agents **MUST NOT** invent file names, APIs, configuration values, test results or versions. Missing evidence is reported as an unknown.
- The orchestrator spot-checks at least the blocker and major findings before acting on them.

## Conflict resolution
When agents disagree (e.g. data-agent wants a new table, api-surface-agent says reuse an existing resource):
1. **Accepted ADRs win.** If one position contradicts an accepted ADR, it loses unless it argues for superseding the ADR (→ new Proposed ADR).
2. **Security and data-integrity constraints win** over convenience, unless the human accepts the risk in writing.
3. **Evidence beats opinion**: the position with verified evidence wins over the unverified one.
4. **Simplicity and reversibility** break remaining ties.
5. If still unresolved, the orchestrator **does not pick silently**: it presents both options with consequences to the human as a decision (issue labelled `decision-needed`, or a Proposed ADR).

## Approval boundaries
| Action | Agent | Orchestrator | Human |
|---|---|---|---|
| Read code, docs, issues, CI results | ✅ | ✅ | |
| Run read-only checks and tests on throwaway resources | ✅ | ✅ | |
| Write files on a feature branch, open PRs | ❌ | ✅ (approved issue only) | |
| Create issues/labels/milestones | ❌ | ✅ after the human's "go" on the dry run | approves |
| Draft ADRs (Proposed) | options only | ✅ | |
| Accept/reject ADRs, risks, escalations E1–E5 | ❌ | ❌ | ✅ |
| Merge PRs | ❌ | only where the project's rules allow it | ✅ |
| Deploy, change cloud/IAM/repository settings, rotate secrets | ❌ | ❌ (unless explicitly asked for that action) | ✅ |

## Preventing conflicting architectural decisions
- Agents are read-only and cannot change files ([agent tools](../.claude/agents/architecture-agent.md) are Read, Grep, Glob, Bash for reading).
- Every architectural choice goes through a Proposed ADR, and only humans accept ADRs.
- Agents must check the ADR index first and report, not act, when they disagree with an accepted ADR.
- Parallel implementation sessions take different issues; hot spots (API contract, schema/migrations, route registry, CI workflows, IaC) are coordinated in the issue before work starts (`gh pr list --search "<path>"`).
- The skeptic-agent explicitly checks plans and diffs for contradictions with ADRs and other open work.

## Example: roadmap review round
```text
Orchestrator: writes docs/roadmap.md draft (features, phases).
Parallel: api-surface, data, ux, ui, security, test, devops, documentation agents
          each with "review the draft for your area; return impacts, prerequisites, risks".
Orchestrator: merges reports → updates draft (new enabler issues, reordered phases, E-labels).
Skeptic: reviews the updated draft → 2 blockers (missing rollback for migration X; validation of phase 2 proves nothing about Y).
Orchestrator: fixes blockers, lists changes, runs /approval-gate.
Human: approves (records SHA) → /issues-generate.
```
