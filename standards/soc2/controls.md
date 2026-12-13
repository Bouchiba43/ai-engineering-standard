# SOC 2 control catalog

Engineering-focused controls mapped to the AICPA Trust Services Criteria. Read [the overview](README.md) first: these controls support a SOC 2 examination but **do not constitute compliance or certification**. TSC references are to the common criteria (CC), Availability (A), Processing Integrity (PI), Confidentiality (C) and Privacy (P) series; mappings are indicative and must be confirmed with the auditor.

Class: **B** baseline (every project) · **C** conditional (when the trigger applies) · **O** organizational (needs a named human owner). Status values for audits: *Implemented (verified)* · *Partial* · *Documented only* · *Missing* · *N/A* (with reason).

## Summary
| ID | Control | Class | TSC | Owner | Automation |
|---|---|---|---|---|---|
| [GOV-01](#gov-01-security-ownership-and-policies) | Security ownership and policies | O | CC1.1, CC1.3, CC2.1, CC5.3 | Management / project owner | — |
| [GOV-02](#gov-02-risk-assessment) | Risk assessment | O | CC3.1, CC3.2, CC3.3, CC3.4, CC9.1 | Project owner | yes |
| [GOV-03](#gov-03-vendor-and-third-party-management) | Vendor and third-party management | O | CC9.2 | Project owner / privacy contact | yes |
| [GOV-04](#gov-04-personnel-security-and-training) | Personnel security and training | O | CC1.4, CC2.2 | Management | — |
| [SDL-01](#sdl-01-secure-development-lifecycle) | Secure development lifecycle | B | CC8.1, CC3.2 | Security owner | yes |
| [SDL-02](#sdl-02-change-management) | Change management | B | CC8.1 | Platform owner | yes |
| [SDL-03](#sdl-03-code-review-and-approval) | Code review and approval | B | CC8.1 | Project owner | yes |
| [SDL-04](#sdl-04-security-testing) | Security testing | B | CC7.1, CC4.1 | Security owner | yes |
| [SDL-05](#sdl-05-separation-of-environments) | Separation of environments | B | CC8.1, CC6.1 | Platform owner | yes |
| [IAM-01](#iam-01-least-privilege-for-people) | Least privilege for people | B | CC6.1, CC6.3 | Security owner | yes |
| [IAM-02](#iam-02-provisioning-deprovisioning-and-access-reviews) | Provisioning, deprovisioning and access reviews | O | CC6.2, CC6.3 | Security owner | yes |
| [IAM-03](#iam-03-strong-authentication-for-privileged-access) | Strong authentication for privileged access | B | CC6.1 | Security owner | — |
| [IAM-04](#iam-04-application-authentication) | Application authentication | C | CC6.1 | Security owner | yes |
| [IAM-05](#iam-05-application-authorization) | Application authorization | C | CC6.1, CC6.3 | Security owner | yes |
| [IAM-06](#iam-06-machine-identities-and-ci-credentials) | Machine identities and CI credentials | B | CC6.1, CC6.6 | Platform owner | yes |
| [SEC-01](#sec-01-secrets-management) | Secrets management | B | CC6.1, C1.1 | Platform owner | yes |
| [SEC-02](#sec-02-secret-leak-prevention-and-rotation) | Secret leak prevention and rotation | B | CC6.1, CC7.3 | Security owner | yes |
| [DAT-01](#dat-01-data-classification-and-inventory) | Data classification and inventory | B | C1.1, P3.1, P4.1 | Privacy contact | yes |
| [DAT-02](#dat-02-encryption-in-transit) | Encryption in transit | B | CC6.7 | Platform owner | yes |
| [DAT-03](#dat-03-encryption-at-rest) | Encryption at rest | B | CC6.1, C1.1 | Platform owner | — |
| [DAT-04](#dat-04-sensitive-data-handling) | Sensitive data handling | B | C1.1, P4.1 | Security owner | yes |
| [DAT-05](#dat-05-retention-and-disposal) | Retention and disposal | C | C1.2, P4.2, P4.3 | Privacy contact | yes |
| [DAT-06](#dat-06-privacy-rights-and-notice) | Privacy rights and notice | C | P1.1, P2.1, P3.2, P5.1, P5.2, P6.1, P7.1, P8.1 | Privacy contact | — |
| [LOG-01](#log-01-audit-logging) | Audit logging | B | CC7.2, CC4.1 | Security owner | yes |
| [LOG-02](#log-02-monitoring-and-alerting) | Monitoring and alerting | B | CC7.2, A1.1 | Platform owner | yes |
| [LOG-03](#log-03-log-protection-and-retention) | Log protection and retention | B | CC7.2 | Platform owner | — |
| [VUL-01](#vul-01-dependency-management-and-scanning) | Dependency management and scanning | B | CC7.1, CC8.1 | Platform owner | yes |
| [VUL-02](#vul-02-vulnerability-remediation-slas) | Vulnerability remediation SLAs | B | CC7.1, CC7.4 | Security owner | yes |
| [CICD-01](#cicd-01-pipeline-integrity) | Pipeline integrity | B | CC8.1, CC6.8 | Platform owner | yes |
| [CICD-02](#cicd-02-deployment-authorization) | Deployment authorization | B | CC8.1 | Project owner | yes |
| [CICD-03](#cicd-03-configuration-baseline) | Configuration baseline | B | CC7.1, CC8.1 | Platform owner | yes |
| [AVL-01](#avl-01-backups) | Backups | C | A1.2 | Platform owner | yes |
| [AVL-02](#avl-02-restore-testing-and-disaster-recovery) | Restore testing and disaster recovery | C | A1.3 | Platform owner | yes |
| [AVL-03](#avl-03-capacity-and-resilience) | Capacity and resilience | C | A1.1 | Platform owner | yes |
| [AVL-04](#avl-04-post-deploy-verification-and-rollback) | Post-deploy verification and rollback | B | CC8.1, A1.2 | Platform owner | yes |
| [PI-01](#pi-01-input-validation-and-processing-accuracy) | Input validation and processing accuracy | C | PI1.2, PI1.3 | Project owner | yes |
| [PI-02](#pi-02-idempotency-completeness-and-reconciliation) | Idempotency, completeness and reconciliation | C | PI1.4, PI1.5 | Project owner | yes |
| [INC-01](#inc-01-incident-response) | Incident response | B | CC7.3, CC7.4, CC7.5 | Security owner | yes |
| [INC-02](#inc-02-communication-of-commitments-and-changes) | Communication of commitments and changes | O | CC2.2, CC2.3 | Project owner | — |
| [AI-01](#ai-01-ai-assisted-development) | AI-assisted development | B | CC3.2, CC8.1, CC6.1 | Project owner | yes |
| [AI-02](#ai-02-ai-features-in-the-product) | AI features in the product | C | CC3.2, CC6.1, PI1.3, P6.1 | Security owner | yes |

## Governance (organizational)

### GOV-01 Security ownership and policies
| | |
|---|---|
| **Class** | Organizational |
| **TSC** | CC1.1, CC1.3, CC2.1, CC5.3 |
| **Objective** | Security responsibilities and policies are defined, approved and known to everyone who changes the system. |
| **Required practices** | Name the project owner, security owner, platform owner and privacy contact in the project `CLAUDE.md`/architecture README. Keep an information security policy (scope, acceptable use, access, change, incident, data handling) approved by management. |
| **Implementation expectations** | A short written policy set per organization (not per repository); engineering rules in this standard are referenced as the technical procedures. |
| **Validation** | Annual review of policies; roles named in the repository. |
| **Evidence to retain** | Approved policy documents with dates; role list; annual review record. |
| **Responsible role** | Management / project owner |
| **Automation** | — |

### GOV-02 Risk assessment
| | |
|---|---|
| **Class** | Organizational |
| **TSC** | CC3.1, CC3.2, CC3.3, CC3.4, CC9.1 |
| **Objective** | Risks to the system's objectives, including fraud and changes in the environment, are identified, assessed and treated. |
| **Required practices** | Maintain a risk register (likelihood × impact, owner, treatment). Every roadmap includes a risk assessment stage; threat models feed the register. |
| **Implementation expectations** | `docs/security/risk-register.md` or issues labelled `risk`; reviewed at each phase gate and at least annually. |
| **Validation** | Register exists, has owners and review dates; roadmap has a risk section. |
| **Evidence to retain** | Risk register history (git log), roadmap risk sections, review notes. |
| **Responsible role** | Project owner |
| **Automation** | `/roadmap` produces the risk section |

### GOV-03 Vendor and third-party management
| | |
|---|---|
| **Class** | Organizational |
| **TSC** | CC9.2 |
| **Objective** | Risks from vendors and sub-processors (cloud, email, SMS, payments, AI providers) are assessed and monitored. |
| **Required practices** | Inventory every third party that processes data; record their security attestations (SOC 2/ISO 27001 reports), data location and DPA; review annually. |
| **Implementation expectations** | Vendor list in the data inventory (third parties section) with links to their trust pages and contracts. |
| **Validation** | Every external service in the architecture appears in the vendor list. |
| **Evidence to retain** | Vendor list, collected reports/DPAs, annual review record. |
| **Responsible role** | Project owner / privacy contact |
| **Automation** | documentation-agent cross-checks architecture vs vendor list |

### GOV-04 Personnel security and training
| | |
|---|---|
| **Class** | Organizational |
| **TSC** | CC1.4, CC2.2 |
| **Objective** | People with access are competent, trained on security and bound by confidentiality. |
| **Required practices** | Onboarding/offboarding checklist, security awareness training at hire and yearly, confidentiality agreements. |
| **Implementation expectations** | Organizational HR process; engineering contributes the access onboarding/offboarding steps (IAM-02). |
| **Validation** | Training and agreement records exist for every person with production access. |
| **Evidence to retain** | Training completion records, signed agreements, on/offboarding tickets. |
| **Responsible role** | Management |
| **Automation** | — |

## Secure development and change management

### SDL-01 Secure development lifecycle
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC8.1, CC3.2 |
| **Objective** | Security is considered at every stage from planning to operation. |
| **Required practices** | Follow the [planning workflow](../../methodology/planning-workflow.md) (security assessment stage), threat-model sensitive features, E5 labelling, security review before merge. |
| **Implementation expectations** | Rules in `.claude/rules/standard/security.md`; threat models in `docs/security/`; issue and PR templates carry security sections. |
| **Validation** | Sample of merged PRs touching sensitive paths shows E5 label and security review. |
| **Evidence to retain** | Threat models, PRs with security checklist, review comments. |
| **Responsible role** | Security owner |
| **Automation** | Issue/PR templates, CODEOWNERS on sensitive paths |

### SDL-02 Change management
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC8.1 |
| **Objective** | Every change to code, infrastructure and configuration is authorized, tested, reviewed and traceable. |
| **Required practices** | One issue → one branch → one PR; PR template with validation evidence and rollback; no direct pushes to the default branch; infra and config changed through code. |
| **Implementation expectations** | Branch protection/rulesets requiring PR, green checks and (where possible) a review; deploys only from CI. |
| **Validation** | `gh api repos/{o}/{r}/rulesets` or branch protection shows the rules; sample of deploys traces back to merged PRs linked to issues. |
| **Evidence to retain** | PR history, CI runs, deploy runs with commit SHA, issue links. |
| **Responsible role** | Platform owner |
| **Automation** | [ci.yml](../../automation/github-actions/ci-node.yml), branch rulesets, [pr-checks.yml](../../automation/github-actions/pr-checks.yml) |

### SDL-03 Code review and approval
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC8.1 |
| **Objective** | Changes are reviewed by someone other than the author before reaching production; sensitive changes by a designated owner. |
| **Required practices** | Agent review for every PR (`/review-change`); human review for E1–E5, infrastructure, CI and auth paths; CODEOWNERS routes them. |
| **Implementation expectations** | CODEOWNERS file; required review where the plan allows; review recorded on the PR. |
| **Validation** | Every merged PR has an approving review or a documented exception. |
| **Evidence to retain** | PR reviews (GitHub API export), CODEOWNERS history. |
| **Responsible role** | Project owner |
| **Automation** | CODEOWNERS, required reviews |

### SDL-04 Security testing
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.1, CC4.1 |
| **Objective** | Security weaknesses are found before release by automated and manual testing. |
| **Required practices** | Authorization matrix tests, input validation tests, SAST, dependency audit, secret scanning; DAST baseline on non-production; periodic manual review against OWASP ASVS L1 (L2 for payments/sensitive data). |
| **Implementation expectations** | [security.yml](../../automation/github-actions/security.yml) (CodeQL, dependency review, gitleaks) plus project tests. |
| **Validation** | Scans run on every PR / weekly and fail on high findings; ASVS review dated within 12 months. |
| **Evidence to retain** | CI run logs and SARIF results, ASVS review document. |
| **Responsible role** | Security owner |
| **Automation** | security.yml, ZAP baseline (optional) |

### SDL-05 Separation of environments
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC8.1, CC6.1 |
| **Objective** | Development and testing cannot affect production systems or data. |
| **Required practices** | Separate projects/accounts/databases per environment; tests only against throwaway databases or emulators; no production data in development unless anonymised. |
| **Implementation expectations** | Environment configuration in IaC; CI uses service containers; production credentials only in the production environment. |
| **Validation** | Tests' database URL comes from CI services; production secrets scoped to the production environment. |
| **Evidence to retain** | Workflow files, environment secret scoping screenshots/API output. |
| **Responsible role** | Platform owner |
| **Automation** | CI service containers |

## Access control, authentication and authorization

### IAM-01 Least privilege for people
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC6.1, CC6.3 |
| **Objective** | People get only the access their role needs, to the systems they need. |
| **Required practices** | Role-based access to source control, cloud, databases, monitoring; no shared accounts; admin rights limited to named owners. |
| **Implementation expectations** | Access matrix in `docs/security/access.md` (system, role, people); IAM in IaC/bootstrap scripts. |
| **Validation** | Quarterly access review compares the matrix with actual grants. |
| **Evidence to retain** | Access matrix history, IAM export, review records. |
| **Responsible role** | Security owner |
| **Automation** | IAM report workflow (scheduled export) |

### IAM-02 Provisioning, deprovisioning and access reviews
| | |
|---|---|
| **Class** | Organizational |
| **TSC** | CC6.2, CC6.3 |
| **Objective** | Access is granted on approval, removed promptly when no longer needed, and reviewed periodically. |
| **Required practices** | Request/approval recorded (issue); removal within 1 business day of departure; quarterly review of all privileged access. |
| **Implementation expectations** | Access request issue template or ticketing; offboarding checklist includes GitHub, cloud, database, secrets, third-party consoles. |
| **Validation** | Review records each quarter; spot-check leavers. |
| **Evidence to retain** | Access request issues, review records with date and reviewer. |
| **Responsible role** | Security owner |
| **Automation** | Scheduled reminder issue; IAM export |

### IAM-03 Strong authentication for privileged access
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC6.1 |
| **Objective** | Accounts that can change code, infrastructure or data are protected by MFA. |
| **Required practices** | MFA (preferably phishing-resistant) on GitHub, cloud, database and provider consoles; MFA for staff/admin roles inside the application. |
| **Implementation expectations** | Organization/account MFA enforcement; application staff MFA flag. |
| **Validation** | Settings show MFA required; application tests cover staff MFA. |
| **Evidence to retain** | Settings exports/screenshots, test names. |
| **Responsible role** | Security owner |
| **Automation** | — |

### IAM-04 Application authentication
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | CC6.1 |
| **Objective** | Users of the application are reliably identified. Trigger: the application has user accounts. |
| **Required practices** | Proven identity provider; server-side token verification; revocation; rate-limited sign-in; generic errors. |
| **Implementation expectations** | Auth middleware; ADR for the identity provider. |
| **Validation** | Tests: invalid, expired, revoked tokens rejected; rate limits enforced. |
| **Evidence to retain** | Test results, ADR. |
| **Responsible role** | Security owner |
| **Automation** | CI tests |

### IAM-05 Application authorization
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | CC6.1, CC6.3 |
| **Objective** | Users can only do and see what their role and ownership allow. Trigger: more than one role or per-user data. |
| **Required practices** | Deny by default; roles from the server; ownership checks; 404 for other users' objects; authorization matrix test covering every operation. |
| **Implementation expectations** | Central route groups and `requireRole`/ownership helpers; matrix test enumerating the API contract. |
| **Validation** | Matrix test fails when a new operation has no rule. |
| **Evidence to retain** | Test file and CI run. |
| **Responsible role** | Security owner |
| **Automation** | CI tests |

### IAM-06 Machine identities and CI credentials
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC6.1, CC6.6 |
| **Objective** | Service accounts and CI have minimal, short-lived, auditable access. |
| **Required practices** | OIDC/workload identity federation for CI; no long-lived keys; one service account per purpose; least-privilege roles; deploy identity cannot grant itself more rights. |
| **Implementation expectations** | IaC/bootstrap script defines identities and roles; workflow `permissions` minimal per job. |
| **Validation** | IAM export shows no user-managed keys; actionlint/zizmor checks workflows. |
| **Evidence to retain** | IAM export, workflow files, bootstrap script history. |
| **Responsible role** | Platform owner |
| **Automation** | IAM report workflow, actionlint |

## Secrets

### SEC-01 Secrets management
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC6.1, C1.1 |
| **Objective** | Secrets are stored, distributed and used without exposure. |
| **Required practices** | Secret manager only; scoped per environment; injected at runtime; never in code, images, bundles, logs or tickets. |
| **Implementation expectations** | Platform secret manager + CI environment secrets; config validation that fails without them at runtime but not at import. |
| **Validation** | Secret scanning clean; bundle check finds no secrets; code loads without secrets. |
| **Evidence to retain** | Secret scanning status, CI step output. |
| **Responsible role** | Platform owner |
| **Automation** | Push protection, gitleaks in CI |

### SEC-02 Secret leak prevention and rotation
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC6.1, CC7.3 |
| **Objective** | Leaked secrets are blocked or detected and rotated quickly. |
| **Required practices** | Secret scanning with push protection; rotation runbook per secret; rotation on suspected exposure and on people leaving. |
| **Implementation expectations** | Repository security settings; [rotation runbook](../../templates/security/secret-rotation-runbook.md) with a rotation log. |
| **Validation** | `gh api repos/{o}/{r} --jq .security_and_analysis` shows scanning enabled; rotation log entries. |
| **Evidence to retain** | Settings output, rotation log, alert history. |
| **Responsible role** | Security owner |
| **Automation** | GitHub secret scanning, gitleaks |

## Data protection and privacy

### DAT-01 Data classification and inventory
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | C1.1, P3.1, P4.1 |
| **Objective** | The organization knows what data it holds, where, why and for how long. |
| **Required practices** | Data inventory listing each data category, classification, location, purpose, retention, third parties; updated in the same PR that adds data. |
| **Implementation expectations** | [data-inventory.md](../../templates/security/data-inventory.md) in `docs/security/` or `docs/privacy/`. |
| **Validation** | Data-agent compares schema and log fields against the inventory at each audit. |
| **Evidence to retain** | Inventory history; audit report. |
| **Responsible role** | Privacy contact |
| **Automation** | PR template checkbox; data-agent review |

### DAT-02 Encryption in transit
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC6.7 |
| **Objective** | Data moving over networks is protected. |
| **Required practices** | TLS 1.2+ for all external and internal connections; HSTS on web; TLS required by database connections. |
| **Implementation expectations** | Platform TLS; connection strings with `sslmode=require` or equivalent; HSTS header. |
| **Validation** | Smoke test checks HSTS/https redirect; config validator rejects insecure URLs. |
| **Evidence to retain** | Smoke test logs, config. |
| **Responsible role** | Platform owner |
| **Automation** | Post-deploy smoke test |

### DAT-03 Encryption at rest
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC6.1, C1.1 |
| **Objective** | Stored data, backups and logs are encrypted. |
| **Required practices** | Use managed services with encryption at rest enabled; encrypt backups and exports; customer-managed keys only if a requirement says so. |
| **Implementation expectations** | Provider defaults documented in the architecture README; backup job encrypts artifacts. |
| **Validation** | Provider settings verified at each audit. |
| **Evidence to retain** | Provider documentation/settings output. |
| **Responsible role** | Platform owner |
| **Automation** | — |

### DAT-04 Sensitive data handling
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | C1.1, P4.1 |
| **Objective** | Personal and confidential data is minimised, masked and kept out of logs and URLs. |
| **Required practices** | Log redaction by allow-list with tests; masking by default in internal tools with audited reveal; no personal data in analytics, URLs, error trackers. |
| **Implementation expectations** | Logger configuration + redaction tests; masked views. |
| **Validation** | Redaction tests in CI; sample of production logs reviewed. |
| **Evidence to retain** | Test results, log review record. |
| **Responsible role** | Security owner |
| **Automation** | CI tests |

### DAT-05 Retention and disposal
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | C1.2, P4.2, P4.3 |
| **Objective** | Data is deleted or anonymised when its retention period ends. Trigger: personal or confidential data. |
| **Required practices** | Retention period per category; scheduled deletion job with tests; secure deletion of backups by expiry. |
| **Implementation expectations** | Scheduled job + runbook; retention periods in the inventory. |
| **Validation** | Job runs and reports counts; test proves deletion. |
| **Evidence to retain** | Job run logs, test results. |
| **Responsible role** | Privacy contact |
| **Automation** | Scheduled workflow/job |

### DAT-06 Privacy rights and notice
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | P1.1, P2.1, P3.2, P5.1, P5.2, P6.1, P7.1, P8.1 |
| **Objective** | Individuals are informed, their choices honoured, and their requests (access, correction, deletion) handled. Trigger: personal information; Privacy category in scope or required by law (GDPR, local data-protection law). |
| **Required practices** | Privacy notice; consent where required; data-subject request process with deadlines; disclosure only to listed third parties; breach notification procedure. |
| **Implementation expectations** | Notice in the product; request handling runbook; export/delete features or procedures. |
| **Validation** | Requests log shows deadlines met; notice matches the inventory. |
| **Evidence to retain** | Notice versions, request log, breach notifications if any. |
| **Responsible role** | Privacy contact |
| **Automation** | — |

## Logging and monitoring

### LOG-01 Audit logging
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.2, CC4.1 |
| **Objective** | Security-relevant and sensitive actions are recorded and cannot be altered by the application. |
| **Required practices** | Append-only audit events (actor, action, target, time, request id) for privileged sign-ins, role changes, sensitive reads, money movements, exports, deletions, config/flag changes; in the same transaction. |
| **Implementation expectations** | `audit_events` table (or equivalent) protected by grants/triggers; helper used by handlers. |
| **Validation** | Integration test proves append-only; review lists audited actions. |
| **Evidence to retain** | Tests, schema, sample of audit events (no personal data in the sample). |
| **Responsible role** | Security owner |
| **Automation** | CI tests |

### LOG-02 Monitoring and alerting
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.2, A1.1 |
| **Objective** | Anomalies, errors and failures are detected and someone is notified. |
| **Required practices** | Structured logs with request ids; alerts on error rate, failed jobs (backups, retention, deploys), health check failures; alert routing to a person. |
| **Implementation expectations** | Cloud monitoring alert policies in code/scripts; uptime check; failure issues opened automatically by workflows. |
| **Validation** | Alert test (fire a test alert); failed scheduled job opens an issue. |
| **Evidence to retain** | Alert policy definitions, alert history, auto-opened issues. |
| **Responsible role** | Platform owner |
| **Automation** | [post-deploy-smoke.yml](../../automation/github-actions/post-deploy-smoke.yml), scheduled job failure issues |

### LOG-03 Log protection and retention
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.2 |
| **Objective** | Logs are retained long enough for investigation and protected from tampering. |
| **Required practices** | Central log storage with access control; retention ≥ 90 days for application logs, ≥ 1 year for audit logs (or as the data inventory says). |
| **Implementation expectations** | Logging platform retention settings. |
| **Validation** | Settings verified at each audit. |
| **Evidence to retain** | Settings output. |
| **Responsible role** | Platform owner |
| **Automation** | — |

## Vulnerability management

### VUL-01 Dependency management and scanning
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.1, CC8.1 |
| **Objective** | Known-vulnerable or malicious dependencies are detected and updated. |
| **Required practices** | Lockfiles; CI audit failing on high/critical; Dependabot version and security updates with grouping and cooldown; dependency review on PRs. |
| **Implementation expectations** | [dependabot.yml](../../automation/dependabot/dependabot.yml), audit step in CI, dependency-review action. |
| **Validation** | Dependabot PRs flowing; audit step present and failing on test advisories; exceptions dated. |
| **Evidence to retain** | Dependabot PR history, CI logs, exception list. |
| **Responsible role** | Platform owner |
| **Automation** | Dependabot, dependency-review-action, audit step |

### VUL-02 Vulnerability remediation SLAs
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.1, CC7.4 |
| **Objective** | Vulnerabilities are fixed within defined times or risk-accepted by an owner. |
| **Required practices** | Severity-based SLAs ([security standard](../security/README.md#vulnerability-management)); every finding is an issue with severity and due date. |
| **Implementation expectations** | Issue label `security` + severity; weekly triage. |
| **Validation** | No open finding older than its SLA without an accepted-risk record. |
| **Evidence to retain** | Issue history with dates, accepted-risk records. |
| **Responsible role** | Security owner |
| **Automation** | Dependabot alerts, code scanning alerts |

## CI/CD security

### CICD-01 Pipeline integrity
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC8.1, CC6.8 |
| **Objective** | The build and deploy pipeline cannot be tampered with or abused. |
| **Required practices** | Actions pinned by SHA; minimal `permissions`; no untrusted interpolation in `run:`; no secrets for fork PRs; CODEOWNERS on `.github/`; workflow linting. |
| **Implementation expectations** | Workflow templates in this standard; actionlint in CI. |
| **Validation** | actionlint passes; review of `permissions` per job; pin check. |
| **Evidence to retain** | Workflow files and their history. |
| **Responsible role** | Platform owner |
| **Automation** | actionlint, Dependabot for actions |

### CICD-02 Deployment authorization
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC8.1 |
| **Objective** | Only authorized people can release to production, and every release is traceable. |
| **Required practices** | Deploys only from CI; production environment with required reviewers or an allow-list check; deploy record with commit SHA and actor. |
| **Implementation expectations** | [deploy workflow](../../automation/github-actions/deploy-reusable.yml) with `environment: production` and approval. |
| **Validation** | Environment protection settings; deploy runs list actor and SHA. |
| **Evidence to retain** | Deploy run history, environment settings. |
| **Responsible role** | Project owner |
| **Automation** | GitHub environments |

### CICD-03 Configuration baseline
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.1, CC8.1 |
| **Objective** | Infrastructure and security-relevant configuration are defined in code and drift is detected. |
| **Required practices** | IaC or idempotent bootstrap scripts; config validators in CI (headers, runtime, regions); no unmanaged console changes. |
| **Implementation expectations** | IaC directory; validator scripts run in CI and before deploy. |
| **Validation** | Validator passes; drift check/report where tooling supports it. |
| **Evidence to retain** | IaC history, validator output. |
| **Responsible role** | Platform owner |
| **Automation** | CI validators |

## Availability, backup and recovery

### AVL-01 Backups
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | A1.2 |
| **Objective** | Data can be recovered after loss or corruption. Trigger: durable data (always, in practice). |
| **Required practices** | Automated backups (PITR and/or scheduled dumps to separate storage), encrypted, with retention; backup failure alerts. |
| **Implementation expectations** | Provider PITR + scheduled backup workflow/job. |
| **Validation** | Backup job success history; failure opens an issue. |
| **Evidence to retain** | Backup run logs, storage listing. |
| **Responsible role** | Platform owner |
| **Automation** | Scheduled backup workflow |

### AVL-02 Restore testing and disaster recovery
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | A1.3 |
| **Objective** | Backups actually restore within the RTO/RPO. Trigger: Availability in scope or durable business data. |
| **Required practices** | Automated restore check on a schedule; documented RPO/RTO; DR runbook; annual DR exercise. |
| **Implementation expectations** | Restore-check workflow restoring the latest backup into a throwaway database and running sanity queries. |
| **Validation** | Restore check green; DR exercise record. |
| **Evidence to retain** | Restore check runs, DR exercise notes. |
| **Responsible role** | Platform owner |
| **Automation** | Scheduled restore-check workflow |

### AVL-03 Capacity and resilience
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | A1.1 |
| **Objective** | The system has capacity for expected load and degrades gracefully. Trigger: Availability in scope or an SLA. |
| **Required practices** | Load expectations per critical path; load test before launches; quotas and limits monitored; timeouts, retries and rate limits. |
| **Implementation expectations** | Load test scripts; quota alerts. |
| **Validation** | Load test results meet targets. |
| **Evidence to retain** | Load test reports. |
| **Responsible role** | Platform owner |
| **Automation** | Manual load-test workflow |

### AVL-04 Post-deploy verification and rollback
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC8.1, A1.2 |
| **Objective** | Broken releases are detected immediately and can be rolled back safely. |
| **Required practices** | Read-only smoke test after every deploy; automatic issue on failure; documented rollback (redeploy previous version) compatible with expand-only migrations; rollback drill. |
| **Implementation expectations** | [post-deploy-smoke.yml](../../automation/github-actions/post-deploy-smoke.yml), [report-failure.sh](../../automation/failure-reporting/report-failure.sh), rollback section in every PR. |
| **Validation** | Smoke step in every deploy run; drill record. |
| **Evidence to retain** | Deploy runs, auto-opened issues, drill notes. |
| **Responsible role** | Platform owner |
| **Automation** | Smoke test + failure issue |

## Processing integrity

### PI-01 Input validation and processing accuracy
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | PI1.2, PI1.3 |
| **Objective** | Inputs are complete and valid, and processing produces accurate results. Trigger: transactions, money, orders, data pipelines. |
| **Required practices** | Schema validation of every input; server-side computation of amounts; integer money; state machines with allowed transitions; property-based tests for calculations. |
| **Implementation expectations** | Generated validators; domain modules with tests; database constraints. |
| **Validation** | Tests for invalid inputs and transitions; property tests in CI. |
| **Evidence to retain** | Test results. |
| **Responsible role** | Project owner |
| **Automation** | CI tests |

### PI-02 Idempotency, completeness and reconciliation
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | PI1.4, PI1.5 |
| **Objective** | Each transaction is processed exactly once and outputs are complete and reconcilable. Trigger: payments, retries, queues, external callbacks. |
| **Required practices** | Idempotency keys; deduplication by event id; outbox pattern for side effects; daily reconciliation against the payment/provider records. |
| **Implementation expectations** | Idempotency middleware; outbox table and relay; reconciliation job/report. |
| **Validation** | Tests for duplicate requests; reconciliation report with zero unexplained differences. |
| **Evidence to retain** | Test results, reconciliation reports. |
| **Responsible role** | Project owner |
| **Automation** | Scheduled reconciliation job |

## Incident response and communication

### INC-01 Incident response
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC7.3, CC7.4, CC7.5 |
| **Objective** | Security incidents are detected, contained, communicated, recovered from and learned from. |
| **Required practices** | Incident runbook with severities, roles, first-hour checklist, containment, notification (law-specific deadlines), recovery; post-incident review with actions as issues. |
| **Implementation expectations** | [incident-runbook.md](../../templates/security/incident-runbook.md) in `docs/runbooks/`. |
| **Validation** | Annual tabletop drill; every incident has a timeline and review. |
| **Evidence to retain** | Drill records, incident timelines, post-incident issues. |
| **Responsible role** | Security owner |
| **Automation** | Smoke/alert issues feed detection |

### INC-02 Communication of commitments and changes
| | |
|---|---|
| **Class** | Organizational |
| **TSC** | CC2.2, CC2.3 |
| **Objective** | Users and customers know how to report issues and are told about relevant changes and incidents. |
| **Required practices** | `SECURITY.md` with a reporting channel; status/communication process; terms and notices kept current. |
| **Implementation expectations** | [SECURITY.md template](../../templates/github/SECURITY.md); public contact. |
| **Validation** | Channel tested; notices current. |
| **Evidence to retain** | SECURITY.md history, communications sent. |
| **Responsible role** | Project owner |
| **Automation** | — |

## AI-specific

### AI-01 AI-assisted development
| | |
|---|---|
| **Class** | Baseline |
| **TSC** | CC3.2, CC8.1, CC6.1 |
| **Objective** | Changes produced by AI agents are planned, approved, reviewed and evidenced like any other change, and agents cannot exceed their authority. |
| **Required practices** | Agents follow the planning and approval gates; read-only specialist agents; one writer per issue; E1–E5 changes need human approval; agents never merge escalated changes alone, deploy, or change IAM/settings without an explicit request; no secrets or personal data in prompts or agent context beyond what the task needs. |
| **Implementation expectations** | Standard rules in `.claude/rules/standard/`; agent definitions; project `.claude/settings.json` deny-list; PR template with evidence. |
| **Validation** | Sample of agent-authored PRs shows linked approved issue, evidence and required human reviews. |
| **Evidence to retain** | PR history, approval records in issues/roadmap, settings file history. |
| **Responsible role** | Project owner |
| **Automation** | Agent rules, PR checks workflow |

### AI-02 AI features in the product
| | |
|---|---|
| **Class** | Conditional |
| **TSC** | CC3.2, CC6.1, PI1.3, P6.1 |
| **Objective** | AI components of the product do not leak data, follow injected instructions, or act on unchecked output. Trigger: the product calls an AI model. |
| **Required practices** | AI provider in the vendor list with its data-use terms; no secrets or personal data sent unless covered by the agreement; prompt injection treated as untrusted input; model output validated against schemas before use; tool use allow-listed; evaluation suite for prompt/model changes; cost and rate limits. |
| **Implementation expectations** | Output schemas, allow-listed tools, evals in CI, vendor list entry, ADR for the provider. |
| **Validation** | Tests for output validation and injection cases; evals pass on change. |
| **Evidence to retain** | Test and eval results, vendor list, ADR. |
| **Responsible role** | Security owner |
| **Automation** | CI tests and evals |

## Out of scope for engineering
Physical security of data centres (CC6.4) is inherited from the cloud providers: keep their SOC 2 reports (GOV-03). Board oversight, hiring, performance management and the control environment (CC1.2, CC1.5) are organizational and outside this standard.
