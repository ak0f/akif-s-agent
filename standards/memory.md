# Memory (Obsidian-compatible)

Long-term project and studio memory, implemented by the `ak0f-memory` skill
(`~/.claude/skills/ak0f/memory/SKILL.md`). This is the spec that skill implements — read that
skill for the step-by-step procedure, this file for the *why* and the exact rules.

## Vault location

`<MEMORY_VAULT>` — a plain folder of Markdown files, sibling to your project folders and this
workflow repo. A sensible default is `memory/` next to `<CLIENTS_DIR>`.

Open it in Obsidian via **Open folder as vault**, pointed at that exact path. Nothing else is
required to set up the vault itself — see "Access method" below for why.

## Access method — why no MCP server is required

Obsidian vaults are plain directories of Markdown files with YAML frontmatter; Obsidian itself
is just a renderer/indexer on top of that folder, not a database. Claude Code already has
direct filesystem read/write access to any local path. That means:

- **Reading and writing memory needs no MCP server at all.** `ak0f-memory` uses `Read`,
  `Write`, `Edit`, `Glob`, and `Grep` directly against the vault, exactly like any other file
  in this repo. This works whether or not Obsidian is even running, needs no API key or local
  HTTPS port, and has no extra attack surface.
- **The community "Obsidian Local REST API with MCP" plugin** (coddingtonbear) is the option
  if you later want a *different* AI client (Claude Desktop, a phone-based assistant, etc.) to
  reach the same vault over MCP. It's a real option — but it needs Obsidian installed, the
  community plugin enabled, an API key issued and stored, and a running Obsidian instance to
  serve requests. It also had a patched authenticated path-traversal vulnerability (fixed in
  v4.1.3) — if this route is ever taken, pin to v4.1.3 or later, never an older release.
- **Decision**: default to direct filesystem access for Claude Code. Do not add the Obsidian
  MCP server unless a concrete need shows up (e.g. wanting memory access from Claude Desktop
  specifically) — adding it "because it exists" contradicts `standards/mcp-integrations.md`'s
  own rule of only adding MCP servers with a genuine, stated need.

Obsidian itself does not need to be installed or running for Claude to use this memory system
— installing the app only matters for you to *browse/search it visually* with Obsidian's own
UI (graph view, backlinks, etc.).

## Memory types

Every note gets exactly one type in its frontmatter (`type:`), used consistently so search
and the Obsidian graph stay meaningful:

| Type | Frontmatter `type:` | Where it lives | What it captures |
|---|---|---|---|
| **PROJECT MEMORY** | `project-memory` | `Projects/<project>/project.md` | The durable index for one project: what it is, current state summary, links to its real docs (`<CLIENTS_DIR>/<client>/docs/*.md`), and links to that project's own decisions/facts/security/pattern notes. |
| **GLOBAL KNOWLEDGE** | `global-knowledge` | `Knowledge/` | Durable facts not tied to one client — e.g. a host's free-tier build-minute limit, confirmed stack behavior, studio-wide conventions discovered in practice. |
| **ARCHITECTURE DECISION** | `architecture-decision` | `Projects/<project>/decisions/` (project-specific) or `Decisions/` (affects the workflow itself) | A significant, non-obvious architecture choice and its rationale — what was decided, why, what alternatives were rejected and why. Complements, doesn't replace, `docs/ARCHITECTURE.md`'s own decision log. |
| **CONFIRMED FACT** | `confirmed-fact` | `Projects/<project>/facts/` or `Facts/` | A fact that was expensive to establish and is worth not re-establishing — a client-supplied detail, a legal requirement confirmed once, a stack behavior verified the hard way. Record source and date. There is no research phase (`prompt.md` §13), so this is how the workflow avoids asking the same question twice. |
| **SECURITY FINDING** | `security-finding` | `Projects/<project>/security/` or `Security/` | A security *pattern* or *lesson* worth remembering — e.g. a recurring class of bug across projects. Project-specific point-in-time findings with severity/status stay in `docs/SECURITY.md`; this is for the durable lesson, not the tracking record. |
| **REUSABLE PATTERN** | `pattern` | `Patterns/` (promoted) or `Projects/<project>/patterns/` (project-local, not yet confirmed reusable) | A concrete, reusable solution (component, config, approach) that worked and is worth reaching for again — promote from a project folder to `Patterns/` once it's proven useful on a second project. |

### Note frontmatter (required)

```yaml
---
type: architecture-decision   # one of the five type slugs above
project: acme-dental          # omit for studio-wide notes (Knowledge/, Decisions/, Facts/, Security/, Patterns/)
date: 2026-08-09
tags: [nextjs, hosting]        # free-form, keep short
---
```

Consistent frontmatter is what makes Obsidian's search/graph/backlinks actually useful —
don't skip it to save time.

## When to search memory

Before any major architecture, product, or infrastructure decision (new project's tech stack,
a mid-project architecture change, choosing a third-party service), `Grep`/search the vault
for relevant prior decisions, confirmed facts, or patterns first. Cite what's found ("per
`Patterns/...`, we already know X") rather than re-deriving it from scratch. If nothing
relevant turns up, say so and proceed normally.

## When to write memory

- **Project Init**: create `Projects/<project>/project.md`.
- **A real architecture decision is made** (not every routine choice — the ones that would be
  genuinely useful to know about later, or that took real deliberation).
- **A fact that was expensive to establish and won't go stale** — e.g. "this jurisdiction's
  privacy requirements for X" or "this client's hosting is already with Provider Y" is worth
  keeping; "the current price of a hosting plan this week" is not, because it will be wrong by
  the time it's read.
- **A security finding turns out to be a recurring pattern**, not just a one-off bug.
- **A pattern proves reusable** — the second time a solution gets reached for again, promote
  it from a project folder to `Patterns/`.
- **At project completion / a major phase transition**, write back anything durable that
  emerged and isn't already captured in `docs/`.

## What NOT to save (per `prompt.md` §12/§21 — no noise, no fabrication)

- Full chat transcripts or session logs — memory is curated, not a recording.
- Anything already canonical in `docs/PRD.md`, `ROADMAP.md`, `ARCHITECTURE.md`, `SECURITY.md`,
  `CHANGELOG.md`, or `state.json` — link to it, don't fork it.
- Temporary/in-progress task state — that belongs in `state.json.activeTasks`, not memory.
- One-off debugging detail with no reuse value ("fixed a typo in X").
- Anything time-sensitive that will silently go stale and mislead a future session (exact
  current pricing, exact current library version) unless explicitly dated and flagged as a
  point-in-time snapshot.
- **Secrets, API keys, passwords, tokens, or client PII — never, under any circumstance.**
  Same rule as the GitHub skill's "never commit secrets," applied to memory too.

## Relationship to `state.json` and `docs/`

`state.json` is short-lived machine state (current phase, active tasks) for resuming a
session. `docs/*.md` is the canonical, git-tracked, per-project record. The vault is the layer
above both: durable, cross-session, occasionally cross-project understanding that doesn't have
a natural home in either. When in doubt about where something belongs, prefer `docs/` or
`state.json` if it fits there — memory is for what's left over.
