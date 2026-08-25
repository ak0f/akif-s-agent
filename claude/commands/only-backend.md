---
description: ak0f — build/change API, data, or auth only. No discovery, no PRD, no research.
---

Invoke the `ak0f-orchestrator` skill in **`only-backend`** mode and follow its
`only-backend` playbook.

Work requested: $ARGUMENTS

Reminders for this mode:
- Skip Discovery, PRD, and Legal. Read `docs/ARCHITECTURE.md` if it exists and stay inside
  its boundaries; if it doesn't fit reality, report it rather than working around it.
- `ak0f-backend` → `ak0f-qa` → `ak0f-code-review` → `ak0f-security`.
- **Security is not skippable here.** Backend work touches data by definition.
- Add `ak0f-critic` only if something user-facing changed.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
