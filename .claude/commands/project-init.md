---
description: Initialize a new project according to the engineering standard (discovery → plan → approval gate). Produces docs and issues, no application code.
argument-hint: <one-paragraph description of the product, users and constraints>
---
# New project initialization

Project brief: $ARGUMENTS

You are the orchestrator for a **new project**. Links below are relative to this file. Follow [the project initiation guide](../../methodology/project-initiation.md) from step 7 (the repository, Claude Code kit and labels are assumed done; verify them first and stop if they are not: `.claude/standard/VERSION` exists, `gh label list` shows the `E1`–`E5` labels).

1. **Discovery** ([project-discovery.md](../../methodology/project-discovery.md)): restate goals, users, constraints, non-goals; list every assumption and open question. Ask me the blocking questions now, in one batch, before going further.
2. **Requirements and architecture**: draft `docs/architecture/README.md` from [the template](../../templates/project/architecture-README.md) and *Proposed* ADRs for the foundational choices (stack, hosting, data store, auth, API style, CI/CD) using [the ADR template](../../templates/adr/template.md). Give alternatives and a recommendation for each; do not mark any ADR Accepted.
3. **Security and compliance**: fill `docs/security/threat-model.md` and `docs/privacy/data-inventory.md` (installed by `adopt.py` from [the templates](../../templates/security/threat-model.md)); list the applicable controls from [the SOC 2 catalog](../../standards/soc2/controls.md) by class (baseline / conditional / organizational).
4. **Skeptic pass** on the discovery, architecture draft and ADRs; fix blockers.
5. **Stop.** Output: files written, decisions I must take, ADRs to accept, and the next command: `/roadmap <goal>` (stages 6–11 of the [planning workflow](../../methodology/planning-workflow.md)) once the foundational ADRs are accepted.

Never write application code, create cloud resources, or create GitHub issues in this command.
