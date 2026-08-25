# Infrastructure Defaults

Studio-level defaults per `prompt.md` §16. These are defaults, not absolute requirements — the
Architecture skill / DevOps agent must still evaluate each project's actual needs (`prompt.md`
§20: not every project needs a database, auth, or payments).

Edit this table to match your own stack before first use. The point is that a default exists
and is written down, not that it's this particular one.

| Concern | Default | Why |
|---|---|---|
| Git provider | GitHub | Used across existing projects, and `gh` CLI is already in the permission allowlists. |
| Hosting | Netlify | Zero-config preview deploys per push, already used across existing projects. |
| Framework | Next.js (App Router) + TypeScript | Used across all current real projects. |
| Styling | Tailwind CSS | Used across all current real projects. |
| UI components | shadcn/ui (+ Radix primitives), Skiper UI registry for premium/animated components | Vendors component source directly into the project via CLI (no extra runtime dependency), works natively with Tailwind. See "UI component sourcing" below — this is a standing policy, not just a table entry. |
| Database | Prisma ORM, SQLite in dev, Postgres-portable schema for production | Avoids a second ORM/DB pattern per project. |
| Auth (when needed) | Custom session auth, argon2id hashing, DB-backed sessions | No need for a third-party auth SaaS unless a project specifically needs SSO/social login. |
| Browser QA | chrome-devtools MCP | Already configured and used. |

## Automatic repo + hosting (standing policy, not just a "default")

Every new project gets, during Init:

1. A **private** GitHub repo (`gh repo create <name> --private`, or the GitHub MCP once
   authenticated — see `standards/mcp-integrations.md`). Private by default, always — never
   public unless the user explicitly says otherwise.
2. A **preview site linked to that repo** for continuous deploys — every push builds and
   deploys automatically, so the project is testable live throughout Implementation, not just
   once at the end. This preview deployment is **not** the production-deploy hard gate (see
   `standards/approval-gates.md`) — it's an internal/testing URL on the host's own subdomain,
   reversible, no real customers see it.
3. **Commits pushed to the repo after every workflow phase step**, not just when a PR is
   warranted — for a solo-operator private repo, direct-to-main commits after each meaningful
   step (PRD written, architecture approved, each implementation milestone, each review-loop
   fix) are the default, so nothing is ever sitting uncommitted.

What stays a hard approval gate regardless: pointing a **real production domain** at the
project, any DNS change, and anything the project's own approval gates already cover
(`prompt.md` §7). Preview URLs and private-repo commits are routine, not gated.

## UI component sourcing (standing policy)

**Never hand-build a component from scratch before checking shadcn/ui, the Skiper UI
registry, and the `impeccable` skill first.** In order:

1. Your own existing components from previous projects (already styled to house standards,
   zero integration cost).
2. `shadcn/ui` — the standard component (`npx shadcn@latest add <component>`). At Init, run
   `npx shadcn@latest init` once per project so `components.json` and the Tailwind config are
   ready before any UI work starts.
3. **Skiper UI** (`npx shadcn add @skiper-ui/<component>`) — a trusted third-party shadcn
   registry for "un-common," animation-heavy components shadcn's own library doesn't have.
   Installs the same way, one file per component, no extra runtime package.
4. Only write a fully custom component when none of the above cover it — and even then, use
   `impeccable` for the actual design/craft work (`standards/design-standards.md`).

Both `shadcn` and Skiper UI **copy source code into the project** (`components/ui/`) rather
than adding an npm dependency to import from — review what gets copied like any other code
(`ak0f-code-review`), it's not exempt just because a CLI generated it. Some Skiper UI
components are **Pro/paid** (license key required) — using one is a real spend decision, not
a default; route it through `standards/approval-gates.md` like any other paid tool, and
prefer the free tier unless a paid component is genuinely worth it for a specific project.

## Deviating from defaults

State the reason briefly even when a project uses the default ("Next.js because X needs this"
is fine as one line). When deviating, the reason must be a real project requirement, not
preference — e.g. a client already has a WordPress site and only wants a small integration,
or an industry-specific tool requires a different runtime.

## Not yet decided (flag, don't guess)

Keep a running list here of infrastructure questions that are genuinely open, so no agent
quietly picks an answer. A real decision routed through `standards/approval-gates.md` (spend +
infrastructure gate) is not the same thing as a default. Typical entries:

- Production database host / persistent volume provider.
- Object storage for file uploads.
- Email/SMTP provider.

## MCP integrations

See `standards/mcp-integrations.md` for which servers are registered and what still needs
authentication. The repo-creation and auto-deploy policy above works via `gh` and the host's
own dashboard even before MCP auth is done; MCP just adds richer in-session control on top.
