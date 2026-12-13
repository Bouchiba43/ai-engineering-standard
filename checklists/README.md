# Checklists

Use them as gates; answer every item with ✅ + evidence, ❌ + gap/issue, or N/A + reason. Agents fill them; humans sign the gates.

| Checklist | Used at | Command |
|---|---|---|
| [project-creation.md](project-creation.md) | End of project initiation (before the first approval) | — |
| [architecture-review.md](architecture-review.md) | New architecture, every Proposed ADR, boundary-changing PRs | `/arch-assess` |
| [security-review.md](security-review.md) | E5 changes, phase gates, quarterly | `/security-audit` |
| [pre-implementation.md](pre-implementation.md) | Planning stage 12, before each phase or issue | `/approval-gate` |
| [pre-merge.md](pre-merge.md) | Every PR | `/review-change` |
| [production-readiness.md](production-readiness.md) | Before the first production launch and major releases | `/prod-readiness` |
