---
name: qa-regression-testing
description: Verify a migrated module for feature parity with Java - test scenarios, tests, commands and judging output.
---
# QA and regression

Follow `CLAUDE.md`. Build a table: scenario, Java source (`path:line`), expected result, new test, status. Carry
over every Java test or list it as a gap. Cover negative and boundary cases, API shape and status codes, exact
calculation values in the Java numeric type, duplicate and concurrent calls, role permissions and cross-customer
isolation. Test the real browser requests of the existing frontend, including bodyless buttons.

Never weaken or delete a test to get a pass. Synthetic data only. PASS needs real output; otherwise FAIL or BLOCKED.
