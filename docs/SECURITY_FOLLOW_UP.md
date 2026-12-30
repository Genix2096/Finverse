# Security follow-up

Status reviewed 2026-12-05. This document tracks security work that remains open; successful workflow runs do not mean the project has no findings.

## CodeQL and code scanning

Both Java and JavaScript/TypeScript CodeQL jobs succeeded, along with the npm audit job, in Security workflow run #19 on `main` commit `f416857`. The Security workflow has `security-events: write` permission and uploads code scanning results. Treat this as a successful analysis run, not evidence that there are no findings. CodeQL jobs are not currently among the five required checks in `main-protection`.

A High severity finding was reported for disabled Spring CSRF protection in `SecurityConfig.java`. CSRF protection is now on and logins use an HttpOnly cookie (ADR 006 in `ARCHITECTURE.md`). Confirm that the alert closes after the next scan of `main`; do not dismiss it by hand.

## npm dependency audit

The `npm dependency audit` job is report-only: it runs `npm audit --audit-level=high --json` with `continue-on-error` and uploads the `npm-audit-report` artifact. A green job confirms the report was generated, not that dependencies are free of vulnerabilities.

Historical notes reported 18 advisories (8 moderate, 8 high, 2 critical). This count may be outdated and must not be presented as current. Download and inspect the latest artifact to identify current direct and transitive vulnerable packages, affected version ranges, and available fixes.

### Triage steps

1. Review the newest `npm-audit-report` artifact and record package paths, severity, affected ranges, and fix availability.
2. Triage critical and high findings first. Prefer compatible patch or minor updates; assess compatibility and run the relevant checks before proposing major upgrades.
3. Track unresolved advisories in an issue, including package paths and upgrade constraints without credentials or private data.
4. Re-run the audit after remediation and close follow-up only when a fresh report verifies the fix or documents an owner-approved mitigation.

No dependency or lockfile changes are part of this documentation update.

## Library updates

Dependabot is not used. Libraries are updated by hand, about every two months, on a normal branch with a pull request. GitHub does not send warnings about unsafe libraries, so check for them at each update:

- Website, in `frontend/`: `npm audit` lists known security problems and `npm outdated` lists newer versions.
- Backend, in `backend/`: `mvn versions:display-dependency-updates versions:display-parent-updates versions:display-property-updates` lists newer versions. It does not show security problems, so look up the libraries in the [GitHub Advisory Database](https://github.com/advisories).

Known points as of 2026-12-30:

- `katex` stays on 0.16 while `rehype-katex` (7.0.1) uses 0.16. Updating only `katex` shows powers in formulas too big. A low-rated advisory (GHSA-238p-pmpm-9mq7) stays open until then.
- `jjwt` 0.13.0 has a high-rated advisory (GHSA-j78m-9g88-c867) without a fixed version. `JwtService` refuses encrypted tokens before the library reads them. Update when a fixed version is released.
- `typescript` stays below 6.1 while `eslint-config-next` requires it.

## Settings awaiting owner confirmation

The following repository security features remain unverified. Do not describe them as enabled until confirmed in repository settings:

- Secret scanning.
- Push protection.
- Private vulnerability reporting.
