# Implementation workflow

From an approved issue to a merged PR. Command: `/implement-issue <n>`. Short form: [workflow rules](../.claude/rules/standard/workflow.md).

## Preconditions (stop if any is false)
- The issue belongs to an approved phase (or was approved individually) and is *Ready*.
- All "Blocked by" issues are closed; no pending decision applies.
- It is not assigned to someone else (or you agreed in the issue).
- Escalation labels (E1–E5) have a recorded human approval of the approach.

## Steps
1. **Read** the issue fully: context, scope, out of scope, acceptance criteria, dependencies, validation commands, rollback notes, comments.
2. **Orient**: project `CLAUDE.md`, rules for the paths you will touch, architecture doc, relevant ADRs. Search for existing modules, helpers, schemas and components (`grep -rn`, architecture "where code belongs").
3. **Plan** (comment on the issue for anything beyond a trivial fix):
   ```markdown
   **Plan**
   - Files: …
   - Reuse: …
   - Tests: …
   - Risks / rollback: …
   - Architectural impact: none | needs ADR (stop)
   ```
4. **Coordinate hot spots**: if you touch the API contract, schema/migrations, route registry, CI workflows or IaC, check open PRs on the same paths (`gh pr list --search "<path>"`).
5. **Branch**: `git switch main && git pull --ff-only && git switch -c feat/<n>-<slug>`.
6. **Implement only the scope.** Prefer tests first for logic and bug fixes. Change contracts/schemas at their source and regenerate. New out-of-scope findings → new issues (`gh issue create`), linked.
7. **Review your own diff with specialists** when it touches their areas: security-agent (auth, input, secrets, logging, IAM, CI), data-agent (migrations), api-surface-agent (contracts), ui-agent (UI). Fix findings.
8. **Verify**: issue validation commands + full project checks. Paste real outputs (summaries) into the PR.
9. **Document**: update stale docs in the same PR; API changelog; data inventory; ADR status if an approved ADR is implemented.
10. **Definition of done**: run the [definition-of-done skill](../.claude/skills/definition-of-done/SKILL.md).
11. **PR**: push, open with the template, `Closes #n`, labels, request the required reviews. Watch CI and fix failures.
12. **Merge** only according to the project's merge policy (human approval for escalations; never red CI).
13. **After merge**: the issue closes via `Closes #n`; confirm evidence is in the PR; tell the deployer what needs releasing (merging does not have to mean deploying).

## Parallel sessions
- One issue per session/worktree (`git worktree add ../proj-<n> -b feat/<n>-<slug>`).
- Rebase on `main` before review; regenerate generated code and migrations after rebasing; never renumber a merged migration.
- If your issue needs another issue's unfinished work, stop and link it as a blocker; do not implement the blocker yourself.

## When things go wrong
| Situation | Action |
|---|---|
| The design can't support the task | Stop; explain with evidence; `/adr-new`; wait for approval |
| Acceptance criteria are ambiguous or wrong | Ask in the issue; don't guess |
| A test fails for reasons outside your scope | Open an issue with evidence; don't disable the test |
| You discover a security problem | Stop; report privately to the human; label `security`; don't disclose details in a public issue |
| CI is red on `main` | Don't merge anything else; open/raise a P0 issue |
