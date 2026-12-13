# Example: roadmap excerpt (Acme Appointments)

- Status: Approved · Approved: 2026-01-20 by @acme-owner at commit `4f2c9e1`

## Phases (excerpt)
### Phase 2 — Booking MVP
| | |
|---|---|
| Objective | A signed-in patient books an appointment, pays a deposit, gets reminders and can cancel, at one location |
| Scope | Locations/prices, quote, booking with slot reservation, appointment page, cancel up to 24 h before, clinic-staff view |
| Tasks (issues) | #30, #31, #44, #45, #46, #47, #48 |
| Dependencies | Phase 1 (sign-in, roles, practitioner schedules); decision #31 before #47's fee part (deferred) |
| Responsible agent/role | Orchestrator; data-agent (slots, migrations), api-surface-agent (contract), security-agent (authz, E2 money), ux-agent (journey), test-agent (validation) |
| Deliverables | Endpoints + web pages; migrations 0005–0007; API changelog; runbook update for clinic staff |
| Risks | Double booking under concurrency (mitigation: unique constraint + `FOR UPDATE`); price errors (E2: server-side computation, property tests) |
| Validation criteria | `npm test -- pricing.property` · `npm run test:integration -- booking` (concurrency test: 20 parallel bookings, 1 slot → exactly 1 success) · `npx playwright test booking` · moderated usability test with 5 users ≥ 80 % success, ≤ 3 min |
| Gate | Production readiness checklist passed; decisions #31/#32 answered or explicitly deferred |

## Risks (excerpt)
| Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|
| Price table not provided by business before Phase 2 | M | H | Decision issue #32 with a due date; seed with placeholder prices behind a flag | @acme-owner |
| Free database tier connection limit | M | M | Lazy pool size 2; provider pooler; alert at 80 % | platform owner |

## Skeptic review (excerpt)
| Finding | Severity | Resolution |
|---|---|---|
| Phase 2 validation did not test concurrent bookings | blocker | Added the 20-parallel-bookings integration test to #45 |
| Rollback of migration 0006 (new NOT NULL column) unsafe | blocker | Split: nullable column + backfill in Phase 2, NOT NULL in Phase 3 with E4 |
| No owner for the clinic-staff runbook | major | Assigned to platform owner in #48 |
