# Testing standard

Short form: [testing rules](../../.claude/rules/standard/testing.md). Plan template: [templates/testing/test-plan.md](../../templates/testing/test-plan.md).

## Test layers
| Layer | Purpose | Runs against | When | Required |
|---|---|---|---|---|
| Static | Format, lint, types, contract drift, docs links, workflow lint | Source | Every push/PR | **MUST** |
| Unit | Domain logic, calculations, state machines, pure functions | In-process | Every push/PR | **MUST** |
| Integration | Persistence, transactions, constraints, migrations, queues | Real engine in a throwaway container/CI service, emulators | Every PR | **MUST** when the project has a database or broker |
| Contract / route | Public API behaviour: status codes, shapes, error codes, auth | In-process HTTP (supertest, httpx, …) | Every PR | **MUST** for APIs |
| Authorization matrix | Every operation × every role incl. anonymous | In-process + database | Every PR | **MUST** when there are roles or per-user data |
| End-to-end | Critical user journeys through the real UI | Local stack/emulators | Every PR touching the UI, or nightly | **SHOULD** (MUST for critical journeys at launch) |
| Smoke | Deployed system is up and correctly configured; read-only | Deployed environment | After every deploy | **MUST** for deployed services |
| Property-based | Invariants of calculations and parsers | In-process | Every PR or nightly | **SHOULD** for money and parsing |
| Security | SAST, dependency audit, secret scan, DAST baseline | Source / non-prod environment | PR + weekly | **MUST** (DAST **SHOULD**) |
| Load | Capacity of critical paths | Non-prod or dedicated environment | Before launches / on demand | **SHOULD** |
| Restore | Backups restore and are usable | Throwaway database | Scheduled | **MUST** when there is durable data |

## What each change needs
| Change | Tests |
|---|---|
| New/changed domain logic | Unit tests for normal, boundary and error cases |
| New/changed endpoint | Route tests (success, validation error, auth required, wrong role, not owner → 404), contract drift check |
| Schema change | Migration applies on empty DB and is idempotent; integration test for new constraints/queries |
| Bug fix | Regression test that fails without the fix |
| Money/pricing | Unit + property tests; integer arithmetic; rounding rules pinned |
| UI change | Component or e2e test for the journey; accessibility check on new screens |
| Infra/CI change | Workflow lint; dry run or run on a branch; validator scripts |
| Security-sensitive change | Negative tests (forged token, other user's object, injection payloads) |

## Rules for good tests
- **MUST** be deterministic: no fixed sleeps (poll for the condition with a timeout), controlled clocks, seeded randomness, no dependence on order or shared state.
- **MUST** isolate data: each test creates what it needs; integration tests may truncate only throwaway databases (guard by checking the database name/host).
- **MUST NOT** call real third-party services; use fakes at the integration boundary and contract tests for the adapter.
- **MUST** run the same commands locally and in CI (documented in the project's testing doc).
- **SHOULD** run the integration suite as the restricted runtime database role to catch missing grants.
- **SHOULD** report coverage as information; prioritise by risk, not by percentage. A project **MAY** set a floor for domain modules.

## Flaky tests
A flaky test is a bug. **MUST** open an issue, fix the cause (usually timing or shared state), and never "retry until green" silently. Quarantine only with an issue and an owner.

## Validation in plans and issues
Every roadmap phase and every issue lists **validation commands** that prove the acceptance criteria (e.g. `pnpm test -- orders`, `curl -s $URL/api/readyz`, `gh run watch`). "Tests pass" without a command is not a validation step.
