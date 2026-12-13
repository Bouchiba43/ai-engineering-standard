# Standard rules (managed — do not edit in a project)

These files are the short, mandatory form of the [standards](../../../standards/README.md). Claude Code loads every `.md` file under `.claude/rules/` automatically. In an adopted project this folder is **overwritten by `adopt.py --update`**: put project-specific rules in `.claude/rules/*.md` (one level up) instead. A project rule may tighten a standard rule; loosening one needs an accepted ADR in the project.

| File | Scope |
|---|---|
| [engineering.md](engineering.md) | Code quality, errors, logging, configuration, dependencies, compatibility |
| [workflow.md](workflow.md) | Issue → plan → approval → PR; stop rules; definition of done |
| [architecture.md](architecture.md) | Boundaries, ADRs, what agents may not decide |
| [security.md](security.md) | Secrets, access, input, data, supply chain |
| [testing.md](testing.md) | Required tests and where they run |
| [git.md](git.md) | Branches, commits, PRs, labels |
| [documentation.md](documentation.md) | What to document and when |
| [api.md](api.md) | Public interfaces and contracts |
| [data.md](data.md) | Schemas, migrations, data integrity |
| [devops.md](devops.md) | CI/CD, environments, deploys, rollback, observability |
