---
name: nestjs-backend-migration
description: Rules for converting an approved Spring Boot module to NestJS + TypeScript with identical behaviour and API contracts. Use when proposing or implementing backend module code.
---
# NestJS backend migration

Follow the "Backend migration" block in `CLAUDE.md`. Without a recorded approval for the module, propose only.

## Target
Node.js LTS, strict TypeScript, NestJS on Express, Prisma, Vitest, Supertest. Justify each new dependency and check
`npm audit` before keeping it.

## Mapping
Controller -> controller; `@Service` -> provider; DTO -> class or explicit parser; `@ControllerAdvice` -> exception
filter; security filters -> middleware and guards; `@Transactional` -> Prisma interactive transaction;
`@Scheduled` -> worker (see integrations).

## Parity
- Same paths, methods, status codes, field names, error body, cookies and CSRF behaviour.
- Numbers use the Java type: `double` -> `number`; `BigDecimal` -> decimal library with the same precision, scale
  and `RoundingMode`; keep operation order; watch integer division and `Math.round`.
- Spring ignores a request body on a route that reads none. Browsers may send the word `null` there
  (axios does with a JSON content type): accept it.
- Keep fail-closed production guards; amounts and paid state are decided by the server only.
- Reproduce an apparent Java bug and report it; changing behaviour needs approval.
