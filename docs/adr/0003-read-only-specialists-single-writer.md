# ADR 0003: Read-only specialist agents, single-writer orchestrator

- Status: Accepted
- Date: 2026-12-14
- Deciders: repository owner

## Context
The reference project planned with several specialist perspectives (API surface, data, UX, UI, tests, deployment, docs, skeptic) and used one read-only reviewer agent. Parallel agents that can write would race on the same files and could each make architectural choices the others don't know about. Claude Code subagents run in separate contexts and cannot spawn further subagents.

## Decision
- Ten specialist agents are **read-only** (Read, Grep, Glob, Bash for reading) and return a common report format with evidence.
- The main session (orchestrator) is the only writer: it reconciles reports, applies changes, drafts ADRs and opens PRs.
- Architectural decisions are made only through Proposed ADRs accepted by a human.
- Conflicts are resolved by fixed precedence (accepted ADR > security/integrity > evidence > simplicity), else escalated.

## Alternatives considered
| Option | Why not |
|---|---|
| Specialists that edit their own area | Conflicting edits and silent decisions; hard to review |
| No specialists, one generalist session | Loses breadth on discovery/roadmaps and the independent skeptic view; floods the main context |
| Parallel writer sessions in separate worktrees | Kept for **implementation** of independent issues (one issue per session), not for specialists |

## Consequences
- Positive: consistency by construction; reports are auditable; independent skeptic review.
- Negative: orchestrator context is the bottleneck; briefs must be precise.
