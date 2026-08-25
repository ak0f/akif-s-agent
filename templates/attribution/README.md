# Attribution Template (opt-in)

Only relevant if `standards/attribution.md` is enabled. If it isn't, delete this folder.

Vendored the same way as shadcn/Skiper UI components (`standards/infra-defaults.md`): copy
these files into a new client project once, at Init or first frontend pass, rather than
hand-building them per project. Full policy: `standards/attribution.md`.

## Files

- `logos/logo-black.png`, `logos/logo-white.png` — your studio logo on transparent
  background, one per footer background. **Not included here** — add your own two files once,
  then copy both into each project's `public/branding/` folder.
- `BuilderBadge.tsx` — the reusable "Made by `<STUDIO_NAME>`" footer component. Copy into the
  project's `components/` folder (or `components/branding/` if the project groups components
  that way) and import it into the site footer.
- `legal-credit-section.md` — the credit paragraph for the project's legal/imprint page. Copy
  verbatim — do not paraphrase, translate, or shorten it.

Fill in `<STUDIO_NAME>` and `<STUDIO_URL>` in `BuilderBadge.tsx` and
`legal-credit-section.md` once, before first use.

## Usage

```tsx
import { BuilderBadge } from "@/components/BuilderBadge";

// in the footer, light background:
<BuilderBadge background="light" />

// in the footer, dark background:
<BuilderBadge background="dark" />
```

Pick `background` based on the actual footer background color, not the overall site theme —
a light-themed site can still have a dark footer band, and vice versa.

## Non-Next.js / non-Tailwind projects

`standards/infra-defaults.md`'s default stack is Next.js + Tailwind, but per `prompt.md` §20
not every project uses it. If a project doesn't, recreate the same visual result (small
"Made by" text + correctly-chosen logo, linking to `<STUDIO_URL>`) in that project's own
stack — the requirement is the outcome (footer credit + correct logo variant), not this
specific file.
