---
description: ak0f — build it directly. No discovery, no PRD, no architecture doc, no design phase, no legal.
---

Invoke the `ak0f-orchestrator` skill in **`just-build`** mode and follow its `just-build`
playbook.

Build: $ARGUMENTS

**Skipped in this mode:** Discovery, the PRD and its approval gate, Planning, the
`ARCHITECTURE.md` write-up, the Design phase, Legal, and documentation regeneration.

How to run it:
- Treat what's above as the spec. No interview. Ask at most **one** question, and only if
  getting it wrong makes the work useless. Otherwise state your assumptions in one line and
  build.
- Infer the architecture from the existing stack, folder structure, and patterns in the repo.
  If the project is new, take `<WORKFLOW_ROOT>/standards/infra-defaults.md` and say in one line what you
  picked.
- Delegate to `ak0f-frontend` and/or `ak0f-backend` by what the task actually touches.
- Lean review, only what applies: `ak0f-qa` always; `ak0f-security` whenever data, auth,
  user input, or a new dependency is involved; `ak0f-critic` whenever something user-facing
  changed; `ak0f-code-review` only for a substantial change.
- Record what was bypassed in `state.json.approvals` as a `skipped-gates` entry, with the
  assumptions you built on, so a later `/resume` doesn't read this as an approved PRD.

**Still enforced, no exceptions:** approval gates (money, paid infra, production deploy, DNS,
destructive DB operations, production secrets), never commit secrets,
`<WORKFLOW_ROOT>/standards/anti-generic-design.md` on any user-facing surface, the attribution footer badge, and
critical/high security findings blocking release.

Legal is deferred, not cancelled. Mention once at the end that `/ship` is still required
before production.

Workflow root: `<WORKFLOW_ROOT>`. Resolve every standards path against it, not against the working directory, so
this works in any repo.
