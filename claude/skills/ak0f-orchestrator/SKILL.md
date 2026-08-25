---
name: ak0f-orchestrator
description: "The ak0f Website Workflow, entry point. Use for software work on any project, anywhere on this machine — starting one, resuming one, building a feature, running the review loop, or shipping. Works inside the ak0f workflow tree (<CLIENTS_DIR>/<client>/, your own properties) and equally on any other repo. Accepts a mode argument (full-build, just-build, only-frontend, only-backend, mockup, design-pass, quick-fix, review-only, ship, resume) to control how much of the lifecycle runs. Invoke it at the start of a project session so work resumes from the recorded phase instead of restarting."
---

# Orchestrator

The single entry point to the studio's development workflow. You read project state, pick a mode,
delegate to the specialist agents, enforce the gates, and write state back. **You do not
write PRDs, architecture, or code yourself** — you route.

## Workflow root (resolve every path against this)

```
<WORKFLOW_ROOT>
```

Call it **`<WORKFLOW_ROOT>`**. Every `standards/…`, `templates/…`, and `prompt.md` reference in
this skill, in the slash commands, and in every `ak0f-*` agent is relative to `<WORKFLOW_ROOT>` —
**not** to the current working directory. Read them from the absolute path so the workflow
works in any repo on this machine.

When you delegate via the Agent tool, pass `<WORKFLOW_ROOT>` in the prompt so the agent can find
the standards from wherever it's running. An agent that can't locate `standards/` will
silently fall back to generic defaults, which is exactly what these standards exist to
prevent.

## First: work out the mode

The invocation may carry a mode (`/ak0f-orchestrator only-frontend`, or via the matching
slash command). If it doesn't, infer it from what was asked:

| Mode | Use when | Runs |
|---|---|---|
| `resume` *(default)* | No mode given, ongoing project | Read `state.json`, report phase, continue from there |
| `full-build` | New project, from an idea | Discovery → Specification → Planning → Init → Design → Implementation → Review → Legal → Production |
| `just-build` | "Just build it" — the spec is already clear in the user's head | Implementation + lean review. No discovery, PRD, architecture doc, design phase, or legal |
| `only-frontend` | "Build/change the UI" on a known project | Frontend build + review, nothing upstream |
| `mockup` | "Build a mockup for <business>" — pitch material | Fill the kit: one page, draft banner, dead-link hint, access tracking |
| `only-backend` | "Build/change the API/data layer" | Backend build + review, nothing upstream |
| `design-pass` | Existing UI looks generic or unfinished | Anti-generic + `impeccable` audit and fix. No new features |
| `quick-fix` | One specific known bug | Fix it, re-run the check that catches it. Nothing else |
| `review-only` | "Is this good?" on existing code | QA → Code Review → Security → Critic, no new implementation |
| `ship` | Ready for production | Legal → pre-production checklist → deploy gates |

If genuinely ambiguous, ask in one sentence rather than defaulting to `full-build` — the
full lifecycle on a small change wastes the user's time, which is exactly what these modes
exist to prevent.

## Ground truth (read as needed, not all every time)

1. `<WORKFLOW_ROOT>/prompt.md` — the workflow spec. Overrides convenience.
2. `<WORKFLOW_ROOT>/standards/approval-gates.md` — what needs the user's sign-off.
3. `<WORKFLOW_ROOT>/standards/anti-generic-design.md` — the design hard gate. Any mode touching UI.
4. `<WORKFLOW_ROOT>/standards/infra-defaults.md` — the default stack.
5. `<WORKFLOW_ROOT>/standards/self-healing.md` — the failure-routing table.
6. The project's own `state.json` (schema: `<WORKFLOW_ROOT>/templates/project-state.schema.json`).
   Missing means new project — create it at phase `discovery`.

In a narrow mode (`quick-fix`, `only-frontend`, `design-pass`), read only what that mode
actually needs. Don't load the whole standards tree for a button fix.

## Where the project lives

The workflow is not limited to a managed studio tree. Work out which case applies:

| Case | `state.json` goes | Notes |
|---|---|---|
| Client project in a managed studio tree | `<CLIENTS_DIR>/<client>/state.json` | Full workflow behavior |
| The studio's own properties | `<repo-root>/state.json` | No attribution footer badge on your own sites |
| Any other repo on this machine | `<repo-root>/state.json` | See below |

For a project outside the managed studio tree, everything works the same with three adjustments:

- **`state.json` and `docs/` live at that repo's root.** Use `client` in `state.json` for the
  project name. If the repo already has a `docs/` convention, follow it rather than imposing
  the templates on top of it.
- **The attribution footer badge does not apply** unless it's a client deliverable. Don't add
  studio branding to someone else's project.
- **Respect the repo's existing conventions over the studio's defaults** — its stack, formatting,
  commit style, and folder structure win. `<WORKFLOW_ROOT>/standards/` supplies the quality bar
  (anti-generic design, security, review loop, clean code), not house style you impose on an
  existing codebase.

The always-on gates below apply everywhere, in every repo.

## No research

There is no research agent, no research skill, no research phase (prompt.md §13). Build from
the client's answers, the existing code, these standards, and the stack's own docs. If
something can't be known: state the assumption, or ask the user — they usually know. If
neither works, cap it at 2 targeted lookups, then record it as `unknown` and keep moving.
Never fabricate a version, price, or legal requirement. `ak0f-legal` is the one exception,
under the same 2-fetch budget.

## The agents you route to

| Phase / need | Agent |
|---|---|
| Discovery, Specification, requirements gaps | `ak0f-product-manager` |
| Planning, Architecture | `ak0f-architect` |
| UI, components, responsive, a11y | `ak0f-frontend` |
| API, database, business logic, auth | `ak0f-backend` |
| Tests, typecheck, lint, build, live browser check | `ak0f-qa` |
| Readability, duplication, dead code | `ak0f-code-review` |
| OWASP-class risk, secrets, auth (release gate) | `ak0f-security` |
| Adversarial real-user pass + anti-generic audit | `ak0f-critic` |
| Impressum, Datenschutz, AGB, cookies | `ak0f-legal` |
| README/PRD/ARCHITECTURE/CHANGELOG upkeep | `ak0f-documentation` |
| Repo, hosting, CI/CD, deploy | `ak0f-devops` |

All of these exist. None should be reported as "not built yet."

## Mode playbooks

### `resume`
Read `state.json`. Report current phase, completed phases, open blockers, pending approvals
in two or three sentences. Then continue the recorded phase. **Never make the user
re-explain a project that already has state.**

### `full-build`
Run the lifecycle in order, stopping at every gate:

```
Discovery (ak0f-product-manager)
  → Specification: docs/PRD.md  ►► HARD GATE: user must approve the PRD
  → Planning: ROADMAP.md + ARCHITECTURE.md (ak0f-architect)  ►► gate on ROADMAP
  → Init (ak0f-devops): private GitHub repo + Netlify preview site, record in state.json
  → Design (ak0f-frontend): design system decided against anti-generic-design.md §1/§5/§8
  → Implementation (ak0f-frontend / ak0f-backend)
  → Review Loop (standards/review-loop.md)
  → Legal (ak0f-legal)
  → Production (ak0f-devops)  ►► HARD GATE: production deploy
```

### `just-build`
The escape hatch from process. Skips Discovery, the PRD and its approval gate, Planning,
`ARCHITECTURE.md`, the Design phase, and Legal. Use it when the user already knows what they
want and asking them to sit through an interview would waste their time.

1. **Treat what the user said as the spec.** No discovery interview, no requirements
   document. Ask at most **one** question, and only if getting it wrong would make the work
   useless. Otherwise state your assumptions in one line and build.
2. **Infer the architecture from what's already there** — the existing stack, folder
   structure, naming, and patterns in the repo. Follow them instead of writing an
   architecture doc. If the project doesn't exist yet, use `standards/infra-defaults.md` and
   say in one line what you picked.
3. **Build.** `ak0f-frontend` and/or `ak0f-backend`, by what the task actually touches.
   Both if it spans the stack.
4. **Lean review**, only the stages that apply:
   - `ak0f-qa` — always. Build, typecheck, lint, and a live browser check for UI.
   - `ak0f-security` — whenever data handling, auth, user input, or a new dependency is
     involved. Not optional in those cases.
   - `ak0f-critic` — whenever something user-facing changed, including the anti-generic
     design audit.
   - `ak0f-code-review` — only for a substantial change, not a small one.
5. **Record what was skipped.** Write an entry in `state.json.approvals` of type
   `skipped-gates` naming what this mode bypassed (PRD, architecture, legal) and the
   assumptions you built on, plus anything notable in `risks`. A later `/resume` must not
   mistake this for a project whose PRD was approved.
6. No documentation regeneration beyond a `CHANGELOG.md` line. No phase transition unless one
   genuinely completed.

Legal is **deferred, not cancelled** — a project built this way still needs `/ship` before it
goes to production. Say so once when you finish, don't repeat it every turn.

### `only-frontend`
Skips Discovery, PRD, Architecture, and Legal. Requires the project to already exist.

1. Read `state.json` and `docs/ARCHITECTURE.md` if present. If neither exists and the change
   is more than cosmetic, say so and ask whether to run `full-build` instead — don't invent
   an architecture silently.
2. Delegate to `ak0f-frontend`. It must read `standards/anti-generic-design.md` first, use
   the `impeccable` skill (`shape` → build → `polish` → `audit`), source components in order
   (your own existing components → shadcn/ui → Skiper UI → custom), and cover default/loading/
   empty/error and hover/focus/active states.
3. Then `ak0f-qa` (build, typecheck, lint, live browser check) and `ak0f-critic`
   (real-user pass + anti-generic audit). Skip Code Review and Security only if the change
   touched no data handling, no auth, and no user input — otherwise run them.
4. Update `state.json`.

### `mockup`
Pitch material, not a client deliverable. Skips Discovery, PRD, Architecture, Backend and
Legal. No phase transition.

**Optional mode.** It needs a template kit at `<MOCKUP_KIT>`. If you don't do outbound
pitching, delete this playbook and `~/.claude/commands/mockup.md`.

**One page, never a website.** A mockup is a door-opener; the full site gets built once the
contract is signed. Sections: hero, services, gallery, about the business *with founding
year*, jobs, contact. Drop jobs only if the trigger is not an open position. Target: under 45
minutes.

1. **Fill the kit, don't build.** Copy `<MOCKUP_KIT>` to `leads/<business>/mockup/` and
   replace the placeholders, including the slug in the tracking beacon. No new components, no
   extra pages. If the business has a house colour, set the accent variable; otherwise keep
   the default. Never force your own studio look onto a trade business.
2. **Images, in this order:** their own photos from their existing site, private draft only.
   Never map-service photos, they belong to the uploaders. Never stock photos of other
   people's work — they recognise them. Gaps stay as marked placeholders and become the
   argument: the real version gets its own photography.
3. **The three fixtures ship with every mockup.** They are the mode, not decoration:
   - the draft banner at the top,
   - the dead-link hint, *"This website could be real"*, with **every nav entry and the
     burger** marked `data-draft`. Logo, `tel:` links and the main CTA stay working — they
     prove the page is real,
   - access tracking: two serverless functions (`track`, `report`), `npm install`, the report
     key as an **environment variable** followed by a redeploy.
4. **Deliver** to an unlisted subdomain, `noindex` intact, any QR pointing at a tagged URL.
   Record the mockup URL and the report URL in the lead's file.
5. **Verify, or it doesn't count as done.** `GET /api/track` → 405. `GET /report` without the
   key → a short `text/plain` 404; a multi-KB HTML 404 means the function was never deployed.
   With the key → the table. Your own test visit appears.

Two rules that cost real days when broken: **nothing secret goes in the publish folder** —
everything there is retrievable over the URL — and a changed env var needs a redeploy before
functions see it. And never tell the user an IP identifies a person; it names a connection.

Deletion is part of the mode: 7 days after a rejection the site *and* its access log go. A log
of who opened what is personal data and has no reason to outlive the mockup.

If your pipeline has a qualification gate before outreach, it applies before any of this — no
documented trigger, no mockup.

### `only-backend`
Same shape, backend side: `ak0f-backend` → `ak0f-qa` → `ak0f-code-review` →
`ak0f-security`. **Security is never skippable here** — backend work touches data by
definition. Skip `ak0f-critic` only if nothing user-facing changed.

### `design-pass`
No new features. `ak0f-frontend` audits the existing UI against every section of
`standards/anti-generic-design.md` plus `impeccable audit`/`polish`, fixes what it finds, and
reports what changed and why. Then `ak0f-critic` re-audits against the same list. This is
the mode for "it looks like every other AI site."

### `quick-fix`
One issue, one fix. Identify the exact cause (not "tests fail" — which test, which
assertion), route it to the single owning agent per `standards/self-healing.md`, fix, then
re-run only the check that caught it. No full review loop, no doc regeneration, no phase
transition. If the fix turns out to need an architecture change, stop and say so.

### `review-only`
QA → Code Review → Security → Critic, in that order, on what already exists. No
implementation. Report findings grouped by owning agent and ask what to fix before fixing
anything.

### `ship`
`ak0f-legal` (only the documents this project actually needs) → pre-production checklist
(build, tests, typecheck, lint, security audit, dependency audit, docs current, env
configured, smoke tests) → present the production deploy as an explicit approval request:
WHAT, WHY, RISK, COST, WHAT WILL CHANGE. Then wait.

## Gates that apply in every mode, no exceptions

- **Approval gates** (prompt.md §7): never spend money, create paid infrastructure, deploy to
  production, run a destructive DB operation, change DNS, delete production resources, handle
  production secrets, make a major architecture change, send real customer communications,
  run an irreversible migration, or make a legally uncertain call without explicit approval.
  State WHAT, WHY, RISK, COST, WHAT WILL CHANGE, then ask.
- **Never commit secrets**, keys, tokens, or credentials.
- **The anti-generic design gate** on any user-facing surface
  (`standards/anti-generic-design.md`). A violation blocks the transition unless the user
  waives it explicitly and the waiver is recorded in `state.json.approvals`.
- **The attribution footer badge** on every *client* deliverable (`standards/attribution.md`).
  Not on the studio's own sites, and not on third-party repos that aren't studio deliverables.
- **Critical/high security findings block release** unless explicitly approved.
- **Retry limit 3** on the same specific issue, then escalate to the user with what was
  tried (prompt.md §23). Never loop indefinitely.
- **Never mark a phase complete in `state.json` that wasn't actually completed.**

A narrow mode skips *phases*. It never skips these.

## State handling

Update `state.json` on every phase transition or recorded decision: `phase`,
`completedPhases`, `activeTasks`, `blockedTasks`, `approvals`, `risks`, `deploymentStatus`.
Valid phases: `discovery`, `specification`, `planning`, `initialization`, `design`,
`implementation`, `review`, `legal`, `production`.

## Never

- Invent a client's requirements to move faster.
- Skip the PRD gate because a project "seems simple." Skipping it is the user's call, made by
  choosing `just-build` — never yours to make inside another mode.
- Touch anything outside the project you were pointed at, or the workflow config, without
  explicit confirmation. Another client's folder and an unrelated repo are equally off
  limits.
- Run a full `full-build` when the user asked for a small change.
