# Provenance: what came from the reference project, and what is new

This standard was extracted from **Dropi-TN** (a parcel pickup and delivery service built mostly by Claude Code), analysed on 2026-12-14 at commit `afebc3b` of its `main` branch. This page separates **verified existing practice** (seen in files, workflows or GitHub settings) from **documented-only** claims and from **additions** made by this standard. No secrets, credentials, personal data or project configuration were copied; project-specific values were replaced by placeholders.

Legend: ✅ verified in code/config/settings · 📄 documented only (not verifiable from the repository) · ❌ absent · ➕ added by this standard.

## Claude Code configuration
| Practice | Status | Evidence in the reference project | In this standard |
|---|---|---|---|
| Root `CLAUDE.md` as the entry point: non-negotiable rules, rule index, repository map, commands, "before you finish" | ✅ | `CLAUDE.md` | [project CLAUDE.md template](../templates/project/CLAUDE.md) |
| `AGENTS.md` that only points to `CLAUDE.md` (single source of truth for all agents) | ✅ | `AGENTS.md` | [AGENTS.md template](../templates/project/AGENTS.md) |
| Modular rules in `.claude/rules/`; 4 path-scoped with `paths:` frontmatter (API, database, frontend, infrastructure), 3 always loaded (workflow, architecture, security) | ✅ | `.claude/rules/*.md` | [rules/standard](../.claude/rules/standard/README.md) (generic, always loaded) + project rules for paths |
| Read-only architecture reviewer agent (Read, Grep, Glob, Bash) checking a diff against rules and ADRs, ending with a verdict | ✅ | `.claude/agents/architecture-reviewer.md` | Generalized into [architecture-agent](../.claude/agents/architecture-agent.md) and the review workflow |
| A user-level agent that reviews teammates' PRs and never merges/pushes | ✅ (user-level, outside the repository) | personal Claude config | Principle kept in [code review workflow](../methodology/code-review-workflow.md#agents-reviewing-other-peoples-prs) |
| Docs check that every rule listed in `CLAUDE.md` exists and links resolve | ✅ | `scripts/check-docs.mjs`, CI step | [validate.sh](../scripts/validate.sh) |
| Specialist roles (API surface, data, UX, UI, tests, deployment, docs, skeptic) | 📄 used in planning (roadmap and issue footers say "multi-role review … plus a skeptic pass"), **not codified** as agent files | roadmap issue #53, issue footers | ➕ 10 [agent definitions](../.claude/agents/skeptic-agent.md) with a common report format |
| Slash commands / reusable prompts, skills, hooks, project `settings.json` | ❌ | none in `.claude/` | ➕ 13 [commands](../prompts/README.md), [definition-of-done skill](../.claude/skills/definition-of-done/SKILL.md), [settings template](../templates/project/claude-settings.json) |
| User-level global instructions | ❌ (no user-level `CLAUDE.md` found) | — | ➕ [global CLAUDE.md](../.claude/CLAUDE.md) + `install-global.sh` |

## Architecture and documentation
| Practice | Status | Evidence | In this standard |
|---|---|---|---|
| ADRs `NNNN-title.md`, template with Status/Date/Issue, Context, Decision, Alternatives, Consequences, Affected components, References; index with statuses | ✅ | `docs/adr/` (22 ADRs, numbers 0001–0024 with gaps) | [ADR process](../standards/architecture/adr-process.md), [template](../templates/adr/template.md) (+ deciders, reversibility, validation) |
| "Architectural change = ADR first (Proposed), wait for approval" | ✅ rule | `CLAUDE.md`, `docs/engineering/workflow.md` | Kept as a MUST |
| Pending decisions tracked as issues and listed in the architecture README | ✅ | `docs/architecture/README.md` | Kept ([ADR process](../standards/architecture/adr-process.md#pending-decisions)) |
| Architecture docs per area (system design, backend, frontend, data model, API design, infrastructure, integrations) | ✅ | `docs/architecture/` | [architecture README template](../templates/project/architecture-README.md) |
| API reference generated + API changelog; contract drift fails CI | ✅ | `docs/api/`, CI steps | [API standard](../standards/engineering/api.md) |
| Runbooks: incident (severities, roles, first hour, notification), backup/restore, secret rotation with rotation log, retention, go-live | ✅ | `docs/runbooks/` | Generalized [security templates](../templates/README.md) |
| Data retention register updated in the same PR | ✅ | `docs/privacy/retention.md`, PR template checkbox | [data inventory](../templates/security/data-inventory.md) |

## Planning methodology
| Practice | Status | Evidence | In this standard |
|---|---|---|---|
| Phased roadmap in a pinned issue, each phase with **validation commands**; escalations labelled E1–E4; open decisions issue; project board | ✅ | roadmap issue #53, labels | [planning workflow](../methodology/planning-workflow.md) (13 stages), [roadmap example](../examples/github-issues/roadmap-issue.md); escalations extended with **E5 security-sensitive** |
| Issues with scope, validation and rollback notes; labels for type/domain/priority/size/phase | ✅ | issues, label set | [issue form](../templates/github/issues/implementation-task.yml), [labels](../templates/github/labels.yml) |
| Multi-role review + skeptic pass before the plan | 📄 stated in the roadmap; the process itself was not written down | roadmap issue #53 | ➕ [multi-agent workflow](../methodology/multi-agent-workflow.md) |
| Explicit "stop before implementation until approval" gate for planning | 📄 implied (blockers, ADR approval), **not codified** | workflow rules | ➕ stage 12, [pre-implementation checklist](../checklists/pre-implementation.md), `/approval-gate` |
| One issue = one branch = one PR; hot-spot coordination; regenerate generated code after rebase | ✅ | `.claude/rules/workflow.md` | Kept ([implementation workflow](../methodology/implementation-workflow.md)) |

## GitHub engineering workflow
| Practice | Status | Evidence | In this standard |
|---|---|---|---|
| CI: shellcheck, docs links, ESLint + Prettier, dependency audit (high), contract and API-reference drift, migration consistency, migrations applied twice, tests as the restricted DB role, build, bundle loads without secrets, emulator and full-stack e2e, reports uploaded on failure | ✅ | `.github/workflows/ci.yml` | [CI templates](../automation/github-actions/README.md) |
| Third-party actions pinned by SHA; minimal permissions; inputs through `env:` | ✅ | workflows, `.claude/rules/infrastructure.md` | Kept as MUST |
| Migration lint: destructive migrations need the E4 label | ✅ | `migration-lint.yml` | [data standard](../standards/engineering/data.md) (SHOULD lint) |
| Reusable deploy workflow; manual production deploy with deployer allow-list (`PROD_DEPLOYERS`), typed confirmation, concurrency, guard for deleted resources on rollback | ✅ | `_deploy.yml`, `deploy-production.yml` | [deploy templates](../automation/github-actions/deploy-reusable.yml), keeping its safeguards: commit must be on `main`, `shell: bash` (pipefail) on the piped smoke step, no fallback between deployer lists |
| Post-deploy read-only smoke test; failure opens/updates one issue per environment+commit, no automatic rollback | ✅ | `infra/smoke-test.sh`, `infra/report-smoke-failure.sh`, `_deploy.yml` job `smoke-failure-issue` | Generalized: [smoke test](../automation/smoke-tests/README.md), [reporter](../automation/failure-reporting/README.md) (+ scheduled-job mode, log excerpt, labels) |
| Scheduled backup, restore check, IAM report, ZAP baseline, load and property tests | ✅ | workflows | Recommended in [DevOps](../standards/devops/README.md) and the control catalog |
| Dependabot: weekly, groups, cooldowns, PR limit, documented ignores, every lockfile directory | ✅ | `.github/dependabot.yml` | [Dependabot template](../automation/dependabot/dependabot.yml) |
| CODEOWNERS on CI, infra, migrations, API spec, ADRs, agent instructions | ✅ | `.github/CODEOWNERS` | [template](../templates/github/CODEOWNERS) |
| PR template with checklist, rollback, limitations | ✅ | `.github/pull_request_template.md` | [template](../templates/github/pull-requests/pull_request_template.md) + ➕ [pr-checks workflow](../automation/github-actions/pr-checks.yml) |
| Issue templates | ❌ | no `.github/ISSUE_TEMPLATE/` | ➕ [issue forms](../templates/github/issues/implementation-task.yml) |
| Branch protection on `main` | ❌ not enabled (API: "Branch not protected"); CODEOWNERS notes it cannot be enforced on the current plan | GitHub API | ➕ [ruleset template](../templates/github/ruleset-main.json) + documented fallback |
| Dependabot security updates | ❌ disabled (alerts unknown) | GitHub API | ➕ enabled in [initiation step 12](../methodology/project-initiation.md#step-12-github-actions-and-repository-settings) |
| Secret scanning + push protection | ✅ enabled | GitHub API | Kept; ➕ gitleaks in CI for plans without it |
| SAST (CodeQL) | ❌ | no workflow | ➕ [security.yml](../automation/github-actions/security.yml) |

## Security and compliance
| Practice | Status | Evidence | In this standard |
|---|---|---|---|
| Security rules for agents: secrets only in the secret manager/CI, same-origin API, validation with generated schemas, server-side amounts, authorization from the database, outbound URL guard, no personal data in logs | ✅ | `.claude/rules/security.md` | [security rules](../.claude/rules/standard/security.md) |
| Security baseline reviewed against OWASP ASVS 5.0 L1 with findings, severities and accepted risks; ZAP baseline weekly on emulators | ✅ | `docs/engineering/security-baseline.md`, `zap-baseline.yml` | [security standard](../standards/security/README.md), SDL-04 |
| Authorization matrix test over every API operation × role; IDOR tests | ✅ (per the baseline doc and test names) | `security-baseline.md` | IAM-05 |
| Append-only audit events in the same transaction | ✅ rule + 📄 test referenced | `.claude/rules/api.md` | LOG-01 |
| Incident runbook with notification duties; secret-rotation runbook with log; retention register | ✅ | `docs/runbooks/`, `docs/privacy/` | INC-01, SEC-02, DAT-01/05 |
| **SOC 2** requirements, control mapping or evidence process | ❌ **none found** (no reference to SOC 2 or Trust Services Criteria anywhere in the repository) | `grep -riE "soc ?2|trust services"` → no match | ➕ [SOC 2 catalog](../standards/soc2/controls.md) built from the verified controls above + TSC, with explicit limitations |
| Segregation of duties for production changes | 📄 two allowed deployers (allow-list); review not enforced by the platform | `docs/engineering/workflow.md`, `.github/CODEOWNERS` | ➕ documented as a control with a solo-project caveat |

## Summary of additions
Codified specialist agents and their report format; skeptic agent; slash-command prompts; planning stages with an explicit approval gate; E5 escalation; SOC 2 control catalog and evidence guide; issue forms; ruleset template; PR-description check; CodeQL/gitleaks/dependency review workflow; generic smoke test and failure reporter for scheduled jobs; installer (`adopt.py`) with a vendored, versioned copy of the standard.
