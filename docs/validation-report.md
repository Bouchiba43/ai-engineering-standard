# Validation report — v0.1.0 (2026-12-14)

Evidence that the standard is internally consistent and its automation works. Re-generate with `scripts/validate.sh` (CI runs it with `STRICT=1` on every push: [validate.yml](../.github/workflows/validate.yml)).

## Automated checks (`scripts/validate.sh`, local run, 0 failures, 0 skipped)
Tools: actionlint 1.7.12, shellcheck 0.11.0, gitleaks 8.30.1, PyYAML 6.0.3, Python 3.14, bash 5.

| Check | Result |
|---|---|
| Relative links and `#anchors` in all Markdown (templates checked at their destination) | 453 links, 0 broken |
| YAML/JSON syntax of every file, including each Dependabot ecosystem variant | pass |
| Workflow steps that pipe into `tee` use `shell: bash` (pipefail) | pass (and the guard catches a step with `shell:` removed) |
| 10 agents: frontmatter, name = file name, no write tools, Boundaries/Output sections; 13 commands use `$ARGUMENTS`; skill frontmatter; rules and prompts indexes complete | pass |
| No reference-project strings outside provenance/validation docs | pass |
| shellcheck `--severity=warning` on all 5 shell scripts; `bash -n` | pass |
| Smoke test against a local HTTP server: healthy target passes; bad checks fail and record 2 failing checks | pass |
| Failure reporter dry run: smoke mode opens one issue with the expected title; scheduled mode | pass |
| `adopt.py` into scratch projects with `--ci none`, `node`, `python`: links re-checked in the project (449 each, 0 broken), CODEOWNERS owner filled, VERSION pinned | pass |
| `adopt.py --update` idempotent (no diff after a commit) for all three variants | pass |
| actionlint (with shellcheck) on every installed workflow incl. deploy templates, in node and python projects, and on this repository's workflow | pass |
| gitleaks on the working tree | pass |

## Behaviour checks (manual, recorded)
| Check | Result |
|---|---|
| `bash -e -c 'false \| tee /dev/null'` (GitHub's default when `shell:` is omitted) | rc 0, so the failure is hidden; that is why smoke steps set `shell: bash` |
| `bash -eo pipefail -c 'false \| tee /dev/null'` | rc 1 |
| Deployer allow-list logic: `alice, bob` with actors alice / bob / mallory | 1 / 1 / 0 |
| PR-checks script: issue + rollback / no issue / rollback only a comment / lowercase heading | pass / fail / fail / pass |
| Adoption order of the initiation guide (`--ci none`, then `--ci node`) | npm ecosystem enabled in Dependabot, CI installed, no false CODEOWNERS warning |
| `--update --ci python` | installs only CI files; does not restore project-deleted templates |

## Independent Skeptic review
A separate agent reviewed the repository read-only using the [skeptic-agent](../.claude/agents/skeptic-agent.md) definition. It reported 1 blocker, 5 major and 9 minor findings. All of them were fixed before publication:
| Finding | Fix |
|---|---|
| **Blocker**: smoke step `\| tee` without pipefail could never fail | `shell: bash` on both smoke steps + validator guard |
| Production deploy accepted any ref | Ancestry check: the commit must be on `main` |
| Deployer allow-list fell back from production to the staging list | Explicit per-environment selection, no fallback |
| Guide ran `/project-init` before labels existed | Labels created in step 3 |
| Dependabot ecosystem never enabled after a later `--ci` | `adopt.py` enables it on existing files |
| Instruction precedence stated inconsistently | One statement, referenced from the global file; "Global" renamed "Standard" in `standards/README.md` |
| Ruleset could block merges without a `verify` job; branch name without issue; `$R` undefined; "copy" vs "fill" templates; false CODEOWNERS warning; `--update --ci` ignored; `000000` status; README permissions claim; AI-01 class | Fixed (AI-01 split into AI-01 *AI-assisted development* (B) and AI-02 *AI features* (C)) |
| Examples too close to the reference project | Re-themed to a fictional appointment-booking SaaS |
| Re-run artifact name clash (unknown) | `overwrite: true` on smoke-log uploads |

Open decision raised by the review: the licence (currently "All rights reserved", private use).

## Not verifiable locally
- Workflow templates have not run on GitHub-hosted runners against a real project (they are linted and their scripts tested locally). The repository's own `Validate` workflow runs on GitHub after the first push.
- GitHub plan-dependent features (rulesets, environments, secret scanning on private repositories) depend on the account's plan.
