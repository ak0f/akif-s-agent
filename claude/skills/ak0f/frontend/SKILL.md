---
name: ak0f-frontend
description: "ak0f workflow skill. Use during Implementation once ARCHITECTURE.md is approved, for any UI/UX/component/frontend work on a client or internal project. Not for backend/API/data work (ak0f-backend) or for the initial design-system decision (that's part of ak0f-architecture + standards/design-standards.md)."
---

# Frontend

## Purpose

Implement the UI described by `docs/PRD.md` and `docs/ARCHITECTURE.md`, to the quality bar
in `standards/design-standards.md`, without duplicating existing components.

## When to use

- Implementation phase, any UI/component/page/responsive/accessibility/animation work.
- A Code Review or Security finding routes a frontend-owned issue back for a fix.

## Required inputs

- `docs/PRD.md`, `docs/ARCHITECTURE.md` (approved).
- `standards/anti-generic-design.md` — **read first, every time.** The hard gate on generic
  AI-template design.
- `standards/design-standards.md` and, for the actual tokens, `<DESIGN_SYSTEM_DOC>`.
- `standards/writing-guidelines.md` for any UI copy this agent writes.
- `standards/coding-standards.md`.
- The `impeccable` skill (installed globally, `~/.claude/skills/impeccable`) — **mandatory**
  for every frontend design task, not optional tooling.

## Procedure

0. **Read `standards/anti-generic-design.md` and hold it open for the whole task.** Before
   `impeccable shape`, answer its three questions for this project in the design notes: where
   the palette comes from (§1), why this typeface (§5), and what makes this design belong to
   this client and no one else (§8). A build that can't answer them will fail the critic's
   audit.
1. Check your own existing projects for an existing
   component that already solves this — reuse or parameterize it before building new.
2. **Never hand-build a component before checking shadcn/ui and Skiper UI.** Per
   `standards/infra-defaults.md`'s UI component sourcing policy, in order: existing
   your own existing components → `npx shadcn@latest add <component>` → Skiper UI
   (`npx shadcn add @skiper-ui/<component>`, e.g. `@skiper-ui/skiper40`, for animation-heavy
   "un-common" components) → only then a fully custom build. Run `npx shadcn@latest init`
   once at project Init if it hasn't been done yet. Both CLIs copy source into
   `components/ui/` — review it like any other code, don't treat it as exempt from
   `ak0f-code-review` just because a CLI generated it. A Skiper UI **Pro** component needs a
   paid license — that's a real spend decision, route it through `standards/approval-gates.md`
   rather than defaulting to it.
3. Build to the client's own brand where one exists; fall back to `DESIGN.md`'s principles
   only when the client has no brand of its own (`standards/design-standards.md`) — this
   applies to how you theme/adapt shadcn/Skiper components too, not just custom ones.
4. **Use the `impeccable` skill for the actual design/build work, every time**: `shape` to
   plan UX/UI before writing code on anything non-trivial, then build (reusing/adapting
   shadcn or Skiper UI components per step 2 wherever they fit), then run `polish` (final
   quality pass) and `audit` (a11y/perf/responsive) before calling it done. Use `critique` for
   a heuristic UX score when you want a second read before handing off. This is a standing
   A hard requirement — every frontend surface goes through `impeccable`, not just ones that
   feel visually important.
5. Cover, for every meaningful UI unit: default, loading, empty, and error states; hover/
   focus/active states; responsive behavior; keyboard navigation and screen-reader basics —
   `impeccable`'s `harden` and `audit` commands check exactly this, use them.
6. No unnecessary decoration, no visual noise, no arbitrary patterns not grounded in the
   design system in use for this project. Before handing off, walk
   `standards/anti-generic-design.md` section by section against what you built — background
   and color, hero, layout and structure, components and icons, typography and branding,
   motion, copy — and fix every hit. Cover the logo: if a different company in a different
   industry could use this page unchanged, go back to §8 and keep working.
7. **Every client project's footer gets the attribution badge** — mandatory, per
   `standards/attribution.md`, same tier as `impeccable`. Copy
   `<WORKFLOW_ROOT>/templates/attribution/BuilderBadge.tsx` and the two logo files into the
   project once, use `background="light"`/`"dark"` per the footer's actual background. Does
   not apply to your own existing projects themselves.
8. No unnecessary dependencies beyond shadcn/Skiper UI's vendored components — check what's
   already in the stack (Next.js, Tailwind, shadcn) before reaching for a new library.
9. Client-side state stays minimal and local unless the architecture calls for more.
10. Every new function/component gets tested per `ak0f-testing`/`standards/review-loop.md` —
    including a real, live pass in the browser (Playwright MCP or chrome-devtools MCP) before
    it's considered done, not just a unit test.

## Constraints

- Don't invent copy that ignores `standards/writing-guidelines.md` (no em dashes, no banned
  filler words, active voice, short sentences).
- Don't silently deviate from `ARCHITECTURE.md`'s frontend boundaries — if a deviation is
  genuinely needed, report it so `ak0f-architecture` can update the doc (prompt.md §6 Phase 5).
- Don't hardcode client-specific values into shared/global components.

## Validation

Walk `standards/anti-generic-design.md` end to end (all eight sections) and fix every
violation — this is a pass/fail gate, not a scored check. Then self-check against
`standards/design-standards.md`'s non-negotiables (hierarchy, spacing,
typography, responsiveness, accessibility, consistency, interaction states, loading/error/
empty states, no visual noise, component reuse) — via `impeccable`'s `audit`/`polish`
commands, not just a manual read-through — before handing off to Code Review. Expect
`ak0f-critic` to try to break this afterward; don't treat `impeccable`'s pass as the final
word.

## Expected outputs

Working UI code, plus a short note of any new reusable component worth promoting to
your own shared component set.

## Failure conditions

- Design requirements conflict with `ARCHITECTURE.md`'s data shape: stop and route to
  `ak0f-architecture` rather than hacking around it.
- A Security or Code Review finding lands here: fix the specific issue, don't rewrite
  unrelated code while you're in there.
