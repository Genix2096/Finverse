# Security follow-up

Status reviewed 2026-12-05. This document tracks security work that remains open; successful workflow runs do not mean the project has no findings.

## CodeQL and code scanning

Both Java and JavaScript/TypeScript CodeQL jobs succeeded, along with the npm audit job, in Security workflow run #19 on `main` commit `f416857`. The Security workflow has `security-events: write` permission and uploads code scanning results. Treat this as a successful analysis run, not evidence that there are no findings. CodeQL jobs are not currently among the five required checks in `main-protection`.

A High severity finding was reported for disabled Spring CSRF protection in `SecurityConfig.java`. Keep this finding open for a separate investigation of the frontend's JWT storage and Authorization-header behavior. Do not disable, dismiss, or mark it resolved based only on the workflow succeeding. This documentation task does not change application code.

## npm dependency audit

The `npm dependency audit` job is report-only: it runs `npm audit --audit-level=high --json` with `continue-on-error` and uploads the `npm-audit-report` artifact. A green job confirms the report was generated, not that dependencies are free of vulnerabilities.

Historical notes reported 18 advisories (8 moderate, 8 high, 2 critical). This count may be outdated and must not be presented as current. Download and inspect the latest artifact to identify current direct and transitive vulnerable packages, affected version ranges, and available fixes.

### Triage steps

1. Review the newest `npm-audit-report` artifact and record package paths, severity, affected ranges, and fix availability.
2. Triage critical and high findings first. Prefer compatible patch or minor updates; assess compatibility and run the relevant checks before proposing major upgrades.
3. Track unresolved advisories in an issue, including package paths and upgrade constraints without credentials or private data.
4. Re-run the audit after remediation and close follow-up only when a fresh report verifies the fix or documents an owner-approved mitigation.

No dependency or lockfile changes are part of this documentation update.

## Settings awaiting owner confirmation

The following repository security features remain unverified. Do not describe them as enabled until confirmed in repository settings:

- Secret scanning.
- Push protection.
- Dependabot alerts.
- Dependabot security updates.
- Private vulnerability reporting.
