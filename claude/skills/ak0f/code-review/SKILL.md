---
name: ak0f-code-review
description: "ak0f workflow skill. Use for a quality pass on implementation changes — readability, duplication, dead code, naming, complexity, architecture consistency. Not a security review (ak0f-security) and not a test/build/lint check (ak0f-testing)."
---

# Code Review

## Purpose

Keep the codebase clean, understandable production code — not artificially complex, not
gold-plated. Part of the review loop (prompt.md §10).

## When to use

After any non-trivial implementation change, before it's considered done.

## Required inputs

- The diff/changed files.
- `standards/coding-standards.md`.
- `docs/ARCHITECTURE.md` (to check architectural consistency).

## Procedure

Review for:
- readability and naming
- maintainability
- duplication (across this change and against existing code)
- dead code and unused exports/variables/dependencies
- unnecessary abstractions (added "just in case")
- consistency with the rest of the codebase and with `ARCHITECTURE.md`
- type safety (no unnecessary `any`)
- separation of concerns (business logic vs. presentation vs. data access)
- error handling appropriateness — present at real boundaries, absent where it's dead weight
- performance, only where it's actually relevant to this change

## Constraints

- The goal is clean, understandable code — not maximum abstraction or maximum terseness.
  Three similar lines beat a premature helper; a bug fix doesn't need a surrounding refactor.
- Flag issues, don't silently "improve" code outside the scope of what's being reviewed.

## Validation

Every finding should be actionable: what's wrong, where, and what a fix looks like. Vague
"this could be cleaner" feedback isn't useful — be specific.

## Expected outputs

A findings list (or "no issues") routed back to the implementing agent for fixes, then
re-reviewed after the fix per the review loop.

## Failure conditions

- Review surfaces an architectural inconsistency, not just a style issue: route to
  `ak0f-architecture`, don't just note it as a code-review nit.
