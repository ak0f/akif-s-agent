# Workflow Commands

Every command invokes the same skill — `~/.claude/skills/ak0f-orchestrator/SKILL.md` — in a
different **mode**. The mode decides how much of the lifecycle runs. They work in any project
on the machine.

You can also call the skill directly with a mode: `/ak0f-orchestrator only-frontend`. If you
invoke it with no mode, it infers one from what you asked, defaulting to `resume`.

Command files: `~/.claude/commands/*.md`.

---

## Which one do I want?

```
Is the thing already built?
├─ No, starting from nothing
│  ├─ I want it specified, planned, documented properly ......... /full-build
│  └─ I know what I want, just make it ......................... /just-build
│
├─ No, and it's pitch material for a business I want as a client
│  └─ A one-page mockup to show at the door ..................... /mockup
│
├─ Yes, and I want to change it
│  ├─ UI only ................................................... /only-frontend
│  ├─ API / data / auth only .................................... /only-backend
│  ├─ One specific bug .......................................... /quick-fix
│  └─ It looks like every other AI-built site ................... /design-pass
│
└─ Yes, and I want to know if it's good
   ├─ Review it, don't change it ................................ /review-only
   └─ It's done, get it live .................................... /ship

Coming back to a project after a break .......................... /resume
```

The most common mistake is reaching for `/full-build` on a small change. That runs a
discovery interview and a PRD approval gate for a button. Use a narrow mode.

---

## Reference

| Command | Runs | Skips |
|---|---|---|
| `/resume` | Reads state, continues the recorded phase | Nothing — it's a continuation |
| `/full-build` | The complete lifecycle, Discovery → Production | Nothing |
| `/just-build` | Implementation + lean review | Discovery, PRD **and its gate**, Planning, `ARCHITECTURE.md`, Design, Legal, docs |
| `/only-frontend` | Frontend + QA + Critic | Discovery, PRD, Architecture, Legal |
| `/mockup` | One page + draft banner + dead-link hint + tracking | Discovery, PRD, Architecture, Backend, Legal |
| `/only-backend` | Backend + QA + Code Review + Security | Discovery, PRD, Legal |
| `/design-pass` | Anti-generic audit + fix + re-audit | Everything else. Adds no features |
| `/quick-fix` | One fix, one re-check | The whole review loop, docs, phase transition |
| `/review-only` | QA → Code Review → Security → Critic | All implementation |
| `/ship` | Legal → pre-production checklist → deploy approval | Nothing that gates a release |

---

## `/resume`

**Use when:** returning to a project, or you're not sure where it stands.

Reads the project's `state.json` (`<CLIENTS_DIR>/<client>/state.json` for a managed client
project, the repo root otherwise) and reports the current phase, completed phases, open
blockers, and pending approvals in a couple of sentences, then continues from the recorded
phase.

This is the default mode when you invoke the skill with no argument. Its whole purpose is
that **you should never have to re-explain a project that already has state.**

```
/resume acme-dental
```

---

## `/full-build`

**Use when:** a new project where the requirements genuinely need working out, and the
documentation trail matters (client work, anything someone else will maintain).

```
Discovery (ak0f-product-manager)
  → Specification: docs/PRD.md              ►► HARD GATE: you approve the PRD
  → Planning: ROADMAP.md + ARCHITECTURE.md  ►► gate on the roadmap
  → Init: private GitHub repo + preview site
  → Design: design system, driven by anti-generic-design.md
  → Implementation (frontend / backend)
  → Review Loop: QA → Code Review → Security → Critic
  → Legal (only the documents this project actually needs)
  → Production                              ►► HARD GATE: deploy approval
```

Discovery is a real conversation, not a form. Nothing proceeds past the PRD without your
explicit approval.

```
/full-build A booking site for a physiotherapy practice
```

---

## `/just-build`

**Use when:** the spec is already clear in your head and an interview would waste your time.
The escape hatch from process.

**Skips:** Discovery, the PRD *and its approval gate*, Planning, the `ARCHITECTURE.md`
write-up, the Design phase, Legal, documentation regeneration.

How it behaves:

- **Your prompt is the spec.** No interview. At most one question, and only if getting it
  wrong would make the work useless. Otherwise it states assumptions in one line and builds.
- **Architecture is inferred** from the existing stack, folder structure, and patterns. New
  project → `standards/infra-defaults.md`, announced in one line.
- **Lean review, only what applies:** `ak0f-qa` always; `ak0f-security` whenever data, auth,
  user input, or a new dependency is involved; `ak0f-critic` whenever something user-facing
  changed; `ak0f-code-review` only for substantial changes.
- **It records what it bypassed** as a `skipped-gates` entry in `state.json.approvals`, with
  the assumptions it built on — so a later `/resume` doesn't mistake this for a project with
  an approved PRD.

Legal is **deferred, not cancelled**. A project built this way still needs `/ship` before
production.

```
/just-build Add a contact form with email notification to the marketing site
```

---

## `/only-frontend`

**Use when:** UI, components, responsive, or accessibility work on a project that exists.

**Skips:** Discovery, PRD, Architecture, Legal.

1. `ak0f-frontend` reads `standards/anti-generic-design.md` first, then works through the
   `impeccable` skill (`shape` → build → `polish` → `audit`), sourcing components in order:
   your own existing components → shadcn/ui → Skiper UI → custom.
2. `ak0f-qa` (build, typecheck, lint, live browser check) and `ak0f-critic` (real-user pass +
   anti-generic audit).
3. Code Review and Security get added only if the change touched data handling, auth, or user
   input.

If no architecture exists and the change is more than cosmetic, it says so and asks rather
than inventing one silently.

```
/only-frontend Rebuild the hero section — it looks like a template
```

---

## `/mockup`

**Use when:** you want a one-page mockup to put in front of a business owner. Pitch material,
not a client deliverable.

**Skips:** Discovery, PRD, Architecture, Backend, Legal, phase transitions.

**One page, never a website.** The mockup is a door-opener; the full site gets built once the
contract is signed. Hero, services, gallery, about the business *with founding year*, jobs,
contact — nothing else. Target under 45 minutes, because three hours per mockup times three
per week is nine hours and makes the whole pipeline unaffordable.

It fills a template kit at `<MOCKUP_KIT>` rather than building from scratch. Three fixtures
ship with every mockup and are the point of the mode:

1. **The draft banner** at the top — this is explicitly not a finished site.
2. **The dead-link hint.** Every nav entry and the burger carry a `data-draft` attribute;
   clicking one raises *"This website could be real"* with a link to your own site. A dead
   link in a draft otherwise reads as sloppy work — this turns the mockup's weakest moment
   into the argument. Logo, `tel:` links and the main CTA stay working, because they prove
   the page is real.
3. **Access tracking.** A serverless function, one unlisted subdomain per lead, the report
   key in an environment variable. Answers the only question that matters after a visit: did
   they look at it, how long, and did they pass the link on.

Delivery is an unlisted subdomain with `noindex`, any QR code points at a tagged URL, and
deletion runs 7 days after a rejection — the site *and* the access log.

**Photos are the prospect's own**, taken from their existing site for a private draft. Never
map-service photos, never stock photos of other people's work. Gaps stay as marked
placeholders and become the argument for real photography.

This mode is optional. If you don't do outbound pitching, delete it along with `<MOCKUP_KIT>`.

```
/mockup Miller Kitchens, Springfield — trigger: open AVOR role
```

---

## `/only-backend`

**Use when:** API, database, business logic, auth, or integration work.

**Skips:** Discovery, PRD, Legal.

Runs `ak0f-backend` → `ak0f-qa` → `ak0f-code-review` → `ak0f-security`.

**Security is not skippable here.** Backend work touches data by definition. `ak0f-critic`
runs only if something user-facing changed.

Stays inside `ARCHITECTURE.md`'s boundaries where one exists; if the architecture doesn't fit
reality, it reports that instead of working around it.

```
/only-backend Add rate limiting to the booking endpoint
```

---

## `/design-pass`

**Use when:** something looks generic, templated, or unfinished. This is the answer to "it
looks like every other AI-built site."

**Adds no features.** It audits and fixes:

1. `ak0f-frontend` walks every section of `standards/anti-generic-design.md` against the
   current UI — background and color, hero, layout and structure, components and icons,
   typography and branding, motion, copy, brand fit — and fixes each violation, reporting
   what changed and why.
2. `ak0f-critic` re-audits the live product against the same list and logs anything left in
   `docs/CRITIC-LOG.md`.

The test that decides whether it passed: **cover the logo. Could this page belong to a
different company in a different industry? If yes, it isn't done.**

```
/design-pass The whole marketing site
```

---

## `/quick-fix`

**Use when:** one specific, known bug. Not exploratory debugging of something vague.

- Identifies the exact cause first — not "tests fail," but which test and which assertion.
- Routes to the single owning agent per `standards/self-healing.md`, fixes, then re-runs
  **only the check that caught it**.
- No full review loop, no documentation regeneration, no phase transition.
- If the fix turns out to need an architecture change or a new dependency, it stops and says
  so before doing it.

```
/quick-fix The mobile nav doesn't close after clicking a link
```

---

## `/review-only`

**Use when:** you want to know the state of something before deciding what to do about it.

Runs `ak0f-qa` → `ak0f-code-review` → `ak0f-security` → `ak0f-critic` (including the
anti-generic design audit), in that order, on what already exists.

**Changes nothing.** It reports findings grouped by owning agent, with severity, and asks
what to fix before fixing anything.

```
/review-only
```

---

## `/ship`

**Use when:** the work is done and you want it live.

1. `ak0f-legal` — only the documents this project actually needs, based on its real
   jurisdiction and data processing. Not the full boilerplate set by default.
2. Pre-production checklist: build, tests, typecheck, lint, security audit, dependency audit,
   docs current, environment configured, smoke tests.
3. Presents the production deploy as an explicit approval request — **WHAT, WHY, RISK, COST,
   WHAT WILL CHANGE** — then waits.

It never deploys to production, changes DNS, or touches production secrets without that
approval.

```
/ship acme-dental
```

---

## Gates that apply in every mode

A narrow mode skips *phases*. It never skips these:

- **Approval gates** (`prompt.md` §7): no spending money, creating paid infrastructure,
  deploying to production, destructive DB operations, DNS changes, deleting production
  resources, handling production secrets, major architecture changes, real customer
  communications, irreversible migrations, or legally uncertain calls — without explicit
  approval, stated as WHAT / WHY / RISK / COST / WHAT WILL CHANGE.
- **Never commit secrets**, keys, tokens, or credentials.
- **`standards/anti-generic-design.md`** on every user-facing surface. A violation blocks the
  phase transition unless you waive it explicitly and the waiver is recorded in
  `state.json.approvals`.
- **Critical and high security findings block release** unless explicitly approved.
- **Retry limit 3** on the same specific issue, then it escalates to you with what was tried.
- **No phase gets marked complete in `state.json` that wasn't actually completed.**

If you enable `standards/attribution.md`, the footer credit joins this list for client
deliverables. It is off by default.

The one gate a mode can skip is the PRD approval gate, and only via `/just-build` — because
that's your decision to make, not the orchestrator's.

## No research, in any mode

There is no research agent, skill, or phase (`prompt.md` §13). The workflow builds from what
you said, the existing code, these standards, and the stack's own documentation. What can't
be known gets stated as an assumption or asked; failing that, capped at 2 targeted lookups,
then written down as `unknown` and moved past. Never invented. `ak0f-legal` is the single
exception, under the same 2-fetch budget.

## Working in an unmanaged repo

The commands work in any repo. Three things change:

- `state.json` and `docs/` live at the repo root, not `<CLIENTS_DIR>/<client>/`.
- No footer attribution badge, no CRM or dashboard sync.
- **The repo's own conventions win** — its stack, formatting, commit style, folder structure.
  The standards supply the quality bar (anti-generic design, security, review loop, clean
  code), not house style imposed on an existing codebase.

All paths in the commands and agents resolve against the workflow root, `<WORKFLOW_ROOT>`. If
this repo ever moves, that string needs updating across
`~/.claude/skills/ak0f-orchestrator/SKILL.md`, `~/.claude/commands/*.md`,
`~/.claude/agents/ak0f-*.md`, and `~/.claude/CLAUDE.md`.
