# ak0f Website Workflow

A reusable process definition for building software with Claude. It turns a rough idea into a
fully planned, implemented, reviewed, tested, documented, and deployable application, through
a fixed set of specialized agents and a controlled phase lifecycle with approval gates.

## Install

```bash
git clone https://github.com/ak0f/akif-s-agent.git
cd akif-s-agent
./install.sh          # or: .\install.ps1 on Windows PowerShell
```

Pass `--dry-run` (`-DryRun`) first to see what it would write. Full instructions, including
how to make the rules apply without typing a command: [`INSTALL.md`](INSTALL.md).

## Contents of this repository

```
akif-s-agent/
  prompt.md       Master build instruction. The full specification of the workflow: agent
                  roles, the 9-phase project lifecycle, approval gates, self-healing
                  routing, and the quality bar. Read this first if you are changing how
                  the workflow itself works.
  README.md       This file.
  INSTALL.md      Setup, configuration, and verification.
  COMMANDS.md     Reference for every slash command: what each one runs, what it skips,
                  when to use it, and how to choose between them.
  standards/      Studio-wide rules every agent and project must follow.
  templates/      Per-project document templates and the state.json schema.
  claude/         The runnable layer, copied into ~/.claude by the installer:
                    skills/ak0f-orchestrator/   the entry point
                    skills/ak0f/                13 procedure skills
                    agents/                     12 specialist agents
                    commands/                   10 slash commands
  install.sh      Installer (bash).
  install.ps1     Installer (PowerShell).
```

### standards/

| File | Defines |
|---|---|
| `approval-gates.md` | Which actions require explicit user approval before proceeding (spending money, production deploys, DNS/secrets changes, destructive DB operations, major architecture changes). |
| `coding-standards.md` | Simple-over-clever code conventions all implementation agents follow. |
| `design-standards.md` | Visual and interaction quality bar; a project's own brand always overrides these generic defaults. |
| `anti-generic-design.md` | **Hard gate.** The banned patterns that make AI-built sites look like the same SaaS template, and what to do instead. Enforced like a failing build. |
| `attribution.md` | **Opt-in.** How to attach a "built by" footer credit and matching legal-page paragraph to client deliverables, if your studio wants one. Off by default. |
| `infra-defaults.md` | Preferred Git provider, hosting, database, and component-sourcing order (existing project components → shadcn/ui → Skiper UI). |
| `mcp-integrations.md` | Which MCP servers are registered, what they are authenticated for, and remaining setup steps. |
| `memory.md` | How agents persist and recall project context across sessions. |
| `review-loop.md` | The QA → Code Review → Security → Critic loop that runs after implementation. |
| `self-healing.md` | Failure routing table: which agent owns a fix when a downstream review finds a problem. |
| `writing-guidelines.md` | House style for any text the workflow generates, client-facing or internal. |

### templates/

| File | Purpose |
|---|---|
| `PRD.md` | Product requirements document, produced during Discovery. |
| `ROADMAP.md` | Phased delivery plan, produced during Planning. |
| `ARCHITECTURE.md` | System architecture and tech stack decisions. |
| `SECURITY.md` | Security posture and findings log. |
| `CHANGELOG.md` | Record of shipped changes. |
| `CRITIC-LOG.md` | Findings from the adversarial review stage. |
| `README.md` | Starting point for a new project's own README. |
| `project-state.schema.json` | JSON schema for each project's `state.json`, the machine-readable record of its current phase, tasks, approvals, and risks. |
| `attribution/` | Opt-in footer-credit component and legal-page snippet, with placeholders to fill in. |

## How the workflow works

A project moves through a fixed set of phases, defined in full in `prompt.md`:

```
Discovery → Specification (PRD) → Planning (Roadmap, Architecture) →
Initialization → Design → Implementation → Review Loop → Legal → Production
```

There is no research phase. The workflow builds from the client's answers, the existing code,
these standards, and the stack's own documentation. What can't be known gets asked or marked
`unknown` — never invented, and never turned into a browsing session (`prompt.md` §13).

The **Review Loop** is not a single pass. After implementation, QA, Code Review, Security, and
Critic (an adversarial "real user" review) each run in sequence. Any finding routes back to
the agent responsible for the affected area, gets fixed, and the loop reruns until it passes.

A dedicated **Orchestrator** agent tracks where a project is in this lifecycle, reads and
updates its `state.json`, delegates each phase to the right specialist agent, and enforces the
approval gates in `standards/approval-gates.md`. It does not write code or documents itself.

The specialist roles are Product Manager, Architect, Frontend, Backend, Security, Code Review,
QA, Legal, Documentation, DevOps, and Critic. Each one's responsibilities are specified in
`prompt.md`; each ships as an agent in `claude/agents/` backed by a procedure skill in
`claude/skills/ak0f/`.

## Entry point: the `/ak0f-orchestrator` skill

The whole workflow is invoked through one skill, installed to
`~/.claude/skills/ak0f-orchestrator/SKILL.md`. It is the single source of truth for modes,
routing, and gates; the `ak0f-orchestrator` agent is a thin pointer to it.

It takes a **mode**, so a small change doesn't drag the full lifecycle behind it. Each mode
also has its own slash command in `~/.claude/commands/`:

| Command | Mode | Runs |
|---|---|---|
| `/resume` | `resume` *(default)* | Read `state.json`, report the phase, continue |
| `/full-build` | `full-build` | The complete lifecycle, Discovery through Production |
| `/just-build` | `just-build` | Straight to implementation + lean review. No discovery, PRD, architecture doc, design phase, or legal |
| `/only-frontend` | `only-frontend` | UI work + QA + Critic. No discovery, PRD, or architecture |
| `/only-backend` | `only-backend` | API/data work + QA + Code Review + Security |
| `/mockup` | `mockup` | One-page pitch mockup from a template kit. Frontend only |
| `/design-pass` | `design-pass` | De-genericize existing UI against `anti-generic-design.md`. No new features |
| `/quick-fix` | `quick-fix` | One targeted fix, re-run only the check that caught it |
| `/review-only` | `review-only` | QA → Code Review → Security → Critic, report only |
| `/ship` | `ship` | Legal → pre-production checklist → deploy approval request |

Modes skip *phases*. They never skip the always-on gates: approval gates, no committed
secrets, the anti-generic design gate, and critical/high security findings blocking release.

**[`COMMANDS.md`](COMMANDS.md) is the full reference** — what each command runs, what it
skips, when to reach for it, and a decision guide for picking between them.

The commands work in any repo on the machine. Outside a managed studio tree, `state.json` and
`docs/` live at the repo root, the footer badge doesn't apply, and the repo's own conventions
beat these defaults.

## Configuring it for yourself

The standards use placeholders rather than hardcoded studio details. Replace these once,
before first use:

| Placeholder | Replace with | Appears in |
|---|---|---|
| `<WORKFLOW_ROOT>` | *Handled for you* — the installer substitutes the path of your clone | `claude/**`, `COMMANDS.md` |
| `<CLIENTS_DIR>` | Where client projects live, e.g. `clients/` — or delete the concept if every project is standalone | `standards/`, `COMMANDS.md` |
| `<STUDIO_NAME>`, `<STUDIO_URL>` | Your studio's name and site, only if you enable `standards/attribution.md` | `standards/attribution.md`, `templates/attribution/` |
| `<DESIGN_SYSTEM_DOC>` | Path to your own `DESIGN.md`, if you have a house design language | `standards/design-standards.md` |
| `<MOCKUP_KIT>` | Path to your one-page mockup template kit, if you use `/mockup` | `COMMANDS.md`, `claude/commands/mockup.md` |
| `<MEMORY_VAULT>` | Folder for the long-term memory vault, if you use `standards/memory.md` | `standards/memory.md` |

Anything you don't use, delete. A standard nobody follows is worse than a missing one.
[`INSTALL.md`](INSTALL.md#configure-it) walks through the ones that matter on day one.

## How the two layers fit together

The workflow splits configuration into layers, kept deliberately separate so a new agent or
service does not require rewriting everything else:

- **The process layer** (`standards/`, `templates/`, `prompt.md`): studio-wide rules and
  document shapes. Read from the clone, at the absolute path the installer baked in. Edit
  these in place — no reinstall needed, the agents read them fresh every time.
- **The runnable layer** (`claude/`): the entry-point skill, the procedure skills, the agent
  definitions, and the slash commands. Copied into `~/.claude/` by the installer. Edit these
  in the repo and re-run the installer, or edit `~/.claude/` directly and copy back.
- **Project folders**: each is its own repository with its own `docs/`, `state.json`, and
  `.claude/settings.json`. They consume the standards and templates from this repo but do not
  live in it.

That split is why the workflow runs in any directory on the machine: the agents resolve
`standards/…` against the clone, not against wherever you happen to be working.

## Using it

Starting a new project:

1. Create the project folder.
2. Run `/full-build` and describe the idea (or `/ak0f-orchestrator` and let it pick the mode).
3. It creates `state.json` at phase `discovery` and hands off to `ak0f-product-manager` for a
   real conversation about what you want to build. No forms, no questionnaires.
4. Once discovery is sufficient, it writes `docs/PRD.md` from `templates/PRD.md` and stops for
   your approval. Nothing proceeds past this point without it.
5. After approval, the orchestrator moves the project through Architecture, Implementation,
   the Review Loop, Legal, and Deployment, delegating each phase and stopping at every gate
   defined in `standards/approval-gates.md`.

Resuming a project: `/resume`, or just ask about it. The orchestrator reads `state.json` and
picks up from the recorded phase. You should not need to re-explain the project.

Working on an existing project: pick the narrow mode that matches the ask — `/only-frontend`
for UI, `/only-backend` for API and data, `/quick-fix` for a single known bug, `/design-pass`
when something looks like every other AI-built site. These skip the phases that don't apply
instead of re-running discovery for a button change.

## Ground rules

- Never invent requirements. Ask the person who knows.
- Never skip the PRD-approval gate.
- Never spend money, deploy to production, or touch DNS, secrets, or destructive database
  operations without explicit approval (`prompt.md` §7).
- Simple over clever, necessary over impressive (`standards/coding-standards.md`).
- A project's own brand always beats the generic design defaults
  (`standards/design-standards.md`).
- No page ships that would work unchanged for a different company with a different logo
  (`standards/anti-generic-design.md`).
- No research phase. Ask, assume out loud, or write `unknown` — never invent, never browse
  your way through a build (`prompt.md` §13).
- Critical and high-severity security findings block release unless explicitly approved.

## Status

Complete and in use: all specialist skills and agents, the full review loop including the
Critic stage, live browser testing via MCP, and the standing auto-repo / auto-preview-deploy
policy. A project can go end to end from Discovery through Production. Hardening the
orchestrator's routing and self-healing rules from real usage is ongoing rather than a
one-time build; see the routing table in `standards/self-healing.md`.

Built against Claude Code on Windows with a Next.js + Tailwind + Netlify default stack. The
lifecycle, gates, and review loop are stack-agnostic; `standards/infra-defaults.md` and
`standards/coding-standards.md` are the two files that assume that stack, and both are meant
to be edited.

## License

MIT — see [`LICENSE`](LICENSE). Fork it, rename it, strip out the parts you don't want.

For the full specification this summary is based on, read [`prompt.md`](prompt.md).
