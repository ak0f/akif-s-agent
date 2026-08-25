# Coding Standards

Applies to every codebase the workflow builds (client and internal). Concretizes `prompt.md`
§12.

## Priorities (in order, when they conflict)

simple > clever
readable > compressed
explicit > magical
reusable > duplicated
necessary > impressive
maintainable > overengineered

## Rules

- No abstraction without a reason that exists *today*, not a hypothetical future requirement.
  Three similar lines beat a premature helper.
- No code merely because a framework allows it (e.g. don't add a state manager because
  Next.js supports one — add it when a real cross-component state need shows up).
- No half-finished implementations and no fallback/error-handling for scenarios that can't
  actually happen. Validate at system boundaries (user input, external APIs), trust internal
  code and framework guarantees elsewhere.
- Default to no comments. Add one only when the *why* isn't obvious from the code — a hidden
  constraint, a workaround for a specific bug, a non-obvious invariant.
- Regularly identify and remove: dead code, duplicate code, unused dependencies, unused
  files/variables, unnecessary abstractions, obsolete docs/config.

## Stack conventions (see `infra-defaults.md` for the "why")

- TypeScript everywhere; no implicit `any` in new code.
- Next.js App Router; server actions for mutations unless there's a specific reason for a
  route handler (e.g. file download, webhook).
- Tailwind for styling; no ad-hoc inline style objects unless dynamic values require it.
- Prisma for anything with a database; SQLite in dev, Postgres-portable schema for
  production.

## Review

Every non-trivial change goes through the review loop (`standards/review-loop.md`): code
review + security + QA. Where those agents aren't available, self-review against this
document before calling work done: readability, duplication, dead code, naming, error
handling, separation of concerns.
