# Contributing to the standard

This repository is the reference for every project. A change here changes how every future agent works, so it follows the same discipline it asks of projects.

## Rules for changes
1. **Evidence first.** Add or change a requirement because a real project needed it (link the issue, incident or PR), or because an established source recommends it (name it). No speculative rules.
2. **One place per fact.** Rules (`.claude/rules/standard/`) are the short, mandatory form; `standards/` hold the detail and rationale; `methodology/` holds process; prompts (`.claude/commands/`) reference those files instead of repeating them. If you find a duplicate, keep one and link to it.
3. **Mark the level.** Every requirement is **MUST**, **SHOULD** or **MAY**. A new MUST is a minor version bump; changing or removing a MUST is a major one.
4. **Stay technology-agnostic.** Stack-specific advice goes in clearly marked examples (`examples/`, `automation/` variants), never in a MUST.
5. **Decisions about the standard itself** are ADRs in [docs/adr/](docs/adr/README.md).
6. **Never** add secrets, customer data, internal hostnames or another project's private configuration.

## Workflow
```bash
git switch -c docs/<short-slug>
# edit
scripts/validate.sh            # links, YAML, actionlint, shellcheck, agent/command frontmatter, adopt.py dry run
# update CHANGELOG.md (and VERSION when releasing)
git commit -m "docs(standards): <what changed>"
```
Open a PR with the PR template's sections (what and why, evidence, validation, impact on adopted projects). Tag a release (`git tag v0.2.0`) when the version changes, so projects can pin it.

## Updating adopted projects
After a release, in each project: `python3 ~/ai-engineering-standard/scripts/adopt.py . --update`, review the diff (rules, agents, commands, vendored copy), run the project's checks, and open a PR named `chore: adopt engineering standard vX.Y.Z`. Project-specific rules and templates already copied are never overwritten.
