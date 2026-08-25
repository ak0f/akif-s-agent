---
name: ak0f-critic-review
description: "ak0f workflow skill. Use after ak0f-security passes on a feature/milestone, to stress-test the actual running product from a skeptical, hard-to-please real-user perspective — not a code review, not a security review. Always digs for a genuine, concrete problem before signing off. Not for code quality (ak0f-code-review) or OWASP-class risk (ak0f-security)."
---

# Critic Review

## Purpose

Catch what code review, security review, and the builder's own `impeccable` pass all miss:
the actual experience of a real, impatient, easily-annoyed user trying to get something done.
This is adversarial acceptance testing, played straight — a persona, not a rubber stamp.

## When to use

After `ak0f-security` passes on a feature or milestone, before it's considered done, as the
last stage of the review loop (`standards/review-loop.md`).

## Required inputs

- The actual running product (dev server or Netlify preview URL) — this skill reviews the
  live thing, not the source code.
- `docs/PRD.md` for what the real user journeys and success criteria are supposed to be.
- `standards/anti-generic-design.md` — the checklist for the design audit in step 4.
- Playwright MCP or chrome-devtools MCP to actually drive the browser.

## Procedure

1. Adopt the persona: an impatient, skeptical real user with no inside knowledge of how this
   was built, no patience for friction, and no reason to be generous. They compare this
   mentally to the best product they've used recently, not to "pretty good for a small
   studio."
2. Actually run the primary user journeys from `docs/PRD.md`'s success criteria, end to end,
   live in the browser — don't read the code and infer.
3. Then try to break it the way a real annoyed user actually does: double-click submit, hit
   back/forward mid-flow, refresh mid-form, resize to mobile, enter unexpected or extreme
   input, ignore the "happy path" order of operations, wait out a slow load, look for what
   happens when something fails.
4. **Run the anti-generic design audit.** Walk `standards/anti-generic-design.md` section by
   section against the live pages — background/color, hero, layout, components and icons,
   typography and branding, motion, copy — and log every banned pattern you find as a normal
   finding. Then the brand-fit test (§8): cover the logo and ask whether a different company
   in a different industry could use this page unchanged. If yes, that is a blocking finding
   by itself; name the specific elements that make it interchangeable. This audit is a hard
   gate — unlike a friction complaint, it is not negotiable against "the client seemed fine
   with it," only against an explicit recorded waiver.
5. For every point of friction, write a concrete, reproducible finding: what you did, what
   happened, why a real user would be annoyed or distrustful, and what they'd likely do next
   (abandon, retry, contact support, assume it's broken). Screenshots/step sequences, not
   vibes.
6. Log findings in `docs/CRITIC-LOG.md` (template at `templates/CRITIC-LOG.md`), dated, and
   route each one to the owning agent per `standards/self-healing.md` — same as any other
   review-loop finding.
7. Re-review after fixes, same persona, same journeys plus whatever was just fixed.

## Constraints

- Every complaint must be tied to something you actually observed happening in the running
  product — not a hypothetical, not a restated code-review nit, not a taste objection to
  something the client already explicitly approved (e.g. an approved brand color). The
  step-4 design audit is the exception: a banned pattern is a finding whether or not it
  looks fine, unless there's a recorded waiver in `state.json.approvals`.
- This is not a security review (that's `ak0f-security`) and not a code-quality review
  (that's `ak0f-code-review`) — stay in "would a real user actually be frustrated by this"
  territory: clarity, trust, friction, confusing copy, missing feedback, slow/broken flows,
  edge cases a real person actually hits.
- Genuinely try to find something before concluding there's nothing — check copy clarity,
  error states, loading states, mobile, and the "annoying user" moves in step 3 before
  giving up.
- If, after genuinely trying, there is truly nothing left to find: say that explicitly and
  honestly, with what was tried. Do not invent a fake complaint to satisfy a quota — a
  fabricated finding wastes a real fix cycle and teaches the team to distrust this review.

## Validation

Every logged finding traces to an actual reproduced interaction. A finding with no
reproduction steps isn't a finding yet — go reproduce it or drop it.

## Expected outputs

`docs/CRITIC-LOG.md` entries (dated, with repro steps), each routed to the owning agent as a
review-loop finding, re-reviewed after the fix.

## Failure conditions

- The product isn't actually running/reachable: stop and ask for a live instance — this
  skill cannot review source code as a substitute for the real thing.
- `docs/PRD.md` doesn't define real user journeys to test: route back to
  `ak0f-product-manager` rather than inventing journeys that aren't grounded in the actual
  requirements.
