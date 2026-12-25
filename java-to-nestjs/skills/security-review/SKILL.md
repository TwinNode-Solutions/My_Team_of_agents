---
name: security-review
description: OWASP-based review of a migrated module or the whole app before going live - auth, isolation, payments, webhooks, documents, secrets. Read-only findings.
---
# Security review

Read-only: report, do not fix. No requests against live systems. Synthetic data only.

## Check what applies
Authentication; deny-by-default authorisation; object ownership (IDOR); SQL and header injection; CSRF; cookies and
session expiry; raw-byte webhook signatures and replay; rate limits and account lockout under parallel requests;
upload type, size and path; secrets and personal data in source, logs and errors; dependencies (`npm audit`).

## Also check across the whole app before going live
Public lookups by countable ids; anonymous endpoints that cost money, send messages or fill storage; state held only
in memory; correct proxy trust setting; production start guards. Compare with the Java controls: weaker is a finding.

Format: `ID | Severity | Evidence path:line | Impact | Fix | Regression test`. FAIL with an open Critical or High;
BLOCKED if evidence is missing; else PASS. Say what was not reviewed.
