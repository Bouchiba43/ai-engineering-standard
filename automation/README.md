# Automation

Reusable automation that enforces the standard. Nothing here is active in this repository's own CI except the validation workflow; projects copy what they need (mostly via `adopt.py`).

| Folder | Contents |
|---|---|
| [github-actions/](github-actions/README.md) | CI (Node, Python), security scanning, PR checks, reusable deploy + production caller, post-deploy smoke workflow |
| [dependabot/](dependabot/README.md) | `dependabot.yml` template and review conventions |
| [smoke-tests/](smoke-tests/README.md) | Configurable read-only smoke test and example checks |
| [failure-reporting/](failure-reporting/README.md) | Issue-opening reporter for failed smoke tests and scheduled jobs, with de-duplication |

Controls supported: SDL-02, SDL-04, VUL-01, CICD-01/02, AVL-04, LOG-02 ([catalog](../standards/soc2/controls.md)).
