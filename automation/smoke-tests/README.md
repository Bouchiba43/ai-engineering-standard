# Smoke tests

A post-deploy smoke test proves the deployed system is up **and correctly configured** in a few seconds, without writing data. Generalized from the reference project, whose smoke test polls health, then checks pages, readiness (database), auth on private endpoints, caching and security headers, and an invalid write rejected before storage.

| File | Install as |
|---|---|
| [smoke-test.sh](smoke-test.sh) | `scripts/ci/smoke-test.sh` (`adopt.py --ci …` copies it) |
| [smoke-checks.example.txt](smoke-checks.example.txt) | `scripts/ci/smoke-checks.txt`, adapted |

```bash
bash scripts/ci/smoke-test.sh https://staging.example.com 120
HEALTH_PATH=/api/healthz SMOKE_CHECKS=scripts/ci/smoke-checks.txt bash scripts/ci/smoke-test.sh http://localhost:8080 30
```

## What to check (pick what applies)
- Health (process) and readiness (dependencies: database, cache, queue).
- Main pages/SPA routes return the right shell; static assets cached as immutable.
- Security headers: HSTS, CSP enforced, `X-Content-Type-Options`, frame protection.
- Private endpoints answer 401/403 anonymously and are `no-store`.
- Error handling: unknown API path → JSON 404; malformed input → 400 without a stack trace.
- One deliberately invalid write → 400 (proves routing and validation without storing data).

## Rules
- **Read-only.** Never create real records, send emails/SMS or charge cards. If a journey must be tested end to end in production, use a dedicated synthetic account and clean-up, with an ADR.
- **Fast**: under a minute after the health poll.
- **Wired to failure reporting**: the deploy workflows pass `SMOKE_FAILURES_FILE` to [report-failure.sh](../failure-reporting/report-failure.sh).
- Run it locally against emulators in CI too, so a broken check is found before a deploy.
