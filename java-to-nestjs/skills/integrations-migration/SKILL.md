---
name: integrations-migration
description: Migrate external integrations (payments and webhooks, WhatsApp, one-time codes, email, outbox, PDF, file storage, maps) to NestJS. Use for any module that calls or receives from an outside service.
---
# Integrations

Follow `CLAUDE.md`; read `architecture/INTEGRATIONS.md`. Always gets a security review.

## Preserve
- Payments: server-side amount, signature checks over raw bytes, confirm with the provider before "paid",
  reconcile missed callbacks, unique keys against double capture, never a new charge when the old one cannot be
  checked.
- Messaging: approved template names, language codes and parameter order; consent.
- One-time codes: keyed hash, expiry, attempt and rate limits, never logged; response time must not show whether an
  account exists.
- Outbox: same table and states; claim a row before sending.

## Make testing with real credentials safe
- A recipient allow-list for email and messaging (`MAIL_ONLY_TO`, `..._ONLY_TO`): outside production an empty list
  sends nothing; production refuses to start with it set.
- Refuse live payment keys outside production unless the owner switches that on by name.
- Give each service a check command (`npm run mail:check`) that says in plain words what failed, printing no secret.
- Log provider error codes, never bodies, tokens or recipients.

## Hosting
Do not assume the process stays alive. Keep sessions and anything a paying user depends on in the database.
