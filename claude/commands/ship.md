---
description: ak0f — legal check, pre-production checklist, then request the deploy approval.
---

Invoke the `ak0f-orchestrator` skill in **`ship`** mode and follow its `ship` playbook.

Project: $ARGUMENTS

1. `ak0f-legal` — only the documents this project actually needs, based on its real
   jurisdiction and data processing. Not the full boilerplate set by default.
2. Pre-production checklist: build, tests, typecheck, lint, security audit, dependency audit,
   docs current, environment configured, smoke tests.
3. Present the production deploy as an explicit approval request — WHAT, WHY, RISK, COST,
   WHAT WILL CHANGE — then wait.

Never deploy to production, change DNS, or touch production secrets without that approval.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
