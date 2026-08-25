---
name: ak0f-copywriting
description: "ak0f workflow skill. Use whenever generating client-facing or marketing text for a project — website copy, headlines, CTAs, social posts, emails, generated legal-document plain-language sections. Not for internal documentation (PRD/ARCHITECTURE/CHANGELOG can stay in normal technical-doc style)."
---

# Copywriting

## Purpose

Make generated copy read like it was written by a person who respects the reader's time, not
like generic AI marketing filler.

## When to use

Any time an agent (mainly `ak0f-frontend`, `ak0f-product-manager`, `ak0f-legal`) writes
text a client's end user will actually read: hero copy, CTAs, feature descriptions, social
posts, email templates, onboarding copy.

## Required inputs

- `standards/writing-guidelines.md` (the full rule set).
- `standards/anti-generic-design.md` §7 — the banned marketing patterns (invented stats,
  faceless testimonials, "Revolutionary"/"Seamless", claims that would fit any company).
- The client's own brand voice, if one already exists (`standards/design-standards.md`'s
  rule applies here too — a documented client voice beats the generic studio default).

## Procedure

1. Write short, active-voice, concrete sentences. Say the thing directly.
2. Address the reader as "you" where natural.
3. Back claims with a specific detail or number instead of a vague superlative.
4. Before finalizing, scan specifically for: em dashes, semicolons, markdown/asterisks in
   delivered copy, and every word on the banned list in `writing-guidelines.md`. Remove or
   replace each one.
5. Cut adjectives/adverbs that aren't doing real work. Cut clichés and metaphors.
6. Apply `standards/anti-generic-design.md` §7: no invented numbers ("10x faster",
   "99.9% uptime"), no personality-free testimonials, no "Revolutionary"/"Next
   Generation"/"Powerful"/"Seamless". Use only real client-supplied facts. If a number or a
   quote isn't available, leave the slot out and tell the user what's needed — never fill it
   with a placeholder that reads as real. Then test every line: would this sentence be
   equally true for a different company? If yes, rewrite it with something only this
   business could say.
7. If the client has an established brand voice, adapt tone/vocabulary to it while keeping
   the structural rules (short sentences, active voice, no em dashes/banned words) — those
   are about clarity, not brand style, and apply regardless.

## Constraints

- Don't apply this to internal technical docs (PRD/ARCHITECTURE/SECURITY/CHANGELOG) written
  for the studio's own or a developer's consumption — those can use normal technical writing
  conventions, including markdown structure.
- Don't override a client's own documented copy guidelines without asking first.

## Validation

Re-read the final copy once specifically hunting for em dashes and banned words — this is
the single most common miss.

## Expected outputs

Client-facing copy that passes the em-dash/banned-word check and reads as direct and
concrete rather than generic.

## Failure conditions

- None of the above rules produce natural-sounding copy for this specific brand voice: flag
  the tension to the user rather than forcing an awkward result.
