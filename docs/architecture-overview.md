# How the standard is built

## Layers
```mermaid
flowchart TB
  G[Global user-level CLAUDE.md<br/>principles + stop rules] --> P
  subgraph P[Project repository]
    PC[CLAUDE.md + project rules<br/>concrete stack choices] --> SR[.claude/rules/standard/<br/>mandatory rules, auto-loaded]
    SR --> SV[.claude/standard/<br/>pinned copy: standards, methodology,<br/>templates, checklists, automation]
    AG[.claude/agents/<br/>10 read-only specialists] --> SV
    CM[.claude/commands/<br/>13 prompts] --> SV
  end
```
| Layer | Purpose | Size discipline |
|---|---|---|
| Global `CLAUDE.md` | Principles and stop rules for any repository, even before adoption | ~1 page |
| Rules (`rules/standard/`) | The MUSTs in short form; loaded into every session | ~1 page each |
| Standards, methodology | Detail, rationale, procedures; read on demand via links | as needed |
| Agents | Specialist investigation in a separate context; read-only | 1 page each |
| Commands | Reusable prompts that point to the methodology instead of repeating it | ~1 page each |
| Templates, checklists, automation | Concrete files to copy and gates to pass | — |

Instruction precedence and how project rules may tighten or (with an ADR) relax standard rules: [documentation standard](../standards/documentation/README.md#instruction-hierarchy-for-agents).

## Distribution
Decision: [ADR 0002](adr/0002-distribute-by-vendoring.md). `scripts/adopt.py <project>`:
1. Copies the standard (everything except `.claude/`, root instruction files, `scripts/`, `.github/`) to `<project>/.claude/standard/`, rewriting relative links so they still resolve there; links to files that are not vendored become links to this repository on GitHub at the vendored version.
2. Installs `.claude/rules/standard/`, the agents, the commands and the skill (links rewritten).
3. Copies templates to their destinations **only if the destination does not exist** (`CLAUDE.md`, `AGENTS.md`, `.claude/settings.json`, ADR index/template/0001, architecture README, roadmap, security docs, `.github/` templates, Dependabot), filling the owner and date.
4. With `--ci node|python`: CI, security and PR-check workflows plus `scripts/ci/` smoke and failure-report scripts.
5. Records the version in `.claude/standard/VERSION`.

`--update` refreshes only the managed parts (steps 1, 2, 5); project-owned files are never overwritten. `--dry-run` prints the plan.

## Why agents are read-only
[ADR 0003](adr/0003-read-only-specialists-single-writer.md): one writer (the orchestrator) and human-accepted ADRs make conflicting architectural decisions impossible by construction.

## Validation of this repository
`scripts/validate.sh` checks links and anchors, YAML/JSON syntax, workflows (actionlint), shell scripts (shellcheck), agent/command/skill frontmatter, then adopts the standard into a scratch project (all CI variants) and re-checks every link there. CI runs it on every push ([validation report](validation-report.md)).
