# Approval Gates

## Standing rule

**The PRD (and, once it exists, the ROADMAP) must be explicitly approved by the user before
implementation starts — on every project, not just paid client work.** This is the primary
gate of the whole lifecycle. The orchestrator checks `state.json.approvals` for a recorded
PRD approval before allowing the phase to advance past Planning.

Record an approval as:
```json
{ "type": "prd", "approvedAt": "<ISO date>", "note": "<optional>" }
```

## Hard gates (prompt.md §7 — apply regardless of phase or project)

Always stop and ask, stating **WHAT / WHY / RISK / COST / WHAT WILL CHANGE**, before:

- Spending money or creating paid infrastructure
- Deploying to **production** — i.e. pointing a real custom domain at the project, or any
  release the client's actual users will see. This does **not** cover creating a private
  GitHub repo or the host's automatic preview-URL deploys on every push — those are routine,
  reversible, internal-only, and happen by default per `standards/infra-defaults.md`.
- Any destructive database operation
- DNS changes
- Deleting production resources
- Handling production secrets
- A major architecture change (post-approval)
- Sending real customer communications
- An irreversible migration
- A legally-sensitive decision where meaningful uncertainty remains

## What does NOT require a stop

Once the PRD/roadmap is approved, routine work within the approved scope — writing code,
running tests, updating docs, creating dev-environment resources, iterating on the review
loop, **creating the project's private GitHub repo, pushing commits after each phase step,
and Netlify's automatic preview-URL deploys** — proceeds without re-asking, per the auto-mode
principle: make the reasonable call and keep going, stop only when genuinely blocked or about
to cross a hard gate above.

## Escalation

If an agent can't resolve something autonomously after a reasonable retry, it stops and
reports to the orchestrator: exact failure, responsible component, likely cause, what it
tried. The orchestrator decides whether to retry differently or bring it to the user — it
does not loop indefinitely (prompt.md §23).
