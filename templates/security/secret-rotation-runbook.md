# Runbook: rotating secrets

One section per secret. Controls: SEC-01, SEC-02. **Never write secret values here.**

## Inventory
| Secret | Used by | Stored in | Rotation trigger | Last rotated |
|---|---|---|---|---|
| Database runtime credential | API runtime | <secret manager name> | yearly, on exposure, on people leaving | YYYY-MM-DD |
| Database migration credential | deploy job | CI environment secret | same | |
| Webhook signing key | API | secret manager | on exposure | |
| Third-party API keys | API | secret manager | provider policy / on exposure | |

## Procedure template (copy per secret)
### <Secret name>
1. Create the new credential in the provider (both old and new valid if the provider allows overlap).
2. Store the new value as a new version in the secret manager / CI secret (`gh secret set <NAME> --env production`).
3. Redeploy or restart consumers so they read the new version; verify with the smoke test.
4. Revoke the old credential; verify nothing still uses it (provider logs, error rates).
5. Record the rotation in the log below.

**Rollback:** if consumers fail after step 3, re-enable the previous secret version (if not yet revoked) and redeploy.

## Rotation log
| Date (UTC) | Secret | Reason | By | Verified by |
|---|---|---|---|---|
