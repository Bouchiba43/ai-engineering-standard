---
description: Review a PR or local diff against the standard, the project's rules and ADRs; report findings with evidence and a verdict. Read-only.
argument-hint: <PR number, branch, or empty for the current branch>
---
# Code review

Target: $ARGUMENTS (if empty: current branch vs default branch)

Follow [the code review workflow](../../methodology/code-review-workflow.md) and [the pre-merge checklist](../../checklists/pre-merge.md) (links are relative to this file).

1. Get the diff (`gh pr diff <n>` or `git diff origin/main...HEAD`) and the linked issue's acceptance criteria.
2. Review for correctness first, then: scope creep, architecture and boundaries (architecture-agent if structural), contracts (api-surface-agent), migrations (data-agent), security (security-agent for auth, input, secrets, logging, IAM, CI permissions), tests (test-agent), docs (documentation-agent). Only delegate the areas the diff touches.
3. Every finding: `path:line`, what is wrong, why (rule/ADR/standard link), severity (blocker / major / minor / nit), suggested minimal fix.
4. Verify claims: run the tests or checks the PR says pass when feasible.

Verdict: **approve**, **approve with nits**, **changes required**, or **needs an ADR**. Do not push commits to the branch; post comments only if I ask (`gh pr review`).
