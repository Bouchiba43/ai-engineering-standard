# Example: pinned roadmap issue

> Title: **Roadmap: Acme Appointments phased plan (start here)** · Pinned

Phased plan produced by the planning workflow (discovery → architecture → security → features → dependencies → risks → phases) with a parallel specialist review (API surface, data, UX, UI, security, tests, DevOps, docs) and a skeptic pass. Approved by @acme-owner on 2026-01-20 at `docs/roadmap.md@4f2c9e1`.

**Escalations:** E1 breaking API · E2 money · E3 app version · E4 destructive migration · E5 security-sensitive. **Open decisions:** label `decision-needed`.

**How we work:** pick the top *Ready* issue whose blockers are closed → branch → PR (CI green, rollback stated) → review → merge → release by an allowed deployer → smoke test → close with evidence.

## Phase 0 — Foundations
- [ ] #10 Repository layout and tooling (ADR 0003)
- [ ] #11 CI pipeline (`verify`), security workflow, PR checks
- [ ] #12 Database package, first migration, restricted runtime role (ADR 0002)
- [ ] #13 Deploy workflow with approval, smoke test and failure issue
- [ ] #14 Backups + weekly restore check
**Validate:** `gh run list --workflow ci.yml --limit 1` green · `gh workflow run deploy-production.yml --ref main -f confirm=production` → smoke green · restore check run green
**Gate:** rollback drill done (#15)

## Phase 1 — Accounts and practitioners
- [ ] #20 Email sign-in (E5) · #21 Roles and authorization matrix (E5) · #22 Practitioner schedules · #23 i18n catalogs
**Validate:** `npm test -- authz-matrix` · Playwright sign-in journey EN/ES

## Phase 2 — Booking MVP
- [ ] #30 Locations and prices (E2) · #31 *Decision: cancellation fees* · #44 Idempotency middleware · #45 Quote & book (E2) · #46 Appointment page · #47 Cancel up to 24 h before
**Validate:** booking journey e2e · idempotency and state-transition tests · usability test ≥ 80 % success
**Pilot gate:** decisions #31, #32 answered; production readiness checklist passed

---
_Plan by Claude Code (multi-agent review + skeptic), approved by a human. Changes to this plan are re-approved._
