# FinVerse agent instructions

## Scope and safety

- Work only on the task's dedicated branch. Never commit, push, or merge to `main`.
- Start by checking `git status`, the current branch, remotes, and existing changes.
- Preserve unrelated user changes. Do not reset, rebase, rewrite history, or delete files unless explicitly requested.
- Never read, print, commit, or modify `.env*`, `creds.json`, private keys, tokens, or other secret material.
- Keep changes focused. Do not refactor application code during documentation, CI, or governance work.

## Git workflow

- Branch from the latest `origin/main` using `feature/`, `fix/`, `refactor/`, `docs/`, `test/`, `chore/`, or `security/` prefixes.
- Use Conventional Commits: `type(scope): imperative summary`.
- Use small, reviewable commits. Stage only files belonging to that commit.
- Every change destined for `main` goes through a pull request and manual owner review. Do not approve or merge PRs.

## Architecture

FinVerse is a decoupled Next.js App Router frontend in `frontend/` and Spring Boot 4 / Java 21 REST backend in `backend/`. The backend uses Spring Security JWT, Spring Data JPA, PostgreSQL/Supabase, and Flyway. Frontend API clients live in `frontend/lib/`, shared types in `frontend/types/`, and routes under `frontend/app/`.

## Frontend rules

- Follow the existing App Router and route-group conventions.
- Keep API calls in feature API modules and use the shared wrapper in `frontend/lib/api.ts`.
- Keep TypeScript types aligned with backend DTOs. Do not expose server secrets through `NEXT_PUBLIC_*` variables.
- Follow the repository's Next.js agent rules in `frontend/AGENTS.md` and consult the installed Next.js guidance before framework changes.

## Backend and API rules

- Keep controller, service, repository, entity, and DTO responsibilities separate.
- Protect authenticated endpoints with Spring Security and verify ownership at the service layer; do not trust client-supplied user IDs.
- Preserve the `/api` context path and consistent `ApiResponse`/DTO contracts. Document endpoint changes in the PR.
- Validate request bodies and return safe errors without leaking credentials, SQL, stack traces, or provider responses.

## Database and Supabase rules

- Flyway owns schema changes; do not use Hibernate DDL generation.
- Add forward migrations under `backend/src/main/resources/db/migration/` with the next sequential version. Include rollback guidance in `docs/migrations/` when appropriate.
- Review foreign keys, indexes, constraints, transaction behavior, and backward compatibility before merging.
- Keep RLS enabled for exposed Supabase tables and ensure policies enforce ownership, not only authentication.
- Never put service-role keys or database credentials in frontend code, tracked files, logs, or CI output.

## Authentication and security

- Use BCrypt for passwords and JWT validation through the existing security configuration.
- Treat localStorage tokens and readable cookies as sensitive; changes to auth/session handling require a security review.
- Require explicit review for CORS, authorization, RLS, migrations, dependency upgrades, and secret-handling changes.
- Report discovered secrets; do not rotate credentials or rewrite history without owner authorization.

## Testing and documentation

- Backend: run `mvn test` from `backend/` for relevant changes.
- Frontend: run `npm ci`, `npm run lint`, `npm test`, TypeScript validation through the production build, and `npm run build` as applicable.
- Migration changes must be syntax-checked and reviewed against the entity/repository model.
- Update documentation, API contracts, and screenshots when behavior changes. Never claim a check passed unless it ran successfully.

## Pull requests

- Use the repository PR template. Include summary, motivation, affected modules/files, tests, security and migration impact, and screenshots where useful.
- Explain known limitations and any manual GitHub configuration still required.
- A repository owner must manually inspect and merge the PR; agents must stop after opening it.
