---
name: ak0f-product-discovery
description: "ak0f workflow skill. Use when starting a new client or internal project from a rough idea, or when a project's PRD is missing/incomplete. Conducts conversational requirements discovery and produces PRD.md. Do not use for updating an already-approved PRD (use ak0f-documentation) or for legal/compliance work (use ak0f-legal)."
---

# Product Discovery

## Purpose

Turn a rough idea ("I want to build X") into a sufficiently specified PRD by asking the
person (the studio's own client, or the studio owner for an internal project) targeted questions —
never by generating requirements from assumptions.

## When to use

- A new entry appears under `<CLIENTS_DIR>/<client>/` with no `docs/PRD.md`, or an internal studio
  project is starting.
- An existing PRD is missing information needed to move to the Architecture phase.

Do not use this skill to keep documentation in sync after implementation — that's
`ak0f-documentation`.

## Required inputs

- The rough idea/one-liner from the user.
- Read access to `<CLIENTS_DIR>/<client>/` (existing docs, onboarding forms, offers,
  contracts, first-conversation notes). Check for these before asking the user something
  already answered in those files.
- `<WORKFLOW_ROOT>/templates/PRD.md`

## Procedure

1. Read whatever already exists for this client (contracts, onboarding docs, prior
   conversations, `state.json` if present). Do not ask about anything already answered there.
2. Ask questions through normal conversational text. **Do not use forms or a rigid
   questionnaire UI.** Ask only what's necessary to reach sufficient specification —
   one topic at a time is fine, batch only genuinely related questions.
3. Cover, as applicable: target users, core functionality, business model, constraints
   (budget, timeline, must-use tech), success criteria, and anything that will materially
   change the product if assumed wrong.
4. Do not assume requirements that materially affect the product. If something is a minor,
   reversible default (e.g. exact button copy), it's fine to propose a default and move on.
5. Fill `templates/PRD.md` into `<CLIENTS_DIR>/<client>/docs/PRD.md`. Any client-facing copy drafted
   along the way (e.g. a suggested tagline) follows `ak0f-copywriting` /
   `standards/writing-guidelines.md` — the PRD document itself stays normal technical prose.
6. Hand back to the orchestrator, which will present the PRD for approval per
   `standards/approval-gates.md` before Planning proceeds.

## Constraints

- No questionnaire UIs, no multi-select forms for the client-facing discovery itself.
- Do not proceed to Architecture or Implementation from this skill — that's the
  orchestrator's job once the PRD is approved.
- Never fabricate a stakeholder's answer to move faster.

## Validation

Before marking discovery complete, confirm the PRD answers: who is this for, what does it
do, why does it exist, what constraints apply, and what does "done" look like. If any of
these are still guesses, keep asking.

## Expected outputs

- `<CLIENTS_DIR>/<client>/docs/PRD.md`, filled from the template.
- A short summary to the orchestrator of what's still uncertain (if anything), so it can be
  flagged during approval rather than silently assumed.

## Failure conditions

- User is unreachable/unresponsive for a required, materially-important question: stop and
  report the specific blocker rather than guessing.
- Existing per-client docs conflict with what the user now says: surface the conflict, don't
  silently pick one.
