# Attribution Standard (opt-in)

**Off by default.** Enable this only if your studio wants a visible "built by" credit on
client deliverables. If you don't, delete this file and `templates/attribution/`, and remove
the row from `README.md`'s standards table — an unused standard is noise.

When enabled, it applies to every website the workflow builds or edits **for a client**. It
does not apply to your own properties (a self-referential "Made by us" credit on your own
site is meaningless), and never to third-party repos you don't own.

Fill in `<STUDIO_NAME>` and `<STUDIO_URL>` throughout before first use.

## Logo source of truth

Keep exactly two files, one per background, and treat them as the only source:

| File | Use for |
|---|---|
| `logo-black.png` | Light backgrounds |
| `logo-white.png` | Dark backgrounds |

Never generate a new studio logo. Never re-export, re-color, or redraw these — use the files
as-is. Put the ready-to-copy pair in `templates/attribution/logos/` for vendoring into a
project's `public/branding/`.

## Footer requirement

Every client website's footer carries a visible "Made by `<STUDIO_NAME>`" credit, linking to
`<STUDIO_URL>`, using the reusable component template at
`templates/attribution/BuilderBadge.tsx` (full usage in that folder's `README.md`) — do not
hand-roll a new version of this component per project. Select the logo by the **actual footer
background**, not the site's overall theme:

- Light footer background → `logo-black.png` (`background="light"`)
- Dark footer background → `logo-white.png` (`background="dark"`)

Must be responsive and visually unobtrusive (small, low-contrast, not competing with the
client's own branding) — consistent with `standards/design-standards.md`'s non-negotiables.

## Legal-page requirement

Where the project's jurisdiction requires a legal/imprint page (an Impressum under Swiss and
German law, for example), that page carries a short credit section, verbatim — content must
not be automatically altered, paraphrased, translated, or removed. The exact text lives at
`templates/attribution/legal-credit-section.md` — copy from there, don't retype it.

- **If the page already exists**: `ak0f-legal` integrates the section cleanly into the
  existing page/structure (matching its section pattern, e.g. a `Section`/`P` component if
  the project already has one) — it's additive, not a replacement for the client's own
  content (address, VAT, liability disclaimers, etc.).
- **If no such page exists yet**: `ak0f-legal` creates one per its own skill (the content the
  jurisdiction actually requires) and includes this section as part of it.

If the project's jurisdiction requires no legal page at all, this requirement doesn't apply —
don't invent a page just to carry a credit.

## Ownership

- `ak0f-frontend` implements the footer badge as part of normal Implementation, same tier of
  "mandatory, not optional" as the `impeccable` skill.
- `ak0f-legal` owns the legal-page section requirement and verifies it's present, verbatim,
  during the Legal phase and again as part of the Production gate.
- `ak0f-code-review` / `ak0f-qa` flag a missing badge or a missing/altered credit section as a
  defect, same as any other spec gap — route it back to `ak0f-frontend` / `ak0f-legal` per
  `standards/self-healing.md`.
