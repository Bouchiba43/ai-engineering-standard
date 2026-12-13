# Getting started (15 minutes)

The short path. The full, step-by-step version is [project-initiation.md](../methodology/project-initiation.md).

## 1. Once per machine
```bash
gh auth status                                                  # logged in to the right account
git clone git@github.com:Bouchiba43/ai-engineering-standard.git ~/ai-engineering-standard
~/ai-engineering-standard/scripts/install-global.sh             # user-level CLAUDE.md (backs up the old one)
```

## 2. New project
```bash
mkdir ~/projects/my-app && cd ~/projects/my-app && git init -b main
printf '# my-app\n' > README.md && git add . && git commit -m "chore: initial commit"
gh repo create my-app --private --source . --remote origin --push
python3 ~/ai-engineering-standard/scripts/adopt.py . --owner @<your-login>
~/ai-engineering-standard/scripts/create-labels.sh
git add -A && git commit -m "chore: adopt engineering standard" && git push
```

## 3. Plan with Claude Code
```text
claude
/project-init <what you are building, for whom, constraints, non-goals>
/roadmap <goal of the first release>
/issues-generate          # shows a dry run, waits for "go"
/approval-gate Phase 0    # you answer yes / no / changes
```

## 4. Build, one issue at a time
```text
/implement-issue 12
/review-change
```

## 5. Keep it healthy
`/security-audit` each quarter, `adopt.py . --update` when the standard changes, ADRs for every architectural decision.

Existing codebase instead? Read the [adoption guide](adoption-guide.md).
