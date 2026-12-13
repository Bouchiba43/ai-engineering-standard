# ADR 0002: Distribute the standard by vendoring a pinned copy into each project

- Status: Accepted
- Date: 2026-12-14
- Deciders: repository owner

## Context
Agents must read the same rules, methodology and templates in every session, including cloud sessions, CI-triggered agents and teammates' machines that do not have this private repository cloned. Rules must be auto-loaded by Claude Code, which reads `.claude/rules/` inside the project. Projects must be able to pin a version and upgrade deliberately.

## Decision
`scripts/adopt.py` copies the standard into `<project>/.claude/standard/` (read-only, versioned by `VERSION`), installs rules into `.claude/rules/standard/` and agents/commands/skills into `.claude/`, rewriting relative links so they resolve in the project. Links to files that are not vendored point to this repository on GitHub at the vendored version. `--update` refreshes only managed files; project-owned files are never overwritten.

## Alternatives considered
| Option | Why not |
|---|---|
| Reference `~/ai-engineering-standard` by absolute path | Missing on other machines, cloud sessions and CI; no version pinning |
| Git submodule | Requires access to the private repository everywhere and extra git steps agents often get wrong; rules still need copying into `.claude/rules/` |
| Claude Code plugin/marketplace | Good for commands and agents, but rules and docs must live in the repository for teammates and non-Claude agents; may be revisited as an addition |
| Copy only rules, link to GitHub for the rest | Agents cannot read private GitHub URLs without credentials |

## Consequences
- Positive: every agent sees the same pinned standard; works offline and in any session; upgrades are reviewed PRs.
- Negative: a few hundred KB of docs per project; upgrades need `adopt.py --update` in each project.

## Validation
`scripts/validate.sh` adopts into a scratch project for each CI variant and checks every link there.
