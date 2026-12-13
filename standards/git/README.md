# Git and GitHub standard

Short form: [git rules](../../.claude/rules/standard/git.md).

## Branching
- Trunk-based: one long-lived default branch (`main`), always releasable. Short-lived branches, merged within days.
- **MUST** name branches `<type>/<issue>-<slug>`: `feat/42-order-cancel`, `fix/57-quote-rounding`, `chore/60-bump-node`, `docs/61-runbook`, `ci/…`, `refactor/…`. Dependabot branches keep their own names.
- **MUST NOT** use long-lived `develop`/release branches unless an ADR justifies them (e.g. mobile store releases).

## Commits
- **MUST** follow [Conventional Commits](https://www.conventionalcommits.org/): `type(scope): imperative summary` ≤ 72 characters; body explains *why*; footer references issues (`Refs #42`) and breaking changes (`BREAKING CHANGE:`).
- **SHOULD** squash-merge PRs so `main` has one commit per PR with the PR number: `feat(orders): allow cancelling before pickup (#42) (#45)`.
- **MUST** include agent attribution trailers when the project's policy requires them (e.g. `Co-Authored-By:`).
- **MUST NOT** commit secrets, generated artefacts that the build produces (unless the project commits generated clients on purpose), large binaries, or local config (`.env`, `settings.local.json`).

## Pull requests
- **MUST** use the [PR template](../../templates/github/pull-requests/pull_request_template.md): `Closes #N`, what and why, files and decisions, validation evidence, rollback, known limitations.
- **MUST** be one issue per PR; size **SHOULD** stay under ~400 changed lines excluding generated code.
- **MUST** be green in CI and up to date with `main` (rebased) before merge.
- **MUST** carry escalation labels when relevant and wait for the human approval they require.
- Drafts are welcome early; mark ready only when the definition of done is met.

## Labels
Created by [create-labels.sh](../../scripts/create-labels.sh) from [labels.yml](../../templates/github/labels.yml).
| Group | Labels |
|---|---|
| Type | `type:feature`, `type:bug`, `type:refactor`, `type:security`, `type:testing`, `type:documentation`, `type:infrastructure`, `type:architecture`, `type:chore` |
| Priority | `priority:P0` (now) … `priority:P3` (someday) |
| Size | `size:XS`, `size:S`, `size:M`, `size:L`, `size:XL` (XL must be split before work starts) |
| Phase | `phase-0` … `phase-N` (or milestones) |
| Escalation | `E1-breaking-change`, `E2-money`, `E3-client-compat`, `E4-destructive-migration`, `E5-security-sensitive` |
| Workflow | `decision-needed`, `blocked`, `needs:design`, `ready`, `in progress`, `security`, `smoke-test-failure`, `dependencies` |
| Domain | `domain:<name>` per project |

## Reviews and merge
- **MUST** have at least one review (agent review minimum; human review for escalations and CODEOWNERS paths).
- **MUST NOT** merge red CI, bypass required checks, or use admin override except in a documented incident.
- **SHOULD** delete branches on merge.

## Repository settings (baseline)
| Setting | Value | Note |
|---|---|---|
| Visibility | Private unless the project is meant to be public | Decide in initiation; never change silently |
| Default branch | `main` | |
| Merge methods | Squash only (recommended) | Linear, one commit per PR |
| Delete branch on merge | On | |
| Branch protection / ruleset on `main` | Require PR, required status checks, block force-push and deletion; require review from CODEOWNERS where the plan supports it | On private repositories of a free personal account, rulesets/branch protection are **not enforced**; use the PR template + CODEOWNERS + discipline and record it as an accepted risk, or upgrade the plan |
| Secret scanning + push protection | On | Free for public repositories; private ones need GitHub Secret Protection — otherwise rely on gitleaks in CI |
| Dependabot alerts and security updates | On | |
| Code scanning (CodeQL) | On where available | Private repositories need GitHub Code Security; otherwise run CodeQL CLI results as artifacts or skip and document |
| Actions permissions | Default `GITHUB_TOKEN` read-only; allow only selected/verified actions where possible | |
| Environments | `production` with required reviewers or a deployer allow-list | Required reviewers on private repos need a paid plan; the allow-list check in the deploy workflow is the fallback |

The settings commands are in [project-initiation.md](../../methodology/project-initiation.md#step-12-github-actions-and-repository-settings).
