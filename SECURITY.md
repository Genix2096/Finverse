# Security policy

## Reporting a vulnerability

Do not open a public issue for a suspected vulnerability. Contact the repository owner privately through the repository's configured GitHub security channel. Include reproduction steps, affected versions/commits, impact, and a suggested mitigation when available.

## Secret handling

Secrets belong in local ignored environment files or GitHub Actions secrets. Never commit `.env*`, `creds.json`, JWT secrets, database passwords, Grok/xAI keys, private keys, or service-role credentials. If a secret is found in a tracked file or history, report it immediately; do not rewrite history or rotate it without owner authorization.

## Security review requirements

Review authentication, authorization and ownership checks for API changes. Review CORS, JWT/session handling, RLS policies, SQL migrations, dependency changes, logging, and external-provider integrations. Public Supabase tables must have RLS and policies that enforce the intended row ownership.

## Supported versions

The default branch contains the supported code. Security fixes should be submitted as focused pull requests and must include relevant tests or a clear explanation when tests are impractical.
