# Reusable prompts

Each prompt is a Claude Code slash command in [`.claude/commands/`](../.claude/commands/project-init.md); `adopt.py` installs them into every project. They reference the methodology and standards instead of repeating them, so improving a standard improves every prompt. In other agents, paste the command file's body (replace `$ARGUMENTS`).

| # | Purpose | Command | Read-only? | Stops for human |
|---|---|---|---|---|
| 1 | New project initialization | [`/project-init <brief>`](../.claude/commands/project-init.md) | writes docs only | at the approval gate |
| 2 | Existing project discovery | [`/project-discover [focus]`](../.claude/commands/project-discover.md) | yes (writes the report) | questions for the human |
| 3 | Architecture assessment | [`/arch-assess <subject>`](../.claude/commands/arch-assess.md) | yes | ADR needed? |
| 4 | ADR creation | [`/adr-new <decision>`](../.claude/commands/adr-new.md) | writes a Proposed ADR | acceptance |
| 5 | Feature discovery and roadmap | [`/roadmap <goal>`](../.claude/commands/roadmap.md) | writes the roadmap | approval |
| 6 | GitHub issue generation | [`/issues-generate [roadmap]`](../.claude/commands/issues-generate.md) | creates issues after "go" | dry run |
| 7 | Pre-implementation approval | [`/approval-gate <scope>`](../.claude/commands/approval-gate.md) | yes | yes/no/changes |
| 8 | Feature implementation | [`/implement-issue <n>`](../.claude/commands/implement-issue.md) | no (branch + PR) | escalations, merge |
| 9 | Code review | [`/review-change [pr]`](../.claude/commands/review-change.md) | yes | — |
| 10 | Security and SOC 2 audit | [`/security-audit [scope]`](../.claude/commands/security-audit.md) | writes the audit report | risk acceptance |
| 11 | Test coverage assessment | [`/test-assess [scope]`](../.claude/commands/test-assess.md) | yes | — |
| 12 | Production readiness | [`/prod-readiness <release>`](../.claude/commands/prod-readiness.md) | yes | go/no-go |
| 13 | Deployment and rollback assessment | [`/deploy-assess <range>`](../.claude/commands/deploy-assess.md) | yes | go/no-go |

## Typical sequences
- **New project**: 1 → 3/4 (as needed) → 10 → 5 → 6 → 7 → 8 (repeat) → 12 → 13.
- **Existing project**: 2 → 10 → 11 → 5 → 6 → 7 → 8.
- **Every PR**: 8 → 9. **Every release**: 13. **Quarterly**: 10.

The full hand-off prompt for a new agent is in [project-initiation.md](../methodology/project-initiation.md#hand-off-prompt-for-a-new-agent).
