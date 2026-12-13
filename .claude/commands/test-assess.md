---
description: Assess test coverage and strategy for the project or a change; list missing tests by risk and the validation commands. Read-only.
argument-hint: [scope: path, feature, PR, or empty for the whole project]
---
# Test coverage assessment

Scope: $ARGUMENTS (if empty: whole project)

Links are relative to this file. Use [the testing standard](../../standards/testing/README.md).

1. Ask the test-agent to map the existing layers (unit, integration, contract, e2e, smoke, security/load), how each runs locally and in CI, and their runtime.
2. Run the suites that are safe locally and the coverage tool if the project has one; report numbers as measured, not estimated.
3. Rank gaps by risk: money, authorization, data loss/migrations, public contracts, critical user journeys, then the rest. Note flaky patterns and tests touching shared systems.
4. Propose concrete tests (file, case, assertion) and validation commands, grouped as issues.

Output a table: area · risk · existing tests · gap · proposed test · priority. Do not write the tests in this command.
