---
description: Security and SOC 2 engineering-controls audit of the repository and its automation, separating verified implementation from documentation and gaps. Read-only.
argument-hint: [scope: whole repo, a path, or a control family]
---
# Security and SOC 2 audit

Scope: $ARGUMENTS (if empty: whole repository)

Links are relative to this file. Use [the security standard](../../standards/security/README.md), [the SOC 2 control catalog](../../standards/soc2/controls.md), [the evidence guide](../../standards/soc2/evidence.md) and [the security review checklist](../../checklists/security-review.md).

1. Ask the security-agent to assess each applicable control with status **Implemented (verified)** / **Partial** / **Documented only** / **Missing** / **N/A**, giving evidence (`path:line`, workflow run URL, `gh api` output). Ask the devops-agent for CI/CD, IAM, backups and monitoring controls, the data-agent for data protection and retention.
2. Check automatically where possible: secret scanning and push protection (`gh api repos/{owner}/{repo} --jq .security_and_analysis`), branch protection or rulesets, Dependabot alerts, workflow permissions and SHA pinning, dependency audit output.
3. Run the skeptic-agent on the result to catch "documented = implemented" claims.
4. Write `docs/security/audit-<YYYY-MM-DD>.md`: summary, control table, findings with severity, recommended issues, organizational controls needing a human owner.

State clearly that this is an engineering self-assessment, not a SOC 2 audit or attestation. Never print secret values; never test against production.
