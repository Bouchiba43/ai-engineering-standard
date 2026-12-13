# AI-Assisted Engineering Standard

One engineering standard for every project: how to start, plan, architect, build, test, secure, deploy and maintain software when most of the work is done by Claude Code and other AI agents, under human approval.

It is technology-agnostic. Stack-specific choices (language, framework, cloud) are made per project, in that project's ADRs, never here.

> **Status:** v0.1.0. Extracted from a production project (see [docs/provenance.md](docs/provenance.md) for what was verified there and what is new). This repository contains controls mapped to SOC 2 Trust Services Criteria; **using it does not make a system SOC 2 compliant or certified** (see [standards/soc2/README.md](standards/soc2/README.md)).

## The idea in six rules
1. **Plan, then approve, then build.** Planning and implementation are separate phases. No code before a human approves the plan ([methodology/planning-workflow.md](methodology/planning-workflow.md)).
2. **Every actionable step is a GitHub issue**, and every issue has scope, acceptance criteria, validation commands and rollback notes.
3. **Architecture is decided in ADRs**, not inside feature PRs. Agents propose (`Proposed`), humans accept ([standards/architecture/adr-process.md](standards/architecture/adr-process.md)).
4. **Specialist agents advise; one orchestrator implements.** Ten read-only agents investigate and challenge; only the orchestrating session writes code, so no two agents make conflicting decisions ([methodology/multi-agent-workflow.md](methodology/multi-agent-workflow.md)).
5. **Evidence over claims.** A control, test or feature counts as done only with evidence: a passing check, a file, a run URL.
6. **Automation enforces what reviews forget:** CI, dependency updates, secret scanning, post-deploy smoke tests that open an issue on failure ([automation/](automation/README.md)).

## Start here
| You want to… | Read |
|---|---|
| Start a new project | [methodology/project-initiation.md](methodology/project-initiation.md) (step by step, with commands and prompts) |
| Adopt the standard in an existing project | [docs/adoption-guide.md](docs/adoption-guide.md) |
| Understand how the pieces fit | [docs/architecture-overview.md](docs/architecture-overview.md) |
| Get going in 15 minutes | [docs/getting-started.md](docs/getting-started.md) |
| Reuse a prompt | [prompts/README.md](prompts/README.md) |

## Repository map
| Path | Contents |
|---|---|
| [`.claude/`](.claude/CLAUDE.md) | The Claude Code kit: global instructions, rules (`rules/standard/`), 10 specialist agents, slash commands (the reusable prompts), skills |
| [`standards/`](standards/README.md) | What every project must do: engineering, architecture and ADRs, security, SOC 2 controls, testing, documentation, git, DevOps |
| [`methodology/`](methodology/planning-workflow.md) | How work flows: initiation, discovery, planning, multi-agent, implementation, review, release |
| [`templates/`](templates/README.md) | ADR, GitHub issue forms, PR template, CODEOWNERS, labels, project `CLAUDE.md`, security runbooks, test plan |
| [`automation/`](automation/README.md) | GitHub Actions (CI, security, deploy, smoke test + failure issue), Dependabot, smoke-test and failure-report scripts |
| [`checklists/`](checklists/README.md) | Project creation, architecture review, security review, pre-implementation, pre-merge, production readiness |
| [`examples/`](examples/README.md) | Project structures, ADRs, issues, an implementation plan |
| [`prompts/`](prompts/README.md) | Index of the 13 reusable prompts (each one is a slash command in `.claude/commands/`) |
| [`docs/`](docs/getting-started.md) | Getting started, architecture overview, adoption guide, FAQ, provenance, validation report, this repo's own ADRs |
| [`scripts/`](scripts/adopt.py) | `adopt.py` (install the standard into a project), `install-global.sh`, `create-labels.sh`, `validate.sh` |

## Install into a project (summary)
```bash
git clone git@github.com:Bouchiba43/ai-engineering-standard.git ~/ai-engineering-standard
~/ai-engineering-standard/scripts/install-global.sh          # once per machine: user-level CLAUDE.md
python3 ~/ai-engineering-standard/scripts/adopt.py /path/to/project --ci node   # per project
```
`adopt.py` vendors a pinned copy of the standard into `.claude/standard/`, installs rules, agents and commands, and copies templates only where the project has none. Re-run it with `--update` to move a project to a newer version of the standard. Details: [docs/architecture-overview.md](docs/architecture-overview.md#distribution).

## Requirement levels
**MUST** = mandatory; a deviation needs an accepted ADR in the project. **SHOULD** = recommended; deviate with a reason in the PR. **MAY** = optional. Every standard marks its items this way.

## Maintaining this standard
See [CONTRIBUTING.md](CONTRIBUTING.md). Changes are versioned ([CHANGELOG.md](CHANGELOG.md), [VERSION](VERSION)) and validated by `scripts/validate.sh`.
