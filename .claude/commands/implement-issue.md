---
description: Implement one approved GitHub issue end to end (plan, branch, code, tests, docs, PR) following the implementation workflow.
argument-hint: <issue number>
---
# Implement an issue

Issue: #$ARGUMENTS

Follow [the implementation workflow](../../methodology/implementation-workflow.md) exactly (links are relative to this file).

1. `gh issue view $ARGUMENTS --comments`. Stop if: not approved, a blocker is open, assigned to someone else, or it carries an escalation label without a recorded approval.
2. Read the project `CLAUDE.md`, rules, the architecture docs and ADRs for the area; search the code for what already exists.
3. Post a short plan (files, reused modules, tests, risks, architectural impact) as an issue comment. If the plan needs an architectural change, stop and use `/adr-new`.
4. `git switch main && git pull --ff-only && git switch -c feat/$ARGUMENTS-<slug>` (or `fix/`).
5. Implement only the scope, tests first where practical. Delegate a review of your diff to the agents that own the touched areas (security-agent for auth/data/secrets, data-agent for migrations, api-surface-agent for contracts).
6. Run the issue's validation commands and the project's full checks; paste the results.
7. Update stale docs; apply [the definition-of-done skill](../skills/definition-of-done/SKILL.md).
8. Push and open the PR with the template (`Closes #$ARGUMENTS`, evidence, rollback, limitations). Do not merge unless the project's rules allow it.
