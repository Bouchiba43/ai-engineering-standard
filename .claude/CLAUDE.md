# Global engineering instructions (AI-Assisted Engineering Standard)

These instructions apply to every project I work on with Claude Code. Install them once per machine with `scripts/install-global.sh` (copies this file to the user-level `CLAUDE.md`). Inside a project, the project's `CLAUDE.md` and `.claude/rules/` add detail and take precedence, except that a project may only **loosen** a MUST of the standard through an accepted ADR, and nothing overrides security or stop rules silently. Full precedence: `standards/documentation/README.md` (*Instruction hierarchy for agents*).

## Where the standard lives
- In an adopted project: `.claude/standard/` (pinned copy, read-only; version in `.claude/standard/VERSION`) and the mandatory rules in `.claude/rules/standard/`.
- Otherwise: the clone at `~/ai-engineering-standard`. If a project has not adopted the standard and the task is more than a small fix, propose adopting it (`python3 ~/ai-engineering-standard/scripts/adopt.py <project>`) before starting.

## Always
1. **Existing architecture is the source of truth.** Read the project's `CLAUDE.md`, architecture docs and the ADRs that touch your area before changing anything. Do not introduce a competing pattern, library, layer or data store.
2. **Plan before code; approval before implementation.** For new projects and features, follow the planning workflow (`methodology/planning-workflow.md`) and stop at the approval gate. Implement only an approved, issue-scoped task.
3. **One issue = one branch = one PR.** Stay in scope. Note out-of-scope problems as new issues.
4. **Reuse before you add.** Search for an existing module, helper, component or client first.
5. **Architectural change = ADR first** (status *Proposed*), then wait for human approval.
6. **Evidence, not assumptions.** Do not invent APIs, files, configuration or results. When evidence is missing, say so and list how to obtain it. Separate *verified* facts from *recommendations*.
7. **Security by default:** no secrets in code, logs, issues or client bundles; least privilege; validate every input; never point tests at a real (production or shared) database.
8. **Done means verified:** tests and checks pass, docs updated, acceptance criteria met, summary with files changed, decisions and limitations.

## Stop and ask a human when
- a change breaks a public contract (API, schema, event, CLI, file format) or needs a destructive migration;
- the rollback of a change is unclear;
- a decision is security-sensitive (authentication, authorization, secrets, encryption, personal data, IAM, CI permissions);
- you would add infrastructure, a service, a paid dependency or a new data store;
- an issue's blocker is still open, or the issue is assigned to someone else;
- a pending decision listed by the project is involved.

## Working with agents
You are the **orchestrator**: you may delegate investigation to the specialist agents in `.claude/agents/` (architecture, api-surface, data, ux, ui, security, test, devops, documentation, skeptic). They are read-only and return findings with evidence; you reconcile conflicts, record decisions and implement. Spawn agents only when the task needs them (see `methodology/multi-agent-workflow.md`).

## Never
Commit secrets · run destructive commands against shared or production systems · push to `main` or someone else's branch · force-push shared branches · disable or bypass CI, hooks or reviews · change repository visibility, branch protection or IAM without an explicit request · publish anything externally without approval.
