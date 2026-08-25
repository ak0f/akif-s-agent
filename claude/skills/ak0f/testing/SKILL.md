---
name: ak0f-testing
description: "ak0f workflow skill (QA). Use to write/run unit, integration, and E2E tests, type checking, linting, and builds for a project, and to validate runtime behavior including edge cases. Not a security review (ak0f-security) and not a style/architecture review (ak0f-code-review)."
---

# Testing (QA)

## Purpose

Verify the implementation actually satisfies `docs/PRD.md` and behaves correctly, including
edge cases — not to inflate a coverage number.

## When to use

Part of the review loop, after implementation and before/alongside code review and security
review (prompt.md §10). Also before Production, as part of the final release checklist
(prompt.md §24).

## Required inputs

- `docs/PRD.md` (what "correct" means for this project) and `docs/ARCHITECTURE.md`.
- The implementation to test.

## Procedure

1. Run and confirm: build succeeds, typecheck passes, lint passes.
2. **Every new function gets a test — no exceptions.** Write tests that reflect actual
   requirements from the PRD — acceptance criteria, not incidental implementation details.
   Do not write meaningless tests solely to raise a coverage number, but "we'll test it
   later" is not an acceptable reason to skip a new function.
3. Cover realistic edge cases: empty states, invalid input, boundary values, concurrent
   access where relevant, failure of an external dependency (e.g. SMTP down, as
   an existing project already handles by logging instead of throwing).
4. **For anything user-facing, do a real runtime pass in an actual browser — Playwright MCP
   or chrome-devtools MCP, both available.** This is mandatory for every UI change, not
   optional when "it looks fine." Prefer Playwright for scripted, repeatable flows (form
   fills, multi-step journeys, assertions on page state) and chrome-devtools MCP for visual
   inspection, console/network debugging, and quick one-off checks. Use whichever fits the
   specific check; both are available, there's no need to pick just one for a whole project.
5. Regression-check: does this change break something that worked before?

## Constraints

- Don't chase 100% coverage as a goal in itself — but don't skip testing a new function
  either. Those aren't in tension: test what the function actually needs to prove, not more.
- Don't skip the live browser runtime check for UI changes just because unit tests pass.

## Validation

A test suite passes locally, `npm run build` is green, every new function added in this pass
has a corresponding test, and at least one real end-to-end click-through happened via
Playwright or chrome-devtools MCP for any user-facing change (mirroring the verification
style already used in a verified-behavior log).

## Expected outputs

Passing test suite, a short verification note (what was run, what was checked live in the
browser, what edge cases were covered) attached to the phase transition in `state.json`.

## Failure conditions

- A test reveals a real bug: route it to the owning agent (Frontend/Backend), don't work
  around it in the test.
- Build/typecheck/lint fails: block the phase transition until green — this is a hard
  precondition for Production (prompt.md §24).
