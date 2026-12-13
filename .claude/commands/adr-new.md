---
description: Draft a new Architecture Decision Record with status Proposed, following the ADR process and template.
argument-hint: <decision to record, and the issue number if any>
---
# Create an ADR

Decision: $ARGUMENTS

Follow [the ADR process](../../standards/architecture/adr-process.md) (links are relative to this file).

1. Find the ADR directory (default `docs/adr/`) and the next number (`ls docs/adr | sort`); never reuse or renumber.
2. Gather evidence: the current design, the forces, constraints and the issue. Delegate to the agent that owns the area if facts are missing; mark unknowns.
3. Write `docs/adr/NNNN-<kebab-title>.md` from [the template](../../templates/adr/template.md) with **Status: Proposed**, at least two real alternatives (one is usually "keep the current design"), consequences (positive and negative), affected components, rollback/reversibility and validation.
4. If it supersedes an ADR, link both ways but do **not** change the old ADR's status until this one is accepted.
5. Add the row to the ADR index with status Proposed.
6. Ask the skeptic-agent to review it; fix blockers.

Output: the file path and the questions a human must answer to accept or reject it. Do not implement the decision.
