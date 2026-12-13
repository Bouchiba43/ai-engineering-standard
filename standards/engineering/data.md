# Database and data standard

Applies to relational databases, document stores, caches holding durable data, object storage and search indexes. Short form: [data rules](../../.claude/rules/standard/data.md).

## Schema ownership
- **MUST** have one owner component per table/collection; other components read through that owner's API, not the database.
- **MUST** keep the schema definition in code (ORM schema, SQL files) and one file or section per table.
- **SHOULD** use a relational database for transactional business data unless an ADR says otherwise; a document store or cache is never the system of record by accident.

## Migrations
- **MUST** change schemas only through versioned migrations committed to the repository and applied by CI/CD (or a documented, reviewed manual step). No `push`/auto-sync against shared databases.
- **MUST** follow **expand → migrate → contract**:
  1. *Expand*: add tables, nullable columns, indexes (concurrently where supported), new constraints as `NOT VALID` then validate.
  2. *Migrate*: deploy code that writes both/new shapes; backfill in batches, resumable, idempotent.
  3. *Contract* (later release, label `E4-destructive-migration`): drop, rename, change types, set NOT NULL.
- **MUST** keep the previous release compatible with the new schema, because rollback = redeploying older code.
- **MUST** set a lock timeout (e.g. `SET lock_timeout = '5s'`) in migrations that take locks; avoid long table rewrites on large tables.
- **MUST NOT** edit, reorder or renumber a migration that has been merged; fix forward with a new migration.
- **MUST** test migrations in CI on an empty database and twice (the second run is a no-op), and **SHOULD** test them on a copy of production-shaped data before risky releases.
- **SHOULD** lint migrations automatically (destructive statements require the E4 label).

## Integrity
- **MUST** enforce primary keys, foreign keys, unique and check constraints in the database.
- **MUST** wrap multi-row business changes in a transaction; use optimistic locking or `SELECT … FOR UPDATE` where concurrent updates are possible.
- **MUST** store money as integer minor units and timestamps as timezone-aware types (`timestamptz`).
- **SHOULD** soft-delete only where the business needs it, and then filter it consistently.

## Access and roles
- **MUST** run the application with a least-privilege role (DML only on its tables); migrations run as a separate owner role.
- **MUST** use one connection pool per process, created lazily, sized for the platform (serverless instances × pool size ≤ database limit).
- **MUST** keep append-only tables (audit log, ledger) protected against UPDATE/DELETE by the application role (grants or triggers).
- **MUST** use parameterised queries only; raw SQL fragments come from constants, never from input.

## Personal data and retention
- **MUST** record every personal-data field, file and third-party transfer in the data inventory ([template](../../templates/security/data-inventory.md)) with purpose, legal basis where applicable, and retention period, in the same PR that introduces it.
- **MUST** implement the retention (scheduled deletion/anonymisation) and test it.
- **SHOULD** minimise: do not collect fields without a purpose; mask by default in internal tools.

## Backups and recovery
- **MUST** have automated backups (provider point-in-time recovery and/or scheduled logical dumps stored separately), encrypted at rest.
- **MUST** verify restores on a schedule (automated restore check) and record the result.
- **MUST** document RPO/RTO targets and the restore runbook.

## Tests
- **MUST** run integration tests against a real database engine in a throwaway container or service, as the restricted runtime role when possible.
- **MUST NOT** point tests that write or truncate at shared or production databases.
