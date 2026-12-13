# Project structures

Layouts that work well with the standard. Choose one in the repository-layout ADR; the common parts are always the same:
```text
.claude/            standard/ (vendored), rules/standard/ + project rules, agents/, commands/, skills/, settings.json
.github/            workflows/, ISSUE_TEMPLATE/, pull_request_template.md, CODEOWNERS, dependabot.yml, SECURITY.md
docs/               architecture/, adr/, roadmap.md, discovery/, api/, security/, privacy/, runbooks/, engineering/
scripts/ci/         smoke-test.sh, smoke-checks.txt, report-failure.sh
CLAUDE.md AGENTS.md README.md CONTRIBUTING.md
```

## Full-stack TypeScript monorepo (web + API + shared libs)
```text
apps/api/           HTTP API (routes/ thin, lib/<domain>/ logic, middlewares/), deployable
apps/web/           React (or other) app, calls the API only through the generated client
packages/api-spec/  openapi.yaml + codegen config  (source of truth)
packages/api-client/  GENERATED client + types      (never hand-edited)
packages/db/        schema, migrations, lazy pool  (only apps/api imports it)
packages/ui/        design tokens and shared components
infra/              IaC or idempotent bootstrap, smoke and validation scripts
```
Rules: apps depend on packages, never the reverse; only `apps/api` imports `packages/db`.

## Python API service
```text
src/app/api/        routers (thin)            src/app/domain/   business logic
src/app/db/         models, session (lazy)    migrations/       Alembic versions
tests/unit/  tests/integration/  tests/contract/
openapi/            exported/maintained contract + drift check in CI
```

## Mobile app + backend
```text
apps/mobile/        React Native/Flutter/native app (store releases; E3 compatibility rules)
apps/api/           backend; supports every app version still allowed (minimum-version endpoint)
packages/contract/  API contract shared by both
```
Extra: remote config/feature flags, staged rollouts, crash reporting without personal data.

## Cloud-native / microservices
```text
services/<name>/    one deployable each: own contract, own data store, own CI job
contracts/          protobuf/AsyncAPI/OpenAPI per service, versioned
platform/           IaC (networking, clusters, IAM), shared CI actions
```
Only with an ADR justifying more than one service (team topology, scaling or isolation need). Start as a modular monolith otherwise.

## AI-powered application
```text
apps/api/           orchestrates model calls; validates model output against schemas
packages/prompts/   versioned prompts and tool definitions, with evaluation fixtures
evals/              offline evaluation suite run in CI on prompt/model changes
```
Extra: AI provider in the vendor list (GOV-03), no secrets/personal data in prompts unless covered by the agreement, prompt injection treated as untrusted input, cost and rate limits, control AI-02.

## Infrastructure / DevOps repository
```text
modules/            reusable IaC modules         envs/{staging,production}/  stacks per environment
policies/           policy-as-code (OPA, tflint)  .github/workflows/  plan on PR, apply with approval
```
