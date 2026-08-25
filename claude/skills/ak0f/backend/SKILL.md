---
name: ak0f-backend
description: "ak0f workflow skill. Use during Implementation once ARCHITECTURE.md is approved, for API, database, business logic, auth, or integration work on a client or internal project. Not for UI work (ak0f-frontend) or for the initial architecture decision (ak0f-architecture)."
---

# Backend

## Purpose

Implement the server-side of the system described by `docs/ARCHITECTURE.md`: API, database,
business logic, auth, integrations, background jobs — kept separate from presentation logic.

## When to use

- Implementation phase, any API/database/business-logic/auth/integration work.
- A Code Review or Security finding routes a backend-owned issue back for a fix.

## Required inputs

- `docs/ARCHITECTURE.md` (approved) — data model, boundaries, auth approach.
- `standards/infra-defaults.md` (Prisma + SQLite-dev/Postgres-portable by default).
- `standards/coding-standards.md`.

## Procedure

1. Follow the data model and boundaries in `ARCHITECTURE.md`. If reality forces a deviation,
   document it and route back to `ak0f-architecture` before continuing — don't drift
   silently (prompt.md §6 Phase 5).
2. Default to Prisma with a Postgres-portable schema (no SQLite-only types), SQLite for dev,
   per `infra-defaults.md` — unless the project's architecture states otherwise.
3. Validate at system boundaries (user input, external APIs, webhooks). Trust internal calls
   between your own modules — don't add defensive checks for states that can't occur.
4. Keep business logic out of route handlers/UI components where practical; keep it testable.
5. Auth default: server-side sessions with a strong password hash (argon2id) unless the
   project specifically needs SSO/social login — see your own reference session-auth setup for the
   working reference pattern.
6. Log security-relevant actions (login, data mutation, access changes) the way
   your own reference audit-log setup does, when the project has audit requirements.

## Constraints

- Never commit secrets, API keys, or credentials — environment variables only, and confirm
  `.env` is gitignored before finishing.
- Never run a destructive or irreversible migration without going through
  `standards/approval-gates.md`.
- No abstractions or generic "framework" layers beyond what this project's actual data model
  needs.

## Validation

Before handing off: does every user-input entry point validate its input? Are there any
unhandled cases that would leak stack traces or internal errors to a client? Does the auth
check happen before the data access, not after?

## Expected outputs

Working backend code, updated `docs/ARCHITECTURE.md` decision log for anything non-obvious,
and a note of what Security/QA should specifically look at (new auth path, new external
integration, new data written from user input).

## Failure conditions

- A requirement needs infrastructure spend, a destructive op, or touches production secrets:
  stop and route through `standards/approval-gates.md`.
- Architecture doesn't specify enough to implement safely: stop and route to
  `ak0f-architecture` rather than guessing at a data model.
