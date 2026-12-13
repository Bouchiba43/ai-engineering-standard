# Code review workflow

Every change is reviewed before merge. Command: `/review-change [<pr>]`. Checklist: [pre-merge.md](../checklists/pre-merge.md).

## Who reviews what
| Change | Minimum review |
|---|---|
| Any PR | Agent review (`/review-change`) with findings addressed or answered |
| E1 breaking change, E2 money, E3 client compatibility, E4 destructive migration | Human approval of the approach (in the issue) **and** human review of the PR |
| E5 security-sensitive, `.github/`, IaC, IAM, auth, secrets handling | Human review by the security/platform owner (CODEOWNERS) + security-agent review |
| Dependabot PRs | CI green + changelog skim for majors; human review for majors and security-relevant packages |
| Docs-only | Agent or human review; link check green |

## Review order
1. **Intent**: read the issue and PR description. Does the PR do what the issue asks, and only that?
2. **Correctness**: logic, edge cases, error paths, concurrency, data integrity, idempotency.
3. **Contracts and compatibility**: API/schema/event changes additive? Generated code regenerated? Migration expand-only? Rollback safe?
4. **Architecture**: right place, no new pattern/library/layer without an ADR, boundaries respected, reuse instead of duplication.
5. **Security**: authz on every new operation, input validated, no secrets/personal data in code or logs, outbound URL guard, audit events.
6. **Tests**: meaningful tests for new behaviour, regression test for fixes, no weakened tests, deterministic.
7. **Docs**: stale docs updated, changelog, data inventory, ADR status.
8. **Operability**: logs, metrics, flags, migration duration, deploy order, rollback stated.

## Writing findings
- One finding per comment, anchored to `path:line`.
- State **what**, **why** (link to rule/ADR/standard), **severity** — `blocker` (must fix before merge), `major` (should fix in this PR), `minor`, `nit` — and the **smallest fix**.
- Verify claims ("tests pass") by running them when feasible; say what you verified.
- Do not request redesigns in a feature PR; if the design is wrong, say "needs an ADR" and stop.

## Verdicts
**approve** · **approve with nits** · **changes required** · **needs an ADR**.

## Author's responsibilities
Respond to every finding (fixed in `<sha>`, or why not). Don't resolve a reviewer's thread yourself on blocker/major findings unless the reviewer agrees. Re-request review after changes.

## Agents reviewing other people's PRs
An agent posting reviews on a team's PRs **MUST** only comment/review (never merge, push or edit the branch), use the same severity scale, and avoid tagging people unnecessarily.
