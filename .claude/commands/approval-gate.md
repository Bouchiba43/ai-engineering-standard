---
description: Pre-implementation approval gate. Checks that the plan or issue is ready to implement and asks the human for an explicit decision.
argument-hint: <issue number, phase, or roadmap path>
---
# Pre-implementation approval

Subject: $ARGUMENTS

Links are relative to this file. Run [the pre-implementation checklist](../../checklists/pre-implementation.md) against the subject, using evidence from the issue(s), ADRs and the repository (`gh issue view`, blockers' state, labels).

Report:
1. Checklist result item by item: ✅ with evidence / ❌ with what is missing.
2. Escalations present (E1–E5), open blockers, pending decisions, unclear rollback.
3. Proposed order of work and who/which session takes each issue.
4. **Your recommendation**: approve / approve with conditions / do not approve.

Then end with one explicit question: "Do you approve implementing <subject> as described? (yes / no / changes)". Do not start any implementation in this command, even if everything is green.
