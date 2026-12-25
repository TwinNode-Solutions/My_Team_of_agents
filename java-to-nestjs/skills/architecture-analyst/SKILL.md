---
name: architecture-analyst
description: Start a Java/Spring Boot to NestJS migration. Analyses the whole repository and writes the evidence-based architecture baseline and migration rules that every other migration skill and agent reads. Manual invocation only. Read-only for application source.
disable-model-invocation: true
argument-hint: "[anything special about this project]"
---
# Architecture Analyst

Owner's notes: $ARGUMENTS

Perform the actual analysis of this repository. Generic advice is a failure. This run also **sets the project up**:
everything the other skills and agents need to know is written where they will read it.

## Boundaries
- Write only: `docs/migration/**` and the "Backend migration" block in `CLAUDE.md` (create either if missing; never
  remove anything else in `CLAUDE.md`).
- Never edit application source, scripts, Docker or CI files. No builds, tests, database or network calls.
- Never open: `.env*`, `target/`, `dist/`, `node_modules/`, logs, uploads, dumps, backups, keys, certificates.
- `application*.yml`, `.properties` and compose files: record property and variable **names** only.
- No subagents.

## Method (write each document as soon as its evidence is gathered)
1. `git status`, `git ls-files`. Find the Java root, the frontend, the schema source (Flyway, Liquibase or JPA),
   the Java version and Spring version. Record uncommitted changes; touch none.
2. Existing docs are claims to verify. Where code disagrees, code wins: record the conflict.
3. Schema: migration scripts in order, then entities and repositories -> `architecture/DATABASE_SCHEMA.md`.
4. Controllers, DTOs, validation, error handling, then the frontend callers -> `architecture/API_CONTRACTS.md`.
5. Security config, sessions, CSRF, roles, one-time codes, ownership checks -> `architecture/SECURITY_ARCHITECTURE.md`.
6. Payments, messaging, email, outbox, schedulers, file storage, PDF/XLSX, maps ->
   `architecture/INTEGRATIONS.md`. For each: real, development stand-in, or absent.
7. Business calculations: formula, numeric type, rounding, scale, constants, and the tests that pin them ->
   `architecture/BUSINESS_RULES.md`.
8. Modules and their dependencies -> `architecture/MIGRATION_MAP.md`, `MODULE_BACKLOG.md` (in build order) and
   `MIGRATION_STATUS.md`.
9. What cannot be proven from code -> `architecture/UNKNOWN_REQUIREMENTS.md`, each with a question for the owner.
10. Secrets or personal data found in source -> `SECURITY_REMEDIATION_PLAN.md` with `path:line` only.
    **Never copy the values.**

## Evidence rule
Every finding cites `path:line`. Unverifiable items are `UNKNOWN`. Never infer a business rule from a name.

## Must be captured for parity
Cookie and CSRF names and flags; password and code hash algorithms; error body shape; status codes; how bodyless and
`null` requests are treated; JSON date, decimal and null formatting; upload limits; pagination; transaction
boundaries; unique keys, locks and idempotency keys; time zones; stored files (database or disk).

## The shared block (this is how the plan reaches every skill and agent)
Write it into `CLAUDE.md` under `## Backend migration`, at most 40 lines:
- One-paragraph architecture summary and links to the documents above.
- **Paths:** Java root (read-only reference), new code folder (default `backend-nest/`), frontend (unchanged).
- Module order and protected behaviour (API shapes, formulas, locks, provider template contracts).
- Rules: preserve behaviour and API contracts; frontend changes need permission; never open `.env*` or production
  data; no source change without the owner's approval naming the module; commit and push belong to the owner
  unless asked; a module is done only when tests actually ran.

## Finish
Mark each document `Status: ESTABLISHED (date, commit)`. Ask the owner the blocking unknowns, including the target
hosting. Report what was analysed and what was not. Stop: do not plan or build a module.
