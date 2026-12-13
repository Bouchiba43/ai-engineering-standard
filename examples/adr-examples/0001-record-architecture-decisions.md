# ADR 0001: Record architecture decisions

- Status: Accepted
- Date: YYYY-MM-DD
- Deciders: project owner

## Context
Most of the code in this project is written by AI agents in separate sessions without shared memory. Without a written record, agents re-decide settled questions, introduce competing patterns, and nobody can tell later why the system looks the way it does.

## Decision
We record every significant architectural decision as an Architecture Decision Record in `docs/adr/`, following the ADR process of the AI-Assisted Engineering Standard (`.claude/standard/standards/architecture/adr-process.md`):
- one file per decision, `NNNN-kebab-title.md`, never renumbered or deleted, listed in the [index](README.md);
- agents may draft ADRs only with status **Proposed** and must stop implementation until a human accepts;
- accepted ADRs are binding; changing a decision requires a new ADR that supersedes the old one.

## Alternatives considered
| Option | Why not |
|---|---|
| Decisions in PR descriptions and chat | Not discoverable by agents; lost between sessions |
| A single architecture document only | Loses the history and the alternatives; edits silently change decisions |
| No formal record | Leads to drift and repeated debates |

## Consequences
- Positive: agents and people find the reason for every structural choice; decisions are reviewed before code is written.
- Negative: small overhead per decision; requires discipline to keep the index and statuses current.

## Validation
The docs link check covers the ADR index; the architecture-review and pre-implementation checklists verify that required ADRs are accepted before work starts.
