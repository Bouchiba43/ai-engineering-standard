---
description: Production readiness assessment against the checklist (security, reliability, observability, operations, rollback, compliance evidence). Read-only.
argument-hint: <release, environment or service>
---
# Production readiness

Subject: $ARGUMENTS

Links are relative to this file. Run [the production readiness checklist](../../checklists/production-readiness.md) with evidence for every item.

1. Delegate: devops-agent (deploy pipeline, environments, approvals, observability, alerts, backups and restore check, rollback drill), security-agent (security review checklist, secrets, IAM, headers, scans), test-agent (smoke test, e2e of critical journeys, load expectations), data-agent (migrations, retention, backups), documentation-agent (runbooks, on-call, incident process).
2. Skeptic-agent reviews the combined result.
3. Report each item ✅ (evidence) / ❌ (gap, owner, proposed issue) / N/A (why), the blockers for go-live, and accepted risks that need a named human approver.

Verdict: ready / ready with accepted risks / not ready. Do not deploy.
