# Example: implementation issue

> Title: **appointments: patients can cancel until 24 hours before the start**
> Labels: `type:feature`, `domain:appointments`, `priority:P1`, `size:M`, `phase-2` · Milestone: Phase 2 — Booking MVP

### Context
Phase 2 of the roadmap, pinned issue #9 (R7: "a patient can cancel an appointment until 24 hours before it starts"). The appointment state machine exists (ADR 0009, `apps/api/src/lib/appointments/state.ts`) with states `booked → checked_in → completed` and `cancelled` reachable only by clinic staff today.

### Scope
- Add the transition `booked → cancelled` for the appointment's owner, through `POST /v1/appointments/{id}/cancel` in `packages/api-spec/openapi.yaml` (regenerate the client).
- Reuse `transition()` from `apps/api/src/lib/appointments/state.ts`; release the reserved slot in the same transaction.
- Write an `appointment.cancelled` audit event with the actor.
- Web: a "Cancel" button on the appointment page while the appointment is `booked`, with a confirmation dialog (existing `ConfirmDialog` from `packages/ui`).

### Out of scope
Refunds (online payments are not live yet), cancellation fees (pending decision #31), staff-initiated cancellation changes.

### Acceptance criteria
- [ ] The owner can cancel a `booked` appointment; the response is the updated appointment with `status: cancelled`.
- [ ] Cancelling a `checked_in`/`completed` (or starting in less than 24 h) appointment answers 409 `APPOINTMENT_NOT_CANCELLABLE`; another user's appointment answers 404.
- [ ] Retrying with the same `Idempotency-Key` returns the same response without a second audit event.
- [ ] The slot becomes available again (visible in `GET /v1/slots`).
- [ ] EN/ES strings for the button and dialog; keyboard and screen-reader accessible.

### Dependencies
Blocked by: #44 (idempotency middleware), #46 (appointment page). Decisions: none (fees deferred to #31).

### Validation commands
```bash
npm run codegen && git diff --exit-code
npm test -- appointments.cancel
npm run test:integration -- appointments
npx playwright test tests/appointments-cancel.spec.ts
```

### Rollback notes
Redeploy the previous release; the endpoint disappears and the button is hidden (it reads `allowedActions` from the API). No schema change. Appointments already cancelled stay cancelled (expected; audited).

### Escalations
- [ ] E1 · [ ] E2 · [ ] E3 · [ ] E4 · [ ] E5 — none: additive endpoint, no money movement.

### Size / role
M · orchestrator; reviews by api-surface-agent and security-agent (authz).
