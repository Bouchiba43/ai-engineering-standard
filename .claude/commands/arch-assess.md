---
description: Assess the architecture (or a proposed change) against the existing design, ADRs and the standard; recommend whether an ADR is needed.
argument-hint: <change, feature or area to assess>
---
# Architecture assessment

Subject: $ARGUMENTS

Links are relative to this file. Read the project's architecture docs, ADR index and [the architecture standard](../../standards/architecture/README.md).

1. Ask the architecture-agent to map the components involved, the accepted decisions that constrain them, and where the subject fits or conflicts. Ask the api-surface-agent, data-agent and devops-agent only if the subject touches their area.
2. Decide with [the ADR criteria](../../standards/architecture/adr-process.md#when-an-adr-is-required) whether an ADR is required.
3. Present 2–3 options including "keep the current design", each with consequences, risks, cost and rollback, and a recommendation.
4. Run the skeptic-agent on the recommendation.
5. Fill [the architecture review checklist](../../checklists/architecture-review.md).

Output: assessment, checklist result, recommendation, and (if needed) the title and outline of a *Proposed* ADR. Do not implement.
