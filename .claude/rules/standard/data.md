# Data and persistence rules

Detail: [standards/engineering/data.md](../../../standards/engineering/data.md).

1. **MUST** change the schema only through committed, versioned migrations generated or written in the repository; never apply ad-hoc schema changes or `push`-style sync to shared or production databases.
2. **MUST** follow expand → migrate → contract: a release only adds (tables, nullable columns, indexes, backfills); drops, renames, type changes and new NOT NULL constraints ship in a later release with the `E4-destructive-migration` label. The previous release's code must work on the new schema.
3. **MUST NOT** edit or renumber a migration that has been merged.
4. **MUST** set a lock timeout on migrations that take locks, and make backfills batched and resumable.
5. **MUST** run the application with a least-privilege database role (DML only); migrations run with a separate owner role from CI/CD.
6. **MUST** enforce integrity in the database (primary/foreign keys, unique and check constraints), not only in application code.
7. **MUST** record new personal-data fields in the data inventory with their retention period.
8. **MUST** verify backups by restoring them on a schedule.
