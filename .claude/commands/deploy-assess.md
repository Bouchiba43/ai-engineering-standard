---
description: Deployment and rollback assessment for a specific change or release; what will happen, how to verify it, and how to undo it. Read-only.
argument-hint: <PR number, commit range, or release tag>
---
# Deployment and rollback assessment

Change: $ARGUMENTS

Links are relative to this file. Follow [the release workflow](../../methodology/release-workflow.md) and [the deployment standard](../../standards/devops/deployment.md).

1. List what ships: commits (`git log --oneline <last-deployed>..<target>`), migrations, config/flag changes, infrastructure changes, new or removed resources (functions, jobs, queues), dependency updates.
2. For each, the devops-agent and data-agent assess: deploy order, downtime, compatibility of old code with the new schema and of new code with old data, flags to flip, external effects (emails, webhooks, payments).
3. Rollback plan: exact commands to redeploy the previous good version, what does **not** roll back (data written, migrations, messages sent, deleted resources), and the decision criteria to roll back vs. fix forward.
4. Post-deploy verification: smoke test command, dashboards/alerts to watch, for how long.

Output a release note draft and the go/no-go questions for the human deployer. Do not deploy.
