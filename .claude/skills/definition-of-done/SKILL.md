---
name: definition-of-done
description: Verify that a piece of work meets the engineering standard's definition of done before declaring it finished, opening a PR, or closing an issue. Use whenever you are about to say a task is complete.
---
# Definition of done

Run this before you say "done", open a PR or close an issue. Report each item with evidence; an item without evidence is **not done**. Links are relative to this file.

## 1. Scope
- [ ] Every acceptance criterion of the issue is met; list each with the evidence (test name, command output, screenshot path).
- [ ] `git diff --stat origin/HEAD...` contains only files the issue needs. Unrelated changes are reverted or split into a new issue.

## 2. Checks (paste the real result, not "should pass")
- [ ] The issue's validation commands.
- [ ] The project's formatter, linter, type checker, unit and integration tests, build, docs check (see the project `CLAUDE.md` for the exact commands).
- [ ] Generated code regenerated and committed if a contract or schema changed; migrations generated and expand-only (or labelled E4).

## 3. Tests ([standard](../../../standards/testing/README.md))
- [ ] New behaviour has tests; a bug fix has a regression test that failed before the fix.
- [ ] Authorization tests for any new or changed protected operation.
- [ ] No test skipped, weakened or deleted to make CI pass.

## 4. Security ([rules](../../rules/standard/security.md))
- [ ] No secrets, tokens or personal data in code, fixtures, logs, commit messages or the PR.
- [ ] New personal data recorded in the data inventory; sensitive actions audited.
- [ ] E5 changes (auth, IAM, CI permissions, secrets, headers) flagged for security review.

## 5. Documentation ([standard](../../../standards/documentation/README.md))
- [ ] Stale docs updated (architecture, API changelog, runbooks, README commands, ADR index).
- [ ] Decisions taken are recorded (ADR if architectural; otherwise in the PR).

## 6. Hand-off
- [ ] PR body: `Closes #N`, what and why, files changed, decisions, validation evidence, **rollback**, known limitations and follow-up issues.
- [ ] Escalation labels set (E1–E5) and the required approvals requested.

Output the checklist with ✅ / ❌ / N/A and the evidence. If anything is ❌, say what remains instead of claiming completion.
