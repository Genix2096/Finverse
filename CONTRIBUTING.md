# Contributing to FinVerse

## Workflow

1. Create a branch from the latest `origin/main`.
2. Make the smallest focused change that solves the issue.
3. Run the checks relevant to the changed area.
4. Commit with a Conventional Commit message.
5. Push the branch and open a pull request targeting `main`.

Direct commits, pushes, force-pushes, and merges to `main` are not allowed. The repository owner manually reviews and merges every PR.

## Branch names

Use one of: `feature/`, `fix/`, `refactor/`, `docs/`, `test/`, `chore/`, or `security/`.

Examples: `feature/lesson-search`, `fix/community-pagination`, `chore/ci-workflows`.

## Commits

Use `type(scope): imperative summary`. Supported types are `feat`, `fix`, `refactor`, `test`, `docs`, `style`, `perf`, `chore`, `build`, and `ci`.

Examples: `feat(quiz): add attempt history`, `ci: validate frontend and backend`, `docs: clarify migration workflow`.

## Local checks

Backend changes: `cd backend; ./mvnw test` (or `mvn test` when the wrapper is unavailable).

Frontend changes: `cd frontend; npm ci; npm run lint; npm test; npm run build`.

Do not commit `.env*`, credentials, API keys, database passwords, build output, or generated dependencies. Use local environment variables and CI secrets.

## Pull requests

Use `.github/PULL_REQUEST_TEMPLATE.md`. Describe behavior, affected modules, validation, security implications, migration implications, and any deployment steps. Attach screenshots for UI changes. Keep unrelated cleanup out of the PR.
