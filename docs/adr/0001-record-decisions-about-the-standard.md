# ADR 0001: Record decisions about the standard as ADRs

- Status: Accepted
- Date: 2026-12-14
- Deciders: repository owner

## Context
The standard asks every project to record architectural decisions. Its own structural choices (distribution, agent model, requirement levels) deserve the same treatment so future changes are deliberate.

## Decision
Structural decisions about this repository are ADRs in `docs/adr/`, following the same [process](../../standards/architecture/adr-process.md) and [template](../../templates/adr/template.md) as projects.

## Consequences
Changes to distribution, agent model or requirement semantics need a new ADR and a version bump per [CHANGELOG](../../CHANGELOG.md) rules.
