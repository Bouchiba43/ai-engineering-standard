# Project initiation guide

How to start **every** new project with this standard, from an empty folder to the first approved issue. Written so you can hand it to a new AI coding agent as-is (see [the hand-off prompt](#hand-off-prompt-for-a-new-agent)). Each step says who does it: 🧑 you, 🤖 the agent, or both.

Prerequisites (once per machine): `git`, `gh` (logged in: `gh auth login`), `python3` ≥ 3.9, Claude Code, and this repository cloned at `~/ai-engineering-standard`.

| # | Step | Who | Output |
|---|---|---|---|
| 1 | [Create the GitHub repository](#step-1-create-the-github-repository) | 🧑/🤖 | Private repo |
| 2 | [Initialize the local project](#step-2-initialize-the-local-project) | 🤖 | First commit |
| 3 | [Adopt the standard](#step-3-adopt-the-standard) | 🤖 | `.claude/`, templates, labels |
| 4 | [Configure Claude Code](#step-4-configure-claude-code) | 🤖 | `.claude/settings.json`, project `CLAUDE.md` |
| 5 | [Install the global rules](#step-5-install-the-global-rules) | 🧑 | User-level `CLAUDE.md` |
| 6 | [Configure the specialist agents](#step-6-configure-the-specialist-agents) | 🤖 | Agents visible in `/agents` |
| 7 | [Establish the architecture](#step-7-establish-the-architecture) | 🤖→🧑 | Architecture README draft |
| 8 | [Create the initial ADRs](#step-8-create-the-initial-adrs) | 🤖→🧑 | Proposed → Accepted ADRs |
| 9 | [Perform project discovery](#step-9-perform-project-discovery) | 🤖+🧑 | Discovery report |
| 10 | [Generate the roadmap](#step-10-generate-the-roadmap) | 🤖 | `docs/roadmap.md` |
| 11 | [Create the GitHub issues](#step-11-create-the-github-issues) | 🤖 after 🧑 "go" | Issues, milestones, roadmap issue |
| 12 | [GitHub Actions and repository settings](#step-12-github-actions-and-repository-settings) | 🤖/🧑 | CI green, settings applied |
| 13 | [Configure Dependabot](#step-13-configure-dependabot) | 🤖 | `.github/dependabot.yml` |
| 14 | [Implement the SOC 2 engineering requirements](#step-14-implement-the-soc-2-engineering-requirements) | 🤖+🧑 | Control table, issues, owners |
| 15 | [Validate the environment](#step-15-validate-the-environment) | 🤖 | Validation evidence |
| 16 | [Start implementation after approval](#step-16-start-implementation-after-approval) | 🧑 then 🤖 | First PR |
| 17 | [Maintain docs and decisions](#step-17-maintain-docs-and-decisions) | 🤖+🧑 | Ongoing |

---

## Step 1: Create the GitHub repository
Confirm the account and that the name is free, then create the repository **private** by default.
```bash
gh auth status
gh api user --jq '{login, type}'                       # expect your personal login, type "User"
NAME=my-project
gh repo view "$(gh api user --jq .login)/$NAME" >/dev/null 2>&1 && echo "EXISTS — choose another name" || echo "free"
mkdir -p ~/projects/$NAME && cd ~/projects/$NAME
```
The repository itself is created after the first commit (step 2) with `gh repo create --source`, so history starts clean. For an organization repository, replace the owner and confirm you are allowed to create it there.

## Step 2: Initialize the local project
```bash
git init -b main
cat > .gitignore <<'EOF'
.env
.env.*
!.env.example
*.pem
*.key
node_modules/
dist/
coverage/
.DS_Store
.claude/settings.local.json
EOF
printf '# %s\n\nOne-paragraph description.\n' "$NAME" > README.md
git add . && git commit -m "chore: initial commit"
gh repo create "$NAME" --private --source . --remote origin --push \
  --description "<one-line description>"
gh repo view --json nameWithOwner,visibility        # expect "PRIVATE"
```
Stack scaffolding (framework generators, `package.json`, `pyproject.toml`) waits until the stack ADRs are accepted (step 8). A placeholder README is enough now.

## Step 3: Adopt the standard
```bash
python3 ~/ai-engineering-standard/scripts/adopt.py . --owner @<your-github-login> --ci none --dry-run   # preview
python3 ~/ai-engineering-standard/scripts/adopt.py . --owner @<your-github-login> --ci none
git status --short
```
`--ci none` for now; re-run with `--ci node` or `--ci python` once the stack is accepted (step 12). What it installs:

| Path | Managed by the standard? | Content |
|---|---|---|
| `.claude/standard/` | Yes (overwritten on `--update`) | Pinned copy of the whole standard + `VERSION` |
| `.claude/rules/standard/` | Yes | Mandatory rules, auto-loaded by Claude Code |
| `.claude/agents/*-agent.md`, `.claude/commands/*.md`, `.claude/skills/definition-of-done/` | Yes | Agents, prompts, skill |
| `CLAUDE.md`, `AGENTS.md`, `.claude/settings.json` | No (copied once) | Project instructions to fill in |
| `docs/adr/` (template, index, 0001), `docs/architecture/README.md`, `docs/roadmap.md` | No | Starting documents |
| `.github/` (issue forms, PR template, CODEOWNERS, SECURITY.md, dependabot.yml, workflows) | No | Templates to adapt |

Create the labels now (the planning commands rely on the E1–E5 and workflow labels):
```bash
~/ai-engineering-standard/scripts/create-labels.sh            # idempotent; labels from templates/github/labels.yml
gh label list --limit 100 | grep -E '^E[1-5]-'                 # 5 escalation labels
```
Commit: `git add -A && git commit -m "chore: adopt engineering standard v$(cat .claude/standard/VERSION)"`.

## Step 4: Configure Claude Code
1. Open `CLAUDE.md` (from [the project template](../templates/project/CLAUDE.md)) and fill the placeholders: purpose, approvers, repository map (later), commands (later), pending decisions. Keep it short; it points to docs.
2. Review `.claude/settings.json` ([template](../templates/project/claude-settings.json)): it denies reading `.env*`/key files and dangerous commands, and allows the read-only commands agents use all the time. Personal tweaks go to `.claude/settings.local.json` (git-ignored).
3. Start Claude Code in the project and check what it loaded:
   ```text
   /memory      → shows CLAUDE.md files and rules (project, user)
   /agents      → lists the 10 specialist agents
   /help        → custom commands: /project-init, /roadmap, /issues-generate, …
   ```

## Step 5: Install the global rules
Once per machine (and again after updating the standard):
```bash
~/ai-engineering-standard/scripts/install-global.sh          # copies .claude/CLAUDE.md to the user-level CLAUDE.md (backs up an existing one)
```
It honours `CLAUDE_CONFIG_DIR` if you use a non-default Claude config directory. The global file holds principles and stop rules for any project; everything project-specific stays in the project.

## Step 6: Configure the specialist agents
The ten agents are installed by step 3 and are read-only by design ([multi-agent workflow](multi-agent-workflow.md)). Per project you may:
- **Add project context** to agents without editing them: write it in project rules (`.claude/rules/<area>.md`), which every agent reads.
- **Add a project-specific agent** (e.g. `payments-agent.md`) in `.claude/agents/` with the same frontmatter and report format.
- **Not** give the standard agents write tools; if a project needs a writing agent, record why in an ADR.

## Step 7: Establish the architecture
Start the planning conversation. Paste this (or use `/project-init <brief>`):
```text
/project-init A web app for <users> to <job>. Constraints: budget <X>/month, region <Y>,
team of <N>, launch <date>, personal data: <yes/no, which>. Non-goals: <…>.
```
The agent asks you the [discovery questions](project-discovery.md#a-discovery-questions-new-and-existing-projects) in one batch; answer them. It then drafts `docs/architecture/README.md` from [the template](../templates/project/architecture-README.md) and the foundational Proposed ADRs.

## Step 8: Create the initial ADRs
ADR 0001 (*Record architecture decisions*) is installed by `adopt.py`. Typical foundational ADRs for a new project, each Proposed with alternatives:
| ADR | Decides |
|---|---|
| 0002 | Language, framework and repository layout (monorepo/packages and boundaries) |
| 0003 | Hosting, regions, environments and deploy model (CI only, approvals) |
| 0004 | System-of-record data store and migration approach |
| 0005 | API style, contract format, error model, versioning |
| 0006 | Authentication provider and authorization model |
| 0007 | Secrets management and CI → cloud authentication |
| 0008 | Observability (logs, alerts) and cost ceiling |
Use `/adr-new <decision>` for each. **You** accept them:
```bash
# after reading each ADR: edit "Status: Accepted", add "Accepted: YYYY-MM-DD by @you", update docs/adr/README.md
git switch -c docs/<issue>-adr-foundations && git add docs/adr && git commit -m "docs(adr): accept foundational decisions" && gh pr create --fill
```
Only now scaffold the stack (framework generator, linters, formatter, test runner) — as the first implementation issue, not ad hoc.

## Step 9: Perform project discovery
For a new project, discovery is the conversation of step 7, saved by the agent in `docs/discovery/<date>-discovery.md`. For an **existing** codebase, run:
```text
/project-discover
```
Read the report; answer its "questions for the human"; confirm it (`Status: confirmed by @you`).

## Step 10: Generate the roadmap
```text
/roadmap Deliver <goal> for <users> by <date>; first release = <smallest useful slice>.
```
The agent runs feature discovery, the parallel specialist review, dependency mapping, risks, phases and the skeptic pass, and writes `docs/roadmap.md` ([template](../templates/project/roadmap.md), [example](../examples/implementation-plans/example-roadmap.md)). Review it; ask for changes until you can approve it. Approve explicitly in the file (`Approved: YYYY-MM-DD by @you at <commit SHA>`).

## Step 11: Create the GitHub issues
```bash
gh api repos/{owner}/{repo}/milestones -f title="Phase 0 — Foundations"   # one per phase (or let /issues-generate do it); labels exist since step 3
```
```text
/issues-generate docs/roadmap.md
```
The agent shows a dry run (table + two full bodies) and waits for your **"go"**, then creates issues in dependency order, fills "Blocked by", and creates and pins the roadmap issue (`gh issue pin <n>`). Verify: `gh issue list --milestone "Phase 0 — Foundations"`.

## Step 12: GitHub Actions and repository settings
After the stack ADR is accepted:
```bash
python3 ~/ai-engineering-standard/scripts/adopt.py . --owner @<your-login> --ci node   # or --ci python: CI + security workflows, scripts/ci/, Dependabot ecosystem
```
Edit `.github/workflows/ci.yml` commands to the project's real scripts (the template documents each step). Deploy workflows ([deploy-reusable.yml](../automation/github-actions/deploy-reusable.yml), [deploy-production.yml](../automation/github-actions/deploy-production.yml)) are added when the hosting ADR is accepted — copy them from `.claude/standard/automation/github-actions/` and fill the provider steps.

Repository settings (🧑 or 🤖 with your explicit OK — these change the repository):
```bash
R=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
gh api -X PATCH repos/$R -F allow_squash_merge=true -F allow_merge_commit=false -F allow_rebase_merge=false \
  -F delete_branch_on_merge=true -F allow_auto_merge=false
gh api -X PUT repos/$R/actions/permissions/workflow -f default_workflow_permissions=read -F can_approve_pull_request_reviews=false
gh api -X PUT repos/$R/vulnerability-alerts                     # Dependabot alerts
gh api -X PUT repos/$R/automated-security-fixes                 # Dependabot security updates
# Only once a CI job named `verify` exists and is green (otherwise nothing can merge):
gh api -X POST repos/$R/rulesets --input .claude/standard/templates/github/ruleset-main.json   # plan permitting
gh api -X PUT repos/$R/environments/production                  # then add reviewers in Settings if your plan allows
gh variable set PROD_DEPLOYERS --body "<your-login>"            # allow-list fallback used by the deploy template
```
If a call answers 403/404 "upgrade" on a private repository, the feature is not in your plan: record it in `docs/security/` as an accepted risk with the compensating control (see [git standard](../standards/git/README.md#repository-settings-baseline)). Verify with `gh api repos/$R --jq '{visibility, security: .security_and_analysis}'`.

Open a PR with the workflows; it must go green before anything else merges.

## Step 13: Configure Dependabot
`adopt.py` copies [dependabot.yml](../automation/dependabot/dependabot.yml) to `.github/dependabot.yml` (only `github-actions` active) and `--ci node|python` enables the npm or pip block. For other stacks, remove the `#<ecosystem>#` prefix of the matching block by hand. Keep only the ecosystems the project uses, set the `directory` of each manifest, and keep `github-actions`. Conventions (grouping, cooldown, labels, review rules): [automation/dependabot/README.md](../automation/dependabot/README.md). Validate: `R=$(gh repo view --json nameWithOwner --jq .nameWithOwner); gh api repos/$R/dependabot/alerts --jq length`, or the *Insights → Dependency graph → Dependabot* tab after merge.

## Step 14: Implement the SOC 2 engineering requirements
```text
/security-audit
```
1. Choose the TSC categories in scope (recorded in the architecture README, *Compliance scope*).
2. The audit lists every control from [the catalog](../standards/soc2/controls.md) with its status. For a new project, most baseline controls are satisfied by steps 3, 12 and 13 (rules, CI, Dependabot, secret scanning, PR template, CODEOWNERS); the rest become issues (`type:security`).
3. Fill the security documents `adopt.py` placed in `docs/security/`, `docs/privacy/` and `docs/runbooks/` (sources: [threat model](../templates/security/threat-model.md), [data inventory](../templates/security/data-inventory.md), [incident runbook](../templates/security/incident-runbook.md), [secret rotation](../templates/security/secret-rotation-runbook.md), [access review](../templates/security/access-review.md)).
4. Name owners for organizational controls (GOV-*, IAM-02, INC-02) in `CLAUDE.md`/architecture README. Unowned = recorded gap.

## Step 15: Validate the environment
Run [the project creation checklist](../checklists/project-creation.md). Minimum evidence:
```bash
R=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
test -f .claude/standard/VERSION && cat .claude/standard/VERSION
ls .claude/agents .claude/commands .claude/rules/standard
gh label list --limit 100 | grep -E '^E[1-5]-'
gh issue list --limit 5 && gh issue list --label decision-needed
gh run list --limit 3                                          # CI ran and is green
gh api repos/$R --jq .visibility                               # "private"
```
In Claude Code: `/approval-gate Phase 0` → every item ✅ or an explicit, accepted exception.

## Step 16: Start implementation after approval
Only after you answer **yes** to the approval gate:
```text
/implement-issue <first issue number>
```
One issue per session (or per git worktree for parallel sessions). The agent plans in the issue, branches, implements, verifies, documents and opens the PR. You review and merge according to your merge policy; deploys happen through the deploy workflow.

## Step 17: Maintain docs and decisions
| Cadence | Activity | Command / file |
|---|---|---|
| Every PR | Docs updated with the code; definition of done | PR template, `definition-of-done` skill |
| Every decision | ADR (Proposed → Accepted), index, architecture README | `/adr-new` |
| Every phase gate | Validation commands, roadmap status, re-plan next phase, security audit delta | `/approval-gate`, `/roadmap` |
| Weekly | Dependabot PRs, security alerts triage, failed scheduled jobs | `gh pr list --author app/dependabot` |
| Quarterly | Security audit, access review, evidence export, risk register review | `/security-audit`, [evidence](../standards/soc2/evidence.md) |
| Each standard release | Update the vendored standard | `python3 ~/ai-engineering-standard/scripts/adopt.py . --update` |
| Yearly | Incident drill, DR/restore exercise, policy review | runbooks |

---

## Hand-off prompt for a new agent
Give this to any AI coding agent starting a project (adjust the brief):
```text
You are starting a new project under my AI-Assisted Engineering Standard.
The standard is at ~/ai-engineering-standard (and, after adoption, vendored in .claude/standard/).
Read, in order: ~/ai-engineering-standard/README.md, methodology/project-initiation.md,
methodology/planning-workflow.md, methodology/multi-agent-workflow.md, .claude/CLAUDE.md.

Project brief: <what, for whom, constraints, non-goals, deadline, budget, data handled>.

Execute project-initiation.md steps 1–11 and 13–15. Rules:
- Verify my GitHub account (gh api user) and that the repository name is free before creating anything; create it private.
- Ask me the discovery questions in one batch before drafting architecture.
- All ADRs stay "Proposed" until I accept them. Show me the issue dry run and wait for "go" before creating issues.
- Ask before changing repository settings.
- Write no application code. Stop at the approval gate (step 15) and report: files created, decisions I must take,
  ADRs to accept, risks, and what step 16 would start with.
```
