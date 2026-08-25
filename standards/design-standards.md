# Design Standards

## Canonical reference

`<DESIGN_SYSTEM_DOC>` is the studio's own design-language source — a full teardown of the
system chosen as the house visual direction and, by default, for client work that doesn't
have a more specific brand of its own. It holds the actual tokens: colors, type scale,
spacing, button variants, animation easing.

Read that file before designing anything. This document only says *when* to apply it.

If you don't have a house design language yet, delete the `<DESIGN_SYSTEM_DOC>` reference and
treat the non-negotiables below plus `standards/anti-generic-design.md` as the whole standard.
That is a workable position — a house style you haven't actually defined is worse than none.

## When it applies

- The studio's own properties (site, dashboard, marketing materials): apply
  `<DESIGN_SYSTEM_DOC>` directly.
- New client projects: its *principles* (typographic contrast over color, generous spacing,
  restrained palette, purposeful motion, no unnecessary decoration — see `prompt.md` §11) are
  the starting quality bar, but the actual palette/type/tone must come from that client's own
  brand where one exists. Per `prompt.md` §11 and §20, the project-specific design system
  always takes priority over the generic studio default — never force a client onto the house
  look if their brand says otherwise (a friendly local garage or doctor's practice should not
  look like a Milanese design studio).
- If a client has no existing brand, propose a system consistent with the house principles,
  adapted to their industry and audience, not a literal reskin.

## Non-negotiables regardless of brand (`prompt.md` §11)

Every frontend gets evaluated on: hierarchy, spacing, typography, responsiveness,
accessibility, consistency, interaction states (hover/focus/active), loading states, error
states, empty states, absence of visual noise/unnecessary decoration, and component reuse (no
duplicate components solving the same problem).

## Anti-generic rules (hard gate)

`standards/anti-generic-design.md` lists the specific patterns that make an AI-built frontend
look like a generic SaaS template — gradient blobs, badge-above-hero, three equal feature
cards, Zap/Shield/Sparkles icons, default fade-up animation, "Get Started" + "Learn More",
fabricated stats, and the rest. **Read it before designing anything.** It is enforced like a
failing build: `ak0f-frontend` builds against it, `ak0f-critic` audits against it, and an open
violation blocks the phase transition.

## Component reuse

Before building a new component, check whether an existing project already has one that fits.
Don't fork a component into a client project if the shared version can be parameterized
instead — but don't force-share something that's genuinely one-off either.

## Component sourcing (implementation layer)

`<DESIGN_SYSTEM_DOC>` or a client's brand defines *what it should look like*; `shadcn/ui` and
the **Skiper UI** registry are the default *implementation* layer for getting there —
`standards/infra-defaults.md` has the full policy. Never hand-generate a component from
scratch before checking those. Skiper UI in particular is worth checking first for anything
animation-heavy or "uncommon" (the kind of component that's easy to get visually cheap-looking
if hand-rolled) — it's built for exactly the craft bar `impeccable` enforces.
