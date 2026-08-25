---
description: ak0f — read a project's state.json and pick up exactly where it left off.
---

Invoke the `ak0f-orchestrator` skill in **`resume`** mode and follow its `resume` playbook.

Project: $ARGUMENTS

Read the project's `state.json` (`<CLIENTS_DIR>/<client>/state.json` for a client, the repo root otherwise), report the current phase, completed phases, open blockers,
and pending approvals in a couple of sentences, then continue from the recorded phase.

Never ask the user to re-explain a project that already has state.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
