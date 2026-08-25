---
description: ak0f — run the complete workflow lifecycle from idea to production-ready.
---

Invoke the `ak0f-orchestrator` skill in **`full-build`** mode and follow its `full-build`
playbook.

Project / idea: $ARGUMENTS

The lifecycle, in order, stopping at every gate:

```
Discovery → Specification (PRD)  ►► PRD approval gate
  → Planning (ROADMAP + ARCHITECTURE)  ►► roadmap approval gate
  → Init (repo + Netlify preview)
  → Design (anti-generic-design.md drives the design system)
  → Implementation → Review Loop → Legal
  → Production  ►► production deploy approval gate
```

There is no research phase. Ask the user what you don't know; don't go looking it up.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
