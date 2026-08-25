---
description: ak0f — run the review loop on existing code. Report findings, change nothing yet.
---

Invoke the `ak0f-orchestrator` skill in **`review-only`** mode and follow its `review-only`
playbook.

Scope: $ARGUMENTS

Run in order: `ak0f-qa` → `ak0f-code-review` → `ak0f-security` → `ak0f-critic` (which
includes the `<WORKFLOW_ROOT>/standards/anti-generic-design.md` audit).

Report findings grouped by owning agent, with severity, and ask what to fix before fixing
anything. This mode reviews; it does not implement.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
