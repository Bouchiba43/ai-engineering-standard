# ADR 0002: PostgreSQL (managed) as the system of record, schema changes through committed migrations

- Status: Accepted
- Date: 2026-01-15
- Issue: #12
- Deciders: @acme-owner
- Accepted: 2026-01-17 by @acme-owner

## Context
Acme Appointments stores patients, practitioners, appointments, prices and deposits. The data is relational (appointments reference patients, practitioners, locations), needs transactions (booking reserves a slot and creates an appointment atomically), and money must be exact. The team is two people with a budget of €50/month for infrastructure during the pilot. Hosting is decided in ADR 0003 (serverless functions in an EU region).

## Decision
- Use a managed **PostgreSQL** service in the EU region, reached through a `DATABASE_URL` secret, with connection pooling suited to serverless.
- The schema lives in `packages/db/src/schema/`, one file per table; every change ships a **committed SQL migration**, applied by the deploy workflow before the new code goes live, following expand → contract.
- The API runs as a DML-only role; migrations run as the owner role from CI.
- Money is stored as integer minor units; timestamps as `timestamptz`.

## Alternatives considered
| Option | Pros | Cons | Why not |
|---|---|---|---|
| Document database (e.g. Firestore/MongoDB) | Zero ops, generous free tier | Weak multi-document transactions and constraints for appointments + slots; ad-hoc reporting is hard | Integrity requirements |
| Self-hosted PostgreSQL on a VM | Full control, cheap compute | Backups, patching and HA become our job | Team size |
| SQLite at the edge | Very cheap, simple | Concurrent writes and managed backups immature for our load profile | Risk |

## Consequences
- Positive: constraints and transactions protect integrity; SQL reporting; portable between providers.
- Negative: connection limits with serverless (mitigated by a small lazy pool and the provider's pooler); migrations need discipline (lint in CI, E4 label for destructive steps).
- Cost: free/low tier during pilot; upgrade trigger at 0.5 GB storage or > 80 % connection usage.

## Reversibility and rollback
Medium: standard SQL and migrations keep a provider switch feasible (dump/restore); moving to a non-relational store would be expensive.

## Affected components
`packages/db`, `apps/api`, deploy workflow (migration step), `docs/runbooks/backup.md`, `.claude/rules/database.md`.

## Validation
CI applies migrations twice on an empty Postgres service; integration tests run as the restricted role; weekly restore check.

## References
Issue #12; data standard of the AI-Assisted Engineering Standard.
