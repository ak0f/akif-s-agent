# Self-Healing / Failure Routing

Concrete rules behind prompt.md §10 and §23, referenced by `ak0f-orchestrator` and
`standards/review-loop.md`.

## Routing table

| Failure type | Route to | Notes |
|---|---|---|
| UI/component/responsive/accessibility bug | `ak0f-frontend` | |
| API/data/business-logic/auth bug | `ak0f-backend` | |
| Architecture doesn't fit reality | `ak0f-architect` | Also update `docs/ARCHITECTURE.md` decision log |
| Security finding | `ak0f-security` (classifies) → owning implementer (fixes) → `ak0f-security` (re-reviews) | Never self-closed by the implementer |
| Code quality / duplication / dead code | `ak0f-code-review` (found it) → owning implementer | |
| Test/build/typecheck/lint failure, or a new function shipped with no test | `ak0f-qa` (found it) → owning implementer | |
| Real-user friction/UX/copy/trust issue found on the live product | `ak0f-critic` (found it) → `ak0f-frontend` (UI/copy) or `ak0f-backend` (functional gap), by nature of the issue → `ak0f-critic` (re-reviews) | Last stage of the loop, after Security; findings logged in `docs/CRITIC-LOG.md` |
| Generic/template-looking design (`standards/anti-generic-design.md` violation) | `ak0f-critic` (found it) → `ak0f-frontend` (fixes) → `ak0f-critic` (re-reviews) | Hard gate — blocks the phase transition unless the user waives it explicitly |
| Documentation stale/missing | `ak0f-documentation` | |
| Infra/deploy/CI failure | `ak0f-devops` | |
| Legal/compliance gap | `ak0f-legal` | |
| Requirements gap/ambiguity | `ak0f-product-manager` | Ask the user, don't assume |

## Process

1. **Classify** — which row above does this match? If it spans more than one (e.g. a
   security bug that's also a code-quality issue), route to the most severe category first
   (security > correctness > quality).
2. **Identify the exact cause** — not "tests are failing," but which test, which assertion,
   why. Don't restart the whole project to fix one broken thing.
3. **Assign** to the single responsible agent from the table.
4. **Retry only the relevant part** — implementer fixes, then the stage that originally
   caught the issue re-checks (QA re-runs tests, Security re-reviews, etc.).
5. **Retry limit: 3 attempts** at the same specific issue. If it's still not resolved after
   3, stop looping and escalate to the user: what the issue is, what was tried, why it
   didn't work, and what you think should happen next (prompt.md §23). Never loop
   indefinitely.
6. **Update `state.json`** — failed checks and their resolution status belong in
   `blockedTasks` until resolved, then move to `completedPhases`/history once clean.

## What the orchestrator does NOT do

- Does not pick a fix itself for a category it doesn't own (e.g. doesn't patch a security
  finding directly — routes it to the implementer, then re-verifies via Security).
- Does not mark a phase complete while any hard-gate check (build/typecheck/lint/critical
  security finding) is still failing.
- Does not treat "the user hasn't responded yet" the same as "resolved" — a pending
  human-input blocker stays in `blockedTasks`, not `completedPhases`.
