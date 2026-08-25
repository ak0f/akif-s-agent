---
name: ak0f-deployment
description: "ak0f workflow skill (DevOps). Use for hosting, deployment, CI/CD, environment variables, and production configuration decisions on a client or internal project, and for the pre-production checklist. Not for GitHub repo/PR management itself (ak0f-github)."
---

# Deployment

## Purpose

Get a project safely from "built" to "live" on infrastructure that matches its actual needs
— defaulting to `standards/infra-defaults.md` (Netlify + GitHub), not choosing infra out of
habit.

## When to use

- Init phase: set up CI/CD, environment templates.
- Production phase: the pre-go-live checklist and the actual deploy.
- Whenever a project's infra needs (DB, storage, email) move from "not yet decided" to
  "needed now."

## Required inputs

- `docs/ARCHITECTURE.md` (deployment section).
- `standards/infra-defaults.md`.
- `standards/approval-gates.md` — production deploy is always a hard gate.

## Procedure

1. Default to Netlify for hosting, GitHub for source, unless the project has a stated reason
   otherwise (`infra-defaults.md`).
1a. **At Init, link the project's GitHub repo to a Netlify site** (Netlify MCP once
   authenticated, `netlify` CLI, or the dashboard's "Import from Git" as a one-time manual
   step — see `standards/mcp-integrations.md`). This turns on **continuous preview
   deploys**: every push `ak0f-github` makes triggers a real, live build automatically.
   This is not the production hard gate — it's how the project gets tested on real
   deployment infrastructure throughout Implementation, per the studio's explicit "test it
   on deployment" requirement. Record the preview URL in `state.json`.
2. Environment variables: template in `.env.example`, real secrets only in the hosting
   provider's env config — never committed.
3. Database: SQLite for dev, confirm the Postgres cutover path is documented (see
   your own reference Prisma setup for the reference pattern) before a project actually needs
   production concurrency.
4. Before any production deploy, confirm the full checklist from prompt.md §24 — this isn't
   optional. In particular for this workflow: build, tests, typecheck, lint, security review,
   dependency review, legal review, documentation current, environment configured, staging
   deploy tested, smoke tests pass.
5. **Production** deploy (pointing a real custom domain at the project), DNS changes, and
   creating paid infrastructure are hard approval gates (`standards/approval-gates.md`) —
   state WHAT/WHY/RISK/COST/WHAT WILL CHANGE and wait for explicit approval every time, not
   just the first time. Netlify's automatic preview-URL builds from step 1a are routine and
   not gated — they're not production traffic.
6. Recommend infrastructure based on the project's actual requirements (traffic, data
   residency, budget) — don't select something merely because it's the default when a
   project's needs genuinely differ.

## Constraints

- Never deploy to production without satisfying the checklist and the approval gate.
- Never handle production secrets outside the hosting provider's secret manager.
- Have a rollback plan before deploying, not after something breaks.

## Validation

Staging/preview deploy tested before production. Smoke test the production deploy
immediately after it goes live.

## Expected outputs

Working CI/CD, a documented deployment process in `docs/ARCHITECTURE.md` or a dedicated
deploy doc, and a completed pre-production checklist attached to the `state.json` phase
transition into `production`.

## Failure conditions

- Any checklist item fails: do not deploy. Fix and re-check rather than shipping partial.
- Infra decision requires spend the user hasn't approved: stop, don't provision it "to see
  if it works."
