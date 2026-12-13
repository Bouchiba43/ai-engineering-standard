---
description: Assess an existing codebase and produce a verified discovery report (what exists, how it works, gaps, risks). Read-only.
argument-hint: [focus area or question, optional]
---
# Existing project discovery

Focus: $ARGUMENTS

Run [project discovery](../../methodology/project-discovery.md) on this repository in **read-only** mode (links are relative to this file).

1. Read `README`, `CLAUDE.md`/`AGENTS.md`, `.claude/`, docs, ADRs, CI workflows, dependency manifests, infrastructure code, and the recent git history (`git log --oneline -50`), open issues and PRs (`gh issue list`, `gh pr list`).
2. Delegate in parallel, each with a precise brief and scope: architecture-agent (system map, boundaries, decisions), api-surface-agent (contracts and callers), data-agent (schema, migrations, backups), test-agent (test pyramid and how it runs), devops-agent (CI/CD, environments, observability, rollback), security-agent (controls status per [the catalog](../../standards/soc2/controls.md)). Add ux-agent/ui-agent if there is a user interface.
3. Reconcile their reports; then ask the skeptic-agent to challenge the merged result.
4. Write `docs/discovery/<YYYY-MM-DD>-discovery.md` with the sections in the methodology. Every statement is either **Verified** (with `path:line`, command or URL) or marked **Unverified / assumption**. Documentation alone is not proof of implementation.

Do not change code or settings. End with the top risks, the gaps against the standard, and the questions only I can answer.
