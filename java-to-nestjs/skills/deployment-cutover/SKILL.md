---
name: deployment-cutover
description: Plan and run the move to the new hosting - code repository, rehearsal with a copy of the data, switch day, checks and rollback. Use once all modules are migrated.
---
# Deployment and cutover

Plan first, then execute one step at a time. Every change to DNS, hosting, data or a live server needs the owner's
yes. Secrets are typed by the owner into the host's panel, never into chat, code or Git.

## 1. Check limits
Database size, largest stored file, host database type and version, per-database and packet limits, whether
background timers survive, how the host builds and starts a Node app.

## 2. Prepare code
The server serves the built frontend if the host has no separate web server. One root `build` and `start`. New
migration files inside the new code folder. A names-only list of settings.

## 3. New repository
Fresh history, no Java folder, private. Old history often holds passwords and personal data. Prove a clean copy
builds and passes tests.

## 4. Rehearsal on a temporary address
Copy of the data; mark unsent outbox rows as failed **before** the app first starts; only the owner's own address
and number allowed. Test existing logins, old documents, new PDFs, uploads, codes, and the client IP in the logs.
Delete the temporary site **and its database** afterwards.

## 5. Switch day
Lower the DNS TTL beforehand. Creating a website on the real domain may repoint it at once: do that only now.
1. Stop the old application (database stays up). 2. Check waiting outbox messages. 3. Final backup, verify it
completed. 4. Import, apply new migrations, compare table counts. 5. Settings, then deploy. 6. Read the server log;
fix one setting at a time. 7. Real logins, one message of each kind, one small payment per account, webhooks.

## 6. After
Change seeded passwords, keep the old server stopped for a while, schedule backups and test a restore.
Rollback: point DNS back and start the old app; data entered since must be copied by hand.

## Traps seen in real migrations
A mistyped setting name; a missing `PORT`; a doubled `=` in a value; a CDN changing the number of proxies;
importing without first selecting the database; MariaDB where MySQL was assumed; a "not imported" database that
looks like an app fault.
