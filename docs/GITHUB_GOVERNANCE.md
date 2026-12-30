# GitHub governance

## Verified repository state

The repository is public. As of 2026-12-05, three active repository rulesets have been verified through the GitHub Rulesets API.

### `main-protection`

- Targets `main` and requires pull requests and conversation resolution.
- Requires zero approvals, which fits the current sole-maintainer setup.
- Blocks force pushes and branch deletion.
- Requires these status checks: `Backend / test`, `Frontend / build`, `Frontend / lint`, `Frontend / typecheck`, and `Security / npm dependency audit`.
- CodeQL jobs are not required checks.

### `working-branch-protection`

- Targets `feature/*`, `fix/*`, `refactor/*`, `docs/*`, `test/*`, `chore/*`, and `security/*`.
- Blocks force pushes. Normal pushes and branch deletion are not blocked.

### `release-tag-protection`

- Targets `v*` tags and prevents tag deletion and updates.

## Development and review flow

1. Branch from the latest `origin/main` using an approved branch prefix.
2. Make focused commits using Conventional Commit messages and push the working branch.
3. Open a pull request targeting `main`; do not push directly to `main`.
4. Let the required CI checks complete and resolve review conversations.
5. The repository owner manually reviews and manually merges the PR. The zero-approval rule accommodates the sole maintainer; it does not remove PR or CI requirements.

## CI and CodeQL status

The Security workflow at `.github/workflows/security.yml` runs for pull requests targeting `main`, scheduled runs, and manual dispatch. It analyzes Java and JavaScript/TypeScript and has `security-events: write` permission.

Both CodeQL jobs and the npm audit job succeeded in Security workflow run #19 on `main` commit `f416857`. This confirms the workflow completed, but does not establish that there are no security findings. A High severity finding was reported for disabled Spring CSRF protection in `SecurityConfig.java`; investigate separately against frontend JWT storage and Authorization-header behavior. Do not treat the finding as resolved by this documentation update.

The `Security / npm dependency audit` job is a required check but is report-only: the audit step uses `continue-on-error` and uploads an `npm-audit-report` artifact. A successful check does not indicate a clean dependency tree. Historical notes reported 18 advisories (8 moderate, 8 high, 2 critical); that is not a current count. Inspect the latest artifact to establish current vulnerable packages and remediation options before triage. No dependency upgrades are included here.

## Security settings needing owner verification

Do not assume these features are enabled until the owner checks repository settings:

- Secret scanning.
- Push protection.
- Private vulnerability reporting.

Dependabot is not used. The owner removed it on 2026-12-30, and libraries are updated by hand; see [Library updates](SECURITY_FOLLOW_UP.md#library-updates).

## Releases

Use Semantic Versioning (`MAJOR.MINOR.PATCH`), for example `v1.0.0`, `v1.1.0`, and `v1.1.1`. Prepare release notes from user-visible changes, fixes, migration/deployment notes, and known limitations. The owner creates a release from a reviewed commit after required checks pass. The `v*` tag ruleset protects published tags from updates and deletion.

For production fixes, use a focused `fix/<short-description>` branch from the appropriate release or `main`, run the relevant checks, and submit a PR for owner review and manual merge. Tag the reviewed hotfix commit with the next patch version; do not move or replace a published release tag.
