# Review Loop

Per prompt.md §6 Phase 6 and §10: implementation is never "generate once, ship." Every
significant change goes through this loop, and the orchestrator does not advance a project
past a loop stage that hasn't passed.

## The loop

```
CODE (ak0f-frontend / ak0f-backend — every new function gets a test, frontend design work
       goes through the `impeccable` skill)
  ↓
TEST (ak0f-qa: build, typecheck, lint, unit/integration tests, live Playwright/
      chrome-devtools browser check for every UI change)
  ↓
CODE REVIEW (ak0f-code-review: readability, duplication, dead code, consistency)
  ↓
SECURITY REVIEW (ak0f-security: OWASP-class risks, secrets, auth — release gate)
  ↓
CRITIC REVIEW (ak0f-critic: adversarial real-user pass on the live product — always digs
               for a genuine issue, never rubber-stamps; includes the
               standards/anti-generic-design.md audit; see standards/self-healing.md)
  ↓
if findings: FIX (routed back to the owning agent) → TEST again → REVIEW again (same stage
               that found it, then CRITIC again)
  ↓
if clean: phase can advance
```

## Orchestrator responsibilities in the loop

- Run QA before Code Review before Security before Critic — a build that doesn't compile
  isn't worth reviewing for style yet, and there's no point letting the critic click through
  something with an open critical security hole.
- `ak0f-critic` never simply approves — treat "I found nothing after genuinely trying" (with
  what was tried, logged in `docs/CRITIC-LOG.md`) as a valid pass, but a bare approval with no
  attempt shown is not a completed critic review.
- Route every finding to exactly one responsible agent (see `standards/self-healing.md` for
  the full routing table), not back to whoever happens to be active.
- Re-run the stage that found the issue after a fix — a fix is not "done" until re-verified
  by the same check that caught it.
- Track loop iterations in `state.json.activeTasks`; if a specific issue survives 3 fix
  attempts, stop looping and escalate to the user with what was tried and why it didn't
  resolve (prompt.md §23) — don't loop indefinitely.

## What blocks a phase transition

- Failing build, typecheck, lint, or tests (`ak0f-qa`).
- Any open critical/high security finding without explicit user approval to proceed
  (`ak0f-security`, `standards/approval-gates.md`).
- Unresolved architecture inconsistency flagged by Code Review (route to `ak0f-architect`
  before continuing, per prompt.md §6 Phase 5).
- An open `ak0f-critic` finding that hasn't been fixed and re-verified — unless it's
  survived 3 genuine fix attempts, at which point it escalates to the user instead of
  blocking forever (`standards/self-healing.md`).
- An open `standards/anti-generic-design.md` violation on any user-facing surface. This is a
  hard gate, same tier as a failing build: fix it, or record an explicit user waiver in
  `state.json.approvals` with the reason.

## What doesn't block

Low/medium code-review nits that don't affect correctness or security can be logged and
fixed in the same pass without a separate approval round — use judgment, don't turn every
loop iteration into a full stop.
