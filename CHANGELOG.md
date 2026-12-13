# Changelog

All notable changes to the standard. Versions follow semantic versioning: a **major** version changes or removes a MUST, a **minor** version adds requirements, agents, templates or automation, a **patch** fixes wording, links or examples. Projects record the version they vendored in `.claude/standard/VERSION` and move forward with `scripts/adopt.py --update`.

## 0.1.0 — 2026-12-14
First version, extracted from a production project (see [docs/provenance.md](docs/provenance.md)):
- Global engineering rules, architecture and ADR process, security standard, SOC 2 control catalog, testing, documentation, git and DevOps standards.
- Planning methodology (13 stages, stop rules), multi-agent workflow (orchestrator + 10 read-only specialist agents), implementation, review and release workflows.
- Claude Code kit: global `CLAUDE.md`, rules, agents, 13 slash-command prompts, a definition-of-done skill.
- Templates (ADR, issue forms, PR, CODEOWNERS, labels, project `CLAUDE.md`, security runbooks, test plan), checklists and examples.
- GitHub Actions templates (CI for Node and Python, security scanning, reusable deploy with approval, smoke test and failure issue), Dependabot configuration, `adopt.py` installer and `validate.sh`.
