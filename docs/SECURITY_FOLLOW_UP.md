# Security follow-up

Status reviewed 2026-12-05. This report records unresolved work; successful completion of an audit workflow is not evidence that the dependency tree is vulnerability-free.

## npm dependency audit

The latest inspected PR #2 notes report 18 advisories in the frontend dependency tree: 8 moderate, 8 high, and 2 critical. The direct `next` dependency is named among affected packages and the notes indicate fixes are available in newer Next.js releases. The current `main` manifest pins `next` and `eslint-config-next` to `16.2.10`; this governance follow-up does not change application dependencies.

The Security workflow runs `npm audit --audit-level=high --json` with `continue-on-error`, then uploads the JSON artifact. That job passed on the inspected run and its artifact exists, but it is report-only. The exact vulnerable transitive dependency paths, patched versions, and currently open advisories require inspection of the artifact generated from the current lockfile. An older count should not be treated as a current count.

### Resolution work

1. Download the `npm-audit-report` artifact from the latest Security workflow run and review package paths, severity, affected ranges, and `fixAvailable` values.
2. Triage critical and high advisories first. Prefer compatible patch/minor releases; assess framework compatibility and run the frontend checks before proposing any major upgrade.
3. Track unresolved advisories in a GitHub issue with package paths and upgrade constraints. Do not paste credentials, environment values, or private data into the issue.
4. Keep the artifact available for each audit run and close the issue only after a fresh audit verifies the resolution or documents an owner-approved mitigation.

## Maven

Dependabot is configured monthly for `/backend`, but the checked workflow set has no Maven vulnerability audit. The earlier advisory counts refer to npm and do not establish Maven status. Review Dependabot alerts and add a Maven audit only after selecting a suitable tool and evaluating false-positive and maintenance costs.

## Code scanning and secrets

Both CodeQL jobs currently fail SARIF upload because GitHub code scanning is disabled for this repository. Enable code scanning in repository settings and rerun before treating the checks as operational. Secret scanning and push protection settings and historical alerts could not be inspected with the available connection; owner verification is required.
