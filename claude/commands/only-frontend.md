---
description: ak0f — build/change UI only. No discovery, no PRD, no architecture, no research.
---

Invoke the `ak0f-orchestrator` skill in **`only-frontend`** mode and follow its
`only-frontend` playbook.

Work requested: $ARGUMENTS

Reminders for this mode:
- Skip Discovery, PRD, Architecture, and Legal. The project already exists.
- `ak0f-frontend` reads `<WORKFLOW_ROOT>/standards/anti-generic-design.md` before
  building anything, and uses the `impeccable` skill (`shape` → build → `polish` → `audit`).
- Then `ak0f-qa` and `ak0f-critic`. Add Code Review and Security only if the change touched
  data handling, auth, or user input.
- The always-on gates in the skill still apply — approval gates, no secrets, the anti-generic
  design gate, the attribution footer badge.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
