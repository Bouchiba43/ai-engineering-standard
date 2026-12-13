# Templates

Starting files copied into projects. **Links inside templates are relative to the file's destination in a project**, not to this folder; `scripts/validate.sh` checks them after adopting into a scratch project.

| Template | Destination in a project | Copied by `adopt.py` |
|---|---|---|
| [adr/template.md](adr/template.md), [adr/README.md](adr/README.md) | `docs/adr/` | yes (with ADR 0001) |
| [project/CLAUDE.md](project/CLAUDE.md), [project/AGENTS.md](project/AGENTS.md) | repository root | yes |
| [project/claude-settings.json](project/claude-settings.json) | `.claude/settings.json` | yes |
| [project/architecture-README.md](project/architecture-README.md) | `docs/architecture/README.md` | yes |
| [project/roadmap.md](project/roadmap.md) | `docs/roadmap.md` | yes |
| [github/issues/](github/issues/implementation-task.yml) (issue forms) | `.github/ISSUE_TEMPLATE/` | yes |
| [github/pull-requests/pull_request_template.md](github/pull-requests/pull_request_template.md) | `.github/pull_request_template.md` | yes |
| [github/CODEOWNERS](github/CODEOWNERS) | `.github/CODEOWNERS` (owner filled from `--owner`) | yes |
| [github/SECURITY.md](github/SECURITY.md) | `.github/SECURITY.md` | yes |
| [github/labels.yml](github/labels.yml) | — (read by `create-labels.sh`) | no |
| [github/ruleset-main.json](github/ruleset-main.json) | — (`gh api … rulesets --input`) | no |
| [security/threat-model.md](security/threat-model.md), [security/access-review.md](security/access-review.md) | `docs/security/` | yes |
| [security/data-inventory.md](security/data-inventory.md) | `docs/privacy/data-inventory.md` | yes |
| [security/incident-runbook.md](security/incident-runbook.md), [security/secret-rotation-runbook.md](security/secret-rotation-runbook.md) | `docs/runbooks/incident.md`, `docs/runbooks/secret-rotation.md` | yes |
| [testing/test-plan.md](testing/test-plan.md) | `docs/testing/<feature>-test-plan.md` when needed | no |
