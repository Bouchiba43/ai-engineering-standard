# Example: plan comment posted before implementing an issue

> Comment on issue #47 by the implementing agent

**Plan**
- **Files**: `packages/api-spec/openapi.yaml` (+ regenerated `packages/api-client`), `apps/api/src/routes/appointments/index.ts` (new handler, thin), `apps/api/src/lib/appointments/cancel.ts` (new, uses `transition()` and `releaseSlot()`), `apps/web/src/pages/appointment/AppointmentPage.tsx`, `packages/i18n/catalogs/{fr,ar,en}.json`, `docs/api/CHANGELOG.md`.
- **Reuse**: `transition()` (state machine), `releaseSlot()` (booking), `recordAuditEvent()`, `idempotency()` middleware from #44, `ConfirmDialog` from `packages/ui`.
- **Tests**: unit (`cancel.test.ts`: allowed/denied transitions), route (`appointments.cancel.test.ts`: 200, 409, 404 other owner, 401 anonymous, idempotent retry), integration (slot released in the same transaction), Playwright (`appointments-cancel.spec.ts`, EN + ES).
- **Risks / rollback**: additive endpoint; button driven by `allowedActions` so an older web build never shows it against an older API. Rollback = redeploy previous release.
- **Architectural impact**: none (follows ADR 0009 state machine and ADR 0006 API conventions).
- **Escalations**: none.
