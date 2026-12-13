# FAQ

**Is this overkill for a small project or a prototype?**
Scale it down, don't skip it: a prototype still gets `adopt.py`, ADR 0001, a short roadmap, issues and CI. Skip staging, DAST, load tests and most conditional controls until real users or data arrive — and record that as an accepted risk.

**Why are agents read-only? Isn't it slower?**
Parallel writers on one codebase create conflicting changes and silent design decisions. Specialists investigate in parallel (fast); one orchestrator applies changes (consistent). See [ADR 0003](adr/0003-read-only-specialists-single-writer.md).

**When should I spawn agents at all?**
For broad investigations (discovery, roadmap review, audits, large or sensitive diffs). For a two-file change, just read the two files. See [delegation rules](../methodology/multi-agent-workflow.md#delegation-rules).

**Does following the SOC 2 catalog make my product SOC 2 compliant?**
No. SOC 2 is an attestation by an independent CPA firm, covering organizational controls this standard cannot provide. The catalog gives you engineering controls, evidence and a gap list. See [SOC 2 overview](../standards/soc2/README.md).

**My GitHub plan doesn't enforce branch protection / environments / secret scanning on private repos. Now what?**
Use the fallbacks: deployer allow-list in the deploy workflow, gitleaks in CI, CODEOWNERS + PR template + agent review, and record the gap as an accepted risk. See [git standard](../standards/git/README.md#repository-settings-baseline).

**Can a project change a standard rule?**
Tighten: yes, in project rules. Relax a MUST: only with an accepted ADR naming the rule, listed in the project's `CLAUDE.md`.

**How do I update projects when the standard changes?**
`python3 ~/ai-engineering-standard/scripts/adopt.py <project> --update`, review the diff, PR. Project-owned files are never overwritten.

**Why vendor a copy instead of referencing this repository?**
Teammates, cloud sessions and CI agents may not have this private repository; a pinned copy makes every agent read the same version. See [ADR 0002](adr/0002-distribute-by-vendoring.md).

**Which model or tool versions does this assume?**
Claude Code with project agents (`.claude/agents/`), commands (`.claude/commands/`), skills and rules (`.claude/rules/`, including `paths:` frontmatter). Other agents (Codex, Cursor…) read `AGENTS.md` → `CLAUDE.md` and the same docs; they just lack the slash commands.

**Where do prompts live?**
As slash commands in `.claude/commands/`, indexed in [prompts/](../prompts/README.md). You can also paste them into any agent.
