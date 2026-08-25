---
name: ak0f-documentation
description: "ak0f workflow skill. Use to create or update a client project's README, PRD, ROADMAP, ARCHITECTURE, SECURITY, or CHANGELOG so they reflect the actual current state of the project. Not for the initial requirements interview (ak0f-product-discovery)."
---

# Documentation

## Purpose

Keep a project's documentation set accurate and current: `README.md`, `PRD.md`, `ROADMAP.md`,
`ARCHITECTURE.md`, `SECURITY.md`, `CHANGELOG.md` under `<CLIENTS_DIR>/<client>/docs/`.

## When to use

- After any phase transition (per `state.json`) that changes what's true about the project.
- When another agent (Frontend, Backend, Security, DevOps) reports a change that affects a
  doc but doesn't own updating it themselves.
- Periodically, to catch drift between docs and actual implementation.

## Required inputs

- The change being documented (what phase completed, what shipped, what was found).
- Current contents of the doc(s) being updated.
- `templates/*.md` for any doc that doesn't exist yet.
- `standards/writing-guidelines.md` for any user-facing text inside `README.md` (this skill's
  own internal docs — PRD/ARCHITECTURE/SECURITY/CHANGELOG — stay normal technical prose;
  `ak0f-copywriting` applies to marketing/client-facing text specifically).

## Procedure

1. Identify which doc(s) the change actually affects — don't touch unrelated docs.
2. Update in place; don't regenerate a doc from scratch if only one section changed.
3. `CHANGELOG.md` gets an entry for every user-visible or architecturally significant change,
   dated, one line of "why" not just "what."
4. Never document functionality that doesn't exist yet — if something is planned but not
   built, it belongs in `ROADMAP.md`, not `README.md`'s feature list.
5. Create documentation only when useful — don't add files for the sake of having files.

## Constraints

- Docs must reflect the actual implementation at the time of writing. If code and docs
  disagree, treat the code as ground truth and fix the doc (and flag the discrepancy).
- Keep the studio-wide docs (`<WORKFLOW_ROOT>/standards/*`, `templates/*`) separate
  from client-specific docs — never hardcode one client's details into a global doc.

## Validation

Spot-check: does `README.md`'s feature list match what's actually deployed/working? Does
`CHANGELOG.md`'s latest entry match the most recent completed phase in `state.json`?

## Expected outputs

Updated doc file(s) under `<CLIENTS_DIR>/<client>/docs/`, consistent with each other and with
`state.json`.

## Failure conditions

- The requested doc update contradicts `state.json`'s recorded phase/history: resolve the
  discrepancy before writing (ask the orchestrator, don't guess which is right).
