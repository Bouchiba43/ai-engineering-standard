# Git and pull-request rules

Detail: [standards/git/README.md](../../../standards/git/README.md).

1. **MUST** branch from an up-to-date default branch: `<type>/<issue>-<slug>` with type `feat`, `fix`, `chore`, `docs`, `ci` or `refactor` (e.g. `feat/42-order-cancel`).
2. **MUST** write Conventional Commit messages: `type(scope): summary` (`feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `ci`, `build`, `perf`, `revert`); reference the issue.
3. **MUST NOT** push to the default branch or another person's branch, force-push a shared branch, or rewrite published history.
4. **MUST** keep PRs small and focused (one issue). Use the PR template: `Closes #N`, what and why, files and decisions, validation evidence, rollback, limitations.
5. **MUST** rebase on the default branch before review; resolve conflicts by keeping both intents. Regenerate generated files and migrations after a rebase instead of hand-merging them; never edit or renumber a migration already merged.
6. **MUST NOT** merge with red CI or without the review the project requires; never bypass hooks (`--no-verify`).
7. **MUST** label escalations: `E1-breaking-change`, `E2-money`, `E3-client-compat`, `E4-destructive-migration`, `E5-security-sensitive`.
