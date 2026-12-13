---
description: Turn an approved roadmap into GitHub issues (one per actionable step) with labels, milestones, dependencies and validation. Shows a dry run first.
argument-hint: <path to the approved roadmap, default docs/roadmap.md>
---
# GitHub issue generation

Roadmap: $ARGUMENTS (if empty: docs/roadmap.md)

Follow [the issue rules](../../methodology/planning-workflow.md#10-github-issue-generation) (links are relative to this file).

1. Check the roadmap is marked **Approved** (by whom, when). If not, stop.
2. Check the repository (`gh repo view --json nameWithOwner`), the labels (`gh label list`; create missing ones with the standard's `create-labels.sh`) and milestones (one per phase).
3. Draft every issue with the body of [the implementation task form](../../templates/github/issues/implementation-task.yml): context, scope, out of scope, acceptance criteria, dependencies ("Blocked by #"), validation commands, rollback notes, escalation labels, size, responsible role. See [an example](../../examples/github-issues/implementation-task.md).
4. Show me the **dry run**: a table (title, labels, milestone, blocked by) and the first two full bodies. Wait for my "go".
5. After "go": create issues in dependency order with `gh issue create --title … --body-file … --label … --milestone …`, then update "Blocked by" references with real numbers, and create a pinned roadmap issue linking all of them ([example](../../examples/github-issues/roadmap-issue.md)).
6. Verify: `gh issue list --milestone "<phase>"` counts match the roadmap.

Never create duplicate issues: search first (`gh issue list --search "<title>" --state all`).
