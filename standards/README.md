# Standards

What every project must do. Each standard marks requirements **MUST** (mandatory; a deviation needs an accepted ADR in the project), **SHOULD** (recommended; deviate with a reason in the PR) or **MAY**. The short, always-loaded form of the MUSTs is in [`.claude/rules/standard/`](../.claude/rules/standard/README.md); when the two differ, this folder is authoritative and the rule file is a bug to fix.

| Standard | Covers |
|---|---|
| [engineering/](engineering/README.md) | Global engineering rules: code quality, SOLID, modularity, errors, logging, configuration, secrets, dependencies, compatibility, performance, code review |
| [engineering/api.md](engineering/api.md) | API and public-interface design |
| [engineering/data.md](engineering/data.md) | Database, migrations, data integrity |
| [architecture/](architecture/README.md) | Boundaries, layering, decision ownership |
| [architecture/adr-process.md](architecture/adr-process.md) | When an ADR is required, naming, lifecycle, approval, superseding |
| [security/](security/README.md) | Secure development lifecycle and security-by-design requirements |
| [soc2/](soc2/README.md) | SOC 2 control catalog mapped to the Trust Services Criteria, and evidence |
| [testing/](testing/README.md) | Test layers, what each change needs, CI expectations |
| [documentation/](documentation/README.md) | What to document, where, and how to keep it true |
| [git/](git/README.md) | Branches, commits, PRs, labels, reviews, repository settings |
| [devops/](devops/README.md) | CI/CD, environments, observability, supply chain |
| [devops/deployment.md](devops/deployment.md) | Environments, approvals, feature flags, rollback, post-deploy verification, promotion |

## Standard vs project rules
- **Standard** (this repository): stack-neutral principles and minimums. Vendored into each project read-only.
- **Project** (`CLAUDE.md`, `.claude/rules/*.md`, `docs/adr/`): the concrete choices — language, framework, paths, commands, providers — and any stricter rule.
- A project may **tighten** a standard rule freely. It may **relax** a MUST only through an accepted ADR that names the rule and the reason. Agents follow the project rule when such an ADR exists, otherwise the standard one. (The user-level *global* `CLAUDE.md` is a separate, lower layer: see [instruction hierarchy](documentation/README.md#instruction-hierarchy-for-agents).)
