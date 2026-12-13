# Failure reporting

Automated checks that fail when nobody is watching must create work for a person. [report-failure.sh](report-failure.sh) opens a GitHub issue — or comments on the already-open one — so a failure is never lost and never duplicated. Generalized from the reference project's post-deploy reporter, which opens one issue per environment and commit and never rolls back automatically (migrations may already have run).

Install as `scripts/ci/report-failure.sh` (`adopt.py --ci …` copies it). Needs `gh` and `jq` (both preinstalled on GitHub-hosted Ubuntu runners) and a job with `permissions: issues: write`.

## Issue content
Environment, commit SHA, URL, workflow run link, detection time, failing checks, the last log lines (folded), and what to do (roll back or fix forward; close with a note). Labels: `smoke-test-failure` or `scheduled-job-failure`.

## Duplicate prevention
| Kind | One open issue per | Repeat failure |
|---|---|---|
| `smoke` | environment + commit | comment on the open issue |
| `scheduled` | job name | comment on the open issue |
A new commit that fails again gets a new issue (it is a different release).

## Using it in a scheduled job
```yaml
  report:
    needs: backup
    if: failure()
    runs-on: ubuntu-24.04
    permissions:
      contents: read
      issues: write
    steps:
      - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
        with:
          persist-credentials: false
          sparse-checkout: scripts/ci
      - name: Open or update the failure issue
        env:
          GH_TOKEN: ${{ github.token }}
          REPO: ${{ github.repository }}
          KIND: scheduled
          JOB_NAME: Nightly database backup
          RUN_URL: ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}
        run: bash scripts/ci/report-failure.sh
```

## Testing it locally
```bash
DRY_RUN=1 REPO=me/repo KIND=smoke ENVIRONMENT=production SHA=$(git rev-parse HEAD) \
  RUN_URL=https://github.com/me/repo/actions/runs/1 FAILED_CHECKS="Home page: status 500" \
  bash scripts/ci/report-failure.sh
```
`DRY_RUN=1` still lists open issues (read-only) to show whether it would comment or create.

## Rules
- Never put secrets or personal data in `LOG_FILE`; smoke logs contain only URLs and statuses.
- Close every auto-opened issue with the cause and the resolution — the issue history is evidence for change management and monitoring controls (SOC 2 LOG-02, AVL-04).
