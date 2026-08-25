# Anti-Generic Design Rules

The single failure mode of AI-built frontends: they all look like the same "modern SaaS
template." A site that could be handed to a different company by swapping the logo is a
failed deliverable, no matter how clean the code is.

This document is a **hard gate**, not a style suggestion. `ak0f-frontend` reads it before
building, `ak0f-critic` audits against it before anything ships, and an open violation
blocks a phase transition the same way a failing build does
(`standards/review-loop.md`).

The test every screen has to pass:

> Cover the logo. Could this page belong to a completely different company in a completely
> different industry? If yes, it is not finished.

---

## 1. Background and color

**Banned**

- Purple, blue, or pink gradients with no connection to the brand.
- Large blurred gradient blobs behind content.
- Glassmorphism and `backdrop-filter: blur()` used as a general surface treatment.
- Palettes chosen because they read as "modern" rather than because they belong to this
  company.

**Instead**

- Derive the palette from the client's actual brand, industry, and material world — the
  paint colors of an Autowerkstatt, the paper and ink of a law office, the produce of a
  restaurant. If there is no brand, propose one grounded in the business, not in current
  design-tool defaults.
- Use flat, deliberate surfaces. A gradient needs a reason (a photograph, a real material,
  an intentional brand mark), not a mood.
- `backdrop-filter` is allowed where a surface genuinely overlays moving content (a sticky
  header over a scrolling image). It is not a texture to sprinkle on cards.

## 2. Hero

**Banned**

- A small badge/pill above the headline.
- "✨ Introducing…", "● Now available", "Trusted by…".
- A centered hero with a giant headline and nothing else.
- Generic headlines: "The future of…", "Build better", or anything interchangeable.
- Two default buttons: "Get Started" + "Learn More".
- Rows of little pills reading "Fast", "Secure", "Powerful".

**Instead**

- Lead with the specific thing this business does for a specific person, in its own words:
  what it is, for whom, where. A concrete sentence beats an aspirational one.
- Vary the structure. Asymmetric split, full-bleed image with overlaid type, type-only
  editorial opener, a hero that starts mid-content — pick what suits the business.
- One primary action, phrased as the thing the visitor actually wants to do ("Termin
  buchen", "Karte ansehen", "Offerte anfragen"), not "Get Started."

## 3. Layout and structure

**Banned**

- The default SaaS section order: Hero → Trusted By → 3 Features → How It Works →
  Testimonials → Pricing → FAQ → CTA → Footer.
- Exactly three equal feature cards.
- Every section built from the same card shape.
- One border-radius value everywhere; everything rounded.
- Identical spacing and padding at every scale.
- Perfect symmetry with no visual tension.
- A middle pricing tier flagged "Most Popular".

**Instead**

- Derive the section order from what this business needs to communicate, in the order a real
  customer needs it. A restaurant leads with the menu and the room; a Treuhänder leads with
  credentials and process; a shop leads with product.
- Break the card habit: use lists, tables, full-bleed images, editorial two-column text,
  timelines, an actual map, a real photo gallery. Not everything is a card.
- Build a deliberate radius system (e.g. sharp for structural blocks, rounded only for
  interactive controls) and a spacing scale with real contrast between levels — a section
  break should not have the same rhythm as a paragraph gap.
- Asymmetry, uneven column widths, and intentional negative space are how a page gets
  visual tension. Use them.

## 4. Components and iconography

**Banned**

- Zap, Shield, Sparkles, Rocket, Globe.
- Lucide icons sitting inside small colored circles.
- Many repeating blocks of icon + title + two lines of text.

**Instead**

- Ask whether the icon carries information. If it does not, delete it — a heading and a
  sentence are usually stronger.
- Where iconography is genuinely useful (navigation, status, a service list), pick or
  commission a set that reflects the business, and use it consistently at a consistent
  weight. Real photography, product shots, or diagrams beat decorative icons almost always.
- Vary block structure across a page. If two sections would be the same shape, merge them or
  change one.

## 5. Typography and branding

**Banned**

- Inter, Geist, Space Grotesk, Manrope as the obvious default choice.
- The company name set in a plain text font as a stand-in for a wordmark.

**Instead**

- Choose type that carries the brand's character and set it with real hierarchy — scale
  contrast, weight contrast, measure, and leading doing the work that color usually gets
  asked to do. A pairing should be defensible in one sentence tied to the business.
- The above fonts are not forbidden by name if there is a genuine reason for one; they are
  forbidden as the unexamined default. Write the reason into the project's design notes.
- Every project gets a real wordmark treatment: considered letterspacing, weight, casing,
  and lockup, at minimum. Note this is separate from the optional studio badge in the footer
  (`standards/attribution.md`).

## 6. Motion

**Banned**

- Standard fade-up-on-scroll on every section.
- Hover = slight scale.
- Every card lifting identically on hover.

**Instead**

- Motion needs a job: revealing structure, showing state change, guiding attention through a
  sequence, or expressing brand character. Decoration is not a job.
- Differentiate. If the whole page animates the same way, it reads as a template. Consider
  motion on one or two deliberate moments instead of everywhere.
- Respect `prefers-reduced-motion` and keep interactive feedback fast (state change, not
  choreography).

## 7. Copy and content

**Banned**

- Fake or vacuous numbers: "10x faster", "99.9% uptime".
- Generic testimonials with no personality or attribution.
- Buzzwords: "Revolutionary", "Next Generation", "Powerful", "Seamless".
- Any claim that would be equally true for any other company.

**Instead**

- Use only real, client-supplied facts: actual years in business, actual number of
  locations, actual named clients with permission, actual review quotes with real names.
- If a number or testimonial is not available yet, leave the slot out and tell the user what
  is needed. Never fill it with a placeholder that reads as real.
- Follow `standards/writing-guidelines.md`. Specific and plain beats impressive.

## 8. The brand-fit test (applies to the whole page)

Every design decision has to answer **"what fits this company?"** — never "what looks modern
right now?" A build fails this section if:

- There is no legible relationship between the design and the industry.
- The colors read as "modern" but not as this brand's.
- Swapping the logo would let a different company use the site unchanged.
- The visual concept is just a combination of known UI trends with nothing of its own.
- It reads as a modern SaaS template rather than a brand.

---

## How this is enforced

- **`ak0f-frontend`** reads this file at the start of every frontend task, before running
  `impeccable shape`, and records the project's own answers to §1 (palette source), §5 (type
  rationale), and §8 (what makes this specific to the client) in the project's design notes.
- **`ak0f-critic`** audits the live product against every section here and logs each
  violation in `docs/CRITIC-LOG.md` as a normal review-loop finding, routed to
  `ak0f-frontend` per `standards/self-healing.md`.
- **A violation blocks the phase transition** until fixed or explicitly waived by the user
  with a recorded reason in `state.json.approvals`.
- Client-approved decisions win. If the client explicitly asked for something on the banned
  list, record that approval and build it — this document governs the studio's defaults, not
  the client's own choices.
