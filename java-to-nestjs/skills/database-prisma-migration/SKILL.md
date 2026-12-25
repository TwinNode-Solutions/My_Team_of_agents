---
name: database-prisma-migration
description: Map JPA entities and a Flyway or Liquibase managed MySQL/MariaDB schema to Prisma without changing existing data. Use for Prisma models, queries, constraints, transactions and new migrations.
---
# Database and Prisma

Follow `CLAUDE.md`; read `docs/migration/architecture/DATABASE_SCHEMA.md`.

- Never connect to production; never run `db push`, `db pull` or `migrate` against it.
- Prisma maps the existing schema as is (`@map`, native types, decimal and datetime precision, unique keys, FK
  actions). While Java is the rollback reference it owns the schema.
- New tables are additive migration files. Keep a copy inside the new code folder, because the new repository may
  not contain the Java folder. Guard files that may be applied by hand with `IF NOT EXISTS`.
- List what JPA did implicitly (cascades, auditing timestamps, converters, `@Version`) and implement it.
- Keep transaction boundaries and row locks. A network call inside a transaction needs a shorter deadline than the
  transaction timeout.
- Confirm the target server early: **MariaDB or MySQL**, version, database and packet size limits. Check where
  files live (database or disk) before planning the move.
