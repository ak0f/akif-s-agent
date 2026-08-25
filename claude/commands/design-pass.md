---
description: ak0f — de-genericize existing UI against the anti-generic design rules. No new features.
---

Invoke the `ak0f-orchestrator` skill in **`design-pass`** mode and follow its `design-pass`
playbook.

Scope: $ARGUMENTS

This mode adds no features. It audits and fixes:
1. `ak0f-frontend` reads
   `<WORKFLOW_ROOT>/standards/anti-generic-design.md` and walks every section against
   the current UI — background/color, hero, layout, components/icons, typography/branding,
   motion, copy, and the brand-fit test.
2. It fixes each violation and reports what changed and why, per section.
3. `ak0f-critic` re-audits the live product against the same list and logs anything left in
   `docs/CRITIC-LOG.md`.

The test that decides whether this passed: cover the logo — could this page belong to a
different company in a different industry? If yes, it is not done.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
