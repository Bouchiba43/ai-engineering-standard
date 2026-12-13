# DevOps rules

Detail: [standards/devops/README.md](../../../standards/devops/README.md), [deployment](../../../standards/devops/deployment.md).

1. **MUST** deploy only from CI/CD (no deploys from laptops); production deploys are approved by a human (protected environment or allow-list).
2. **MUST** keep infrastructure as code or idempotent scripts in the repository; console changes are documented and reproduced in code.
3. **MUST** pin third-party GitHub Actions to a full commit SHA with a version comment; give each job the minimum `permissions`; pass untrusted values through `env:`, never interpolate them into `run:`.
4. **MUST** authenticate CI to the cloud with short-lived federated credentials (OIDC / workload identity) rather than long-lived keys where the provider supports it.
5. **MUST** run a read-only smoke test after every deploy; a failure opens (or updates) a GitHub issue automatically.
6. **MUST** document the rollback of every deploy (redeploy the previous good version; schema compatible thanks to expand-only migrations).
7. **MUST** keep health (`/healthz`) and readiness (`/readyz`, dependencies) endpoints for services, and alert on errors.
8. **MUST NOT** introduce new infrastructure or change IAM without an ADR (new infra) or a security review (IAM).
9. **SHOULD** release risky features behind a feature flag that can be turned off without a deploy.
