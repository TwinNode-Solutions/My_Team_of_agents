---
name: migration-module-plan
description: Plan, review, build and verify one module of a Java to NestJS migration, stopping for the owner's approval before any code change. Use for module approvals and returned test output too.
argument-hint: "<module name>"
---
# One module at a time

Module: $ARGUMENTS

Read the "Backend migration" block in `CLAUDE.md`. If there is none, stop: run `/architecture-analyst` first.
With no module named, show the next candidates from `docs/migration/MODULE_BACKLOG.md` and ask.
Load only the module's sections of the architecture documents. Keep its record in
`docs/migration/modules/<module>.md`.

1. **Proposal** (`nestjs-migration-developer`, PROPOSAL mode): Java behaviour, target design, exact file list,
   database changes, risks, rollback.
2. **Review:** `qa-regression-reviewer`; `security-reviewer` for authentication, authorisation, payments, uploads,
   documents, one-time codes, webhooks or personal data; `architecture-reviewer` only for cross-module or schema
   questions.
3. **Stop.** Ask: "Do you approve implementation of [MODULE] in NestJS?" Only the owner's own message counts.
   Record their words and the date. A changed scope needs a new approval.
4. **Implement** the approved file list, review the diff, run the tests (or give the owner the commands if they
   prefer to run them).
5. **Verify** on real output. Say plainly what was not run or not tried. Update the records; ask before the next.

Ask once how the owner wants the work split (who runs tests, who commits) and record it.
