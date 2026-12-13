# Runbook: security incidents and personal-data breaches

Use for **security or personal-data** problems: a leaked secret, unauthorised access, data shown to the wrong person, a compromised account (staff, source control, cloud, database), a lost device with production access. For a plain outage, use the rollback in the deployment runbook and come back here only if data or access was affected. Control: INC-01.

Principles: **contain first, then investigate, then notify.** Keep a timeline with UTC times. Never paste secrets, personal data or full logs into chat, issues or the repository.

## 1. Severity
| Level | Examples | Response |
|---|---|---|
| **SEV1 critical** | Personal data read/exported by someone unauthorised; production credentials leaked publicly; admin account of source control/cloud/database taken over; production changed by someone not allowed to deploy | Start now, day or night. Incident lead + a second person. Notification assessment within 24 h |
| **SEV2 high** | Secret exposed to a limited audience; a staff account used by someone else; an access-control bug letting a user see another user's data, not yet shown to be exploited | Start the same day; contain within 4 h |
| **SEV3 low** | Suspicious event without evidence of access (failed attack, scanner, advisory without exploit path) | Working hours, normal issue |
When unsure, pick the higher level.

## 2. Roles and contacts
| Role | Who | Responsibility |
|---|---|---|
| Incident lead | first person confirming the incident, until handed over | runs the checklist, decides, keeps the timeline |
| Production operator | an allowed deployer | deploys, rollbacks, feature flags, role removal |
| Cloud owner | <name> | IAM, secret manager, disabling keys |
| Database owner | <name> | credential resets, point-in-time restore |
| Privacy/legal contact | <name> | regulator and user notification |
Contact details are kept **outside the repository**. Keep at least two people able to act as operator and cloud owner.

## 3. First-hour checklist
- [ ] Open a private incident record (not a public issue): time detected, by whom, what is known.
- [ ] Assign the incident lead and severity.
- [ ] Preserve evidence: workflow runs, audit events, provider logs (export before retention expires).
- [ ] Decide containment (below) and execute it.
- [ ] Tell the team the minimum needed.

## 4. Containment
| Situation | Action |
|---|---|
| Leaked secret | Rotate it now ([rotation runbook](secret-rotation.md)); revoke sessions/tokens it could mint; check its usage logs |
| Compromised account | Disable/suspend; revoke sessions and keys; remove from deployer allow-lists and roles; review its recent actions |
| Access-control bug | Feature flag off or hotfix through an expedited PR; add the regression test |
| Malicious dependency | Pin to a known-good version, rebuild, redeploy; rotate secrets the build could read |

## 5. Notification
Assess within the legal deadline that applies (e.g. 72 hours to the supervisory authority under GDPR-style laws). Record the decision and reasoning even when no notification is required. User notifications: plain language, what happened, what data, what we did, what they should do.

## 6. Recovery and close
Restore from backups if data was altered; verify integrity; monitor for recurrence; post-incident review within 5 business days (timeline, root cause, what worked, actions as issues with owners); close the incident record.

## 7. Drills
Run a tabletop exercise at least once a year (e.g. "a database URL was pasted in a public issue") and record date, participants, gaps found and issues opened.
