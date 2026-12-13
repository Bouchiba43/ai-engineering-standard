# Testing rules

Detail: [standards/testing/README.md](../../../standards/testing/README.md).

1. **MUST** add or update tests in the same PR as the behaviour change: unit tests for logic, integration tests for persistence and external boundaries, contract/route tests for public interfaces.
2. **MUST** add a regression test that fails before the fix for every bug fix.
3. **MUST** pin existing public behaviour (status codes, response shapes, error codes) with tests before changing code around it.
4. **MUST** keep tests deterministic: no fixed sleeps (wait for the condition), no real network to third parties, no dependency on test order or wall-clock time.
5. **MUST** run integration tests against throwaway services (CI service containers, local containers, emulators), never shared or production systems.
6. **MUST** test authorization explicitly: every protected operation × anonymous, wrong role, wrong owner.
7. **MUST NOT** delete, skip or weaken a failing test to make CI pass; fix the cause or open an issue and get approval to quarantine it.
8. **SHOULD** keep a post-deploy smoke test that is read-only and safe against production.
