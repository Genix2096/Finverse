# GitHub governance

## Verified repository state (2026-12-05)

- Repository visibility is public.
- PR #2 (`chore/repository-governance`) is open and must remain independently reviewable.
- The repository Rulesets API returned an empty list. Branch-protection inspection returned 403 to the connected GitHub integration, so branch protection is unverified.
- The connected integration cannot create repository rulesets. No ruleset or branch protection is claimed as configured.
- Repository code scanning is not enabled. Both CodeQL analyses initialize and build but fail during SARIF upload with “Code scanning is not enabled for this repository.” No successful SARIF upload or security finding visibility is confirmed.

## Required checks

Use GitHub's check names after observing successful runs on the branch to be protected. PR #2 run 3 reports these workflow jobs:

- `Backend / test` — passed.
- `Frontend / lint` — passed.
- `Frontend / typecheck` — passed.
- `Frontend / build` — passed.
- `Security / npm dependency audit` — passed as a reporting job; its command intentionally continues on audit findings, so a green check does not mean dependencies are vulnerability-free.
- `Security / CodeQL (javascript-typescript)` — failed because repository code scanning is disabled.
- `Security / CodeQL (java)` — failed because repository code scanning is disabled.

Do not make either failing CodeQL check required until code scanning is enabled and SARIF upload succeeds. Add the successful audit job as a required check only if the owner accepts its report-only semantics. Workflow permissions are limited to `contents: read` for build workflows and `contents: read`, `actions: read`, and `security-events: write` for the Security workflow.

## Owner setup: rulesets

In **Settings → Rules → Rulesets**, create and verify these active rulesets:

### `main-protection`

- Target branch `main`.
- Require a pull request; require conversation resolution.
- Set required approvals to zero while there is one maintainer. When independent maintainers join, increase this to one or more and verify the owner can satisfy the rule.
- Block force pushes and branch deletion.
- Do not grant bypass to agents or broad roles. Keep the owner able to manually merge their own PR through the normal PR flow.
- Require the branch to be up to date when practical. Add only confirmed, passing check names above.

### `working-branch-protection`

- Target `feature/*`, `fix/*`, `refactor/*`, `docs/*`, `test/*`, `chore/*`, and `security/*`.
- Block force pushes and restrict deletion where supported, while allowing normal pushes and intermediate commits.
- Do not require approvals or checks on every working-branch update.

### `release-tag-protection`

- Target tags `v*`.
- Restrict tag updates and deletion. Preserve owner ability to create new release tags.

After saving each ruleset, revisit the list and confirm it is active and targets the intended refs. Rulesets have not been verified as configured.

## Owner setup: security features

1. Open **Settings → Code security and analysis** and enable code scanning (default setup or the existing advanced workflow, not conflicting duplicate configurations).
2. Re-run the Security workflow and confirm both CodeQL jobs pass and SARIF results appear in **Security → Code scanning** before describing CodeQL as operational or requiring those checks.
3. Enable secret scanning and push protection, Dependabot alerts, and Dependabot security updates where the plan permits. The connected integration does not expose these administration settings.
4. Enable private vulnerability reporting if offered; confirm the Security policy links to the resulting private reporting channel.
5. Review Dependabot PRs before merge. Current Dependabot configuration checks frontend npm, backend Maven, and GitHub Actions monthly.

## CI and collaboration

PR #2 contains the CI workflows and collaboration templates. The observed Backend and Frontend jobs passed on its latest inspected run. The npm audit report artifact was produced; inspect its JSON from the workflow artifact for the full dependency tree and fixes. Earlier PR notes record 8 moderate, 8 high, and 2 critical advisories, including direct `next` dependency advisories with fixes available. No dependency upgrade was applied here. Re-run the audit against the current lockfile before triage; treat every unresolved advisory as open work, not as resolved by a successful workflow.

Issue forms use `bug` and `enhancement`; create these labels if absent. Suggested additional labels are `feature`, `refactor`, `documentation`, `security`, areas `frontend`, `backend`, `database`, `ai`, `authentication`, `infrastructure`, and priorities `priority: critical`, `priority: high`, `priority: medium`, `priority: low`. Do not configure a CODEOWNERS username until the owner confirms the exact handle.

## Releases

Use Semantic Versioning: `MAJOR.MINOR.PATCH` (for example, `v1.0.0`, `v1.1.0`, `v1.1.1`). Prepare release notes from user-visible changes, fixes, migration/deployment notes, and known limitations. The owner creates a GitHub release from a protected `v*` tag after the release commit has passed the confirmed checks.

For a production hotfix, branch `fix/<short-description>` from the affected release or `main` as appropriate, make a focused patch, run relevant checks, and submit a PR for owner review and manual merge. Tag the reviewed release commit with the next patch version; do not move or replace a published tag.

## Secret and history review

`.gitignore` excludes `.env`, local `.env.*.local`, and `creds.json`. This is not proof that secrets are absent from tracked files or history. GitHub secret-scanning alert endpoints and local authenticated `gh` are unavailable in this environment, so neither current nor historical secret exposure can be certified. The owner should enable scanning, inspect repository alerts and historical findings without publishing secret values, and follow the private incident process for any exposure. Do not rewrite history or rotate credentials as part of this governance change.
