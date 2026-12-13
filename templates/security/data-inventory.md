# Data inventory and retention register

Every category of personal or confidential data the system holds or sends to third parties. **Update in the same PR that adds a field, file, log field or third-party flow.** Controls: DAT-01, DAT-05, DAT-06, GOV-03 ([catalog](../../.claude/standard/standards/soc2/controls.md)).

## Register
| Data category | Fields / location | Classification | Purpose | Legal basis (if applicable) | Retention | Deletion mechanism | Third parties |
|---|---|---|---|---|---|---|---|
| Account | `users.email`, `users.phone` | personal | sign-in, notifications | contract | account lifetime + 30 days | scheduled job `<name>` | identity provider |
| Logs | request logs (method, path, status, request id) | internal | operations | legitimate interest | 30–90 days | platform retention | logging provider |

## Third parties (sub-processors)
| Provider | Purpose | Data sent | Region | Security attestation | Contract/DPA |
|---|---|---|---|---|---|

## Hosting locations
| Store | Provider | Region | Encryption at rest |
|---|---|---|---|

## Changing this register
Add rows in the PR that introduces the data; the privacy contact reviews changes (CODEOWNERS).
