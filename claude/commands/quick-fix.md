---
description: ak0f — fix one specific known issue. No review loop, no docs, no phase change.
---

Invoke the `ak0f-orchestrator` skill in **`quick-fix`** mode and follow its `quick-fix`
playbook.

Issue: $ARGUMENTS

Reminders for this mode:
- Identify the exact cause first — not "tests fail," but which test and which assertion.
- Route to the single owning agent per `<WORKFLOW_ROOT>/standards/self-healing.md`, fix, then re-run only the
  check that caught it.
- No full review loop, no documentation regeneration, no phase transition.
- If the fix turns out to require an architecture change or a new dependency, stop and say so
  before doing it.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
