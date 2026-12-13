# Access review — <YYYY-QN>

- Reviewer: @<security owner> · Date: YYYY-MM-DD · Control: IAM-01, IAM-02 ([catalog](../../.claude/standard/standards/soc2/controls.md))

Collect current access (no secrets in this file):
```bash
R=<owner>/<repo>
gh api repos/$R/collaborators --jq '.[] | {login, role_name}'
gh api repos/$R/environments --jq '.environments[].name'
gh variable list            # e.g. PROD_DEPLOYERS
# Cloud IAM export, database roles, third-party consoles: list the commands for this project
```

| System | Principal (person or service account) | Role/permission | Still needed? | Action |
|---|---|---|---|---|
| GitHub repository | | | yes/no | keep / reduce / remove |
| Cloud project | | | | |
| Database | | | | |
| Secret manager | | | | |
| Third-party consoles (email, SMS, payments, monitoring) | | | | |

## Changes made
| Change | Done on | Evidence |
|---|---|---|

Sign-off: reviewed and changes applied — @<reviewer>, YYYY-MM-DD.
