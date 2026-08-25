---
name: ak0f-architecture
description: "ak0f workflow skill. Use once a project's PRD is approved and it's time to decide system architecture and tech stack, or when an approved architecture needs to change mid-implementation. Not for the initial requirements gathering (ak0f-product-discovery) or for implementation itself."
---

# Architecture

## Purpose

Turn an approved PRD into a concrete, minimal system architecture and tech stack decision,
producing `ARCHITECTURE.md`.

## When to use

- PRD is approved (per `standards/approval-gates.md`) and the project needs
  `docs/ARCHITECTURE.md` before implementation starts.
- Mid-implementation, a frontend/backend agent hits a case the current architecture doesn't
  cover and an architectural change is genuinely needed.

## Required inputs

- Approved `<CLIENTS_DIR>/<client>/docs/PRD.md`.
- `<WORKFLOW_ROOT>/standards/infra-defaults.md` (the studio's default stack).
- Any the memory vault notes relevant to the tech choice (`standards/memory.md`). There is no
  research phase — decide from the standards, the existing stack, and what the client
  already told you (prompt.md §13).
- `templates/ARCHITECTURE.md`.

## Procedure

1. Start from `standards/infra-defaults.md` (Netlify + GitHub + Next.js + TypeScript +
   Tailwind + Prisma). Use these unless the project has a genuine, stated reason not to —
   per prompt.md §20, don't assume every project needs a database, auth, or payments just
   because the defaults exist.
2. Decide only what the PRD actually requires: application boundaries, frontend/backend
   split (or none, if it's static), data model at a high level, auth approach (or none),
   integration points, and how it deploys.
3. Avoid overengineering — prefer the simplest architecture that satisfies the actual
   requirements over one that anticipates hypothetical future needs.
4. Document security boundaries and data flows at a level the Security agent can review
   later (what talks to what, what's trusted, where user input enters the system).
5. Fill `templates/ARCHITECTURE.md` into `<CLIENTS_DIR>/<client>/docs/ARCHITECTURE.md`.
6. If this is a **mid-implementation change**: document the problem, update
   `ARCHITECTURE.md`, and route back through the orchestrator for approval if the change is
   major (per `standards/approval-gates.md`) before implementation continues.

## Constraints

- Don't select infrastructure merely because it's the default — state the reason briefly
  even when the answer is "use the default."
- Don't design for scale or features the PRD doesn't ask for.

## Validation

`ARCHITECTURE.md` should let a Frontend and Backend agent start work without having to guess
at boundaries, data shapes, or which service owns what.

## Expected outputs

- `<CLIENTS_DIR>/<client>/docs/ARCHITECTURE.md`.
- For mid-implementation changes: an updated `ARCHITECTURE.md` plus a note in `CHANGELOG.md`
  explaining what changed and why.

## Failure conditions

- PRD doesn't have enough information to make a real decision: route back to
  `ak0f-product-discovery` rather than guessing.
- A proposed architecture requires infrastructure spend or an approval-gated decision: stop
  and surface it per `standards/approval-gates.md` instead of deciding unilaterally.
