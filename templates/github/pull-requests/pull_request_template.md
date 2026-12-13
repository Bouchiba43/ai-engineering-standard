<!-- One issue per PR. See the implementation workflow in .claude/standard/methodology/implementation-workflow.md -->
Closes #

## What and why

## Files changed and decisions
<!-- Reused modules; ADRs followed or proposed. Architectural changes need an accepted ADR first. -->

## Validation
<!-- Paste the commands you ran and a summary of their real output. -->
- [ ] Issue validation commands pass
- [ ] Format, lint, type check, tests (incl. integration) and build pass
- [ ] Contract changed → generated code regenerated and committed; API changelog updated
- [ ] Schema changed → migration committed, expand-only (destructive steps labelled `E4-destructive-migration`)
- [ ] No breaking change, or labelled `E1-breaking-change` and approved
- [ ] Tests added/updated (regression test for a bug fix); no test weakened or skipped
- [ ] Docs and ADRs updated; docs link check passes
- [ ] No secrets or personal data in code, logs, fixtures or this PR
- [ ] New personal data recorded in the data inventory
- [ ] Security-sensitive change labelled `E5-security-sensitive` and reviewed

## Rollback
<!-- How to undo after release; what does not roll back. -->

## Known limitations / follow-ups
