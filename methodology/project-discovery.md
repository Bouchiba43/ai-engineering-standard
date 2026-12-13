# Project discovery

Stages 1–2 of the [planning workflow](planning-workflow.md): understand the product (new project) or the codebase (existing project) with evidence. Commands: `/project-init` (new), `/project-discover` (existing).

## A. Discovery questions (new and existing projects)
Ask the human in **one batch**; record answers in the discovery report.
1. **Problem and users**: who are the users and customers? What job do they need done? What do they use today?
2. **Goals and success**: what does success look like in 3 and 12 months? Which metrics?
3. **Scope and non-goals**: what is explicitly out of scope for now?
4. **Constraints**: budget (monthly cloud cost ceiling), deadline, team size, required region/data residency, regulation (data protection, payments, sector rules), required providers or forbidden ones.
5. **Users' context**: devices, connectivity, languages/RTL, accessibility needs.
6. **Data**: what personal or confidential data will be handled? Who are the third parties?
7. **Compliance scope**: which SOC 2 categories apply (Security always; Availability, Processing Integrity, Confidentiality, Privacy?), other frameworks (GDPR, PCI DSS via provider)?
8. **Operations**: who operates production, who is on call, who approves releases?
9. **Approvers**: who accepts ADRs, risks and the roadmap?
10. **Existing assets**: domains, accounts, designs, data to migrate, prior code.

## B. Codebase assessment (existing projects)
Read-only. Collect evidence with commands like:
```bash
git log --oneline -50 && git shortlog -sn --since="6 months ago"
ls -a && cat README.md CLAUDE.md AGENTS.md 2>/dev/null
find . -name "*.md" -path "*/docs/*" | head -100
ls .github/workflows && cat .github/dependabot.yml .github/CODEOWNERS 2>/dev/null
gh issue list --state open --limit 100 && gh pr list --state open
gh api repos/{owner}/{repo} --jq '{visibility, default_branch, security: .security_and_analysis}'
gh api repos/{owner}/{repo}/rulesets; gh api repos/{owner}/{repo}/branches/main/protection
```
Delegate in parallel (see [multi-agent workflow](multi-agent-workflow.md)): architecture, API surface, data, tests, DevOps, security (+ UX/UI if there is a UI). Then the skeptic.

## C. Discovery report structure
`docs/discovery/<YYYY-MM-DD>-discovery.md`:
```markdown
# Discovery — <project> — <date>
Status: draft | reviewed by skeptic | confirmed by <human>

## 1. Context (answers to the discovery questions)
## 2. System map            (components, data stores, interfaces, deployment; Mermaid)
## 3. Decisions in force    (ADRs and de-facto decisions found in code, with evidence)
## 4. Engineering practices (CI/CD, tests, reviews, docs, dependency management) — Verified / Unverified
## 5. Security and compliance status (control table: Implemented (verified) / Partial / Documented only / Missing / N/A)
## 6. Gaps against the standard
## 7. Risks
## 8. Unknowns and questions for the human
## 9. Recommended next steps (candidate issues, not created)
```

## D. Evidence discipline
- Every row in sections 2–6 carries evidence (`path:line`, command output, URL) or the tag **Unverified**.
- A practice described in docs but not found in code/config/CI is **Documented only**.
- Do not "fix" anything during discovery; record it.
- Date the report and never rewrite its findings later; write a new report.
