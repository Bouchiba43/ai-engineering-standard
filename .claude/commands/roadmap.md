---
description: Feature discovery and phased roadmap creation with specialist agents and a skeptic pass. Produces docs/roadmap.md; stops before implementation.
argument-hint: <goal or scope of the roadmap>
---
# Feature discovery and roadmap

Goal: $ARGUMENTS

Run stages 6–11 of [the planning workflow](../../methodology/planning-workflow.md) (links are relative to this file). Read the latest discovery report and the accepted ADRs first; if there is no discovery report, run `/project-discover` first.

1. **Feature discovery**: list candidate features from the goal, the discovery gaps, and user journeys (ux-agent). For each: user value, evidence it is needed, size (XS–XL).
2. **Parallel review** — brief each agent with the candidate list: api-surface-agent, data-agent, ux-agent, ui-agent, security-agent, test-agent, devops-agent, documentation-agent. Each returns impacts, prerequisites and risks for its area.
3. **Dependency map**: order features by dependency; draw a Mermaid graph; mark the critical path.
4. **Risk assessment**: likelihood × impact, mitigation, owner; label escalations E1–E5.
5. **Phases**: group into phases that each deliver something verifiable. For every phase: objective, scope, tasks, dependencies, responsible agent, deliverables, risks, **validation criteria with commands**, issues.
6. **Skeptic pass**: give the full draft to the skeptic-agent; resolve every blocker and list what you changed.
7. Write `docs/roadmap.md` from [the roadmap template](../../templates/project/roadmap.md).

Stop at the approval gate. Output: the roadmap path, decisions needed, and "Approve to generate issues with /issues-generate".
