# Dependabot

[dependabot.yml](dependabot.yml) is the template (install as `.github/dependabot.yml`). The reference project used weekly schedules, grouped minor/patch updates, a release cooldown mirroring its package manager's minimum release age, an `open-pull-requests-limit`, one entry per lockfile directory, and explicit ignores for majors that move with a runtime/SDK upgrade.

## Conventions
| Topic | Rule |
|---|---|
| Coverage | **MUST** list every ecosystem and every directory with a lockfile, plus `github-actions` (keeps SHA-pinned actions current) and `docker` if there are Dockerfiles |
| Frequency | Weekly (Monday) for version updates; security updates arrive as soon as an advisory is published (enable *Dependabot security updates* in the repository settings) |
| Grouping | One group for all actions; one `minor-and-patch` group per ecosystem; majors arrive as individual PRs |
| Cooldown | 3 days for minor/patch, 7–14 for actions and majors: lets the ecosystem catch compromised releases before you adopt them |
| Limits | `open-pull-requests-limit: 5` per ecosystem so updates don't pile up |
| Ignores | Only with a comment explaining why and which PR/issue will do the upgrade; never ignore security updates |
| Commit messages | Conventional prefixes (`ci`, `chore`, `build`) so the history stays consistent |
| Labels | Dependabot adds `dependencies` (created by `create-labels.sh`) |

## Review and testing requirements
- CI **MUST** be green; Dependabot PRs get the same checks as any PR (actionlint will flag broken action inputs).
- **Minor/patch groups**: skim release notes for anything security-relevant; merge when green.
- **Majors**: read the changelog/migration guide; check breaking changes against the code (`grep` usages); the PR may need follow-up commits — push them to the Dependabot branch only if the project allows, otherwise close and open a normal PR.
- **Runtime-coupled packages** (language runtime types, framework + SDK families): upgrade together in a dedicated, planned PR.
- **Security updates**: prioritise per the [vulnerability SLAs](../../standards/security/README.md#vulnerability-management).
- Never merge a Dependabot PR that changes a lockfile you can't explain (unexpected new transitive packages).

## Validate the configuration
```bash
python3 -c "import yaml,sys; yaml.safe_load(open('.github/dependabot.yml')); print('valid YAML')"
gh api repos/{owner}/{repo}/dependabot/alerts --jq length     # alerts enabled? (404 = disabled)
```
After merging, GitHub shows parse errors under *Insights → Dependency graph → Dependabot*.
