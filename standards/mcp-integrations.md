# MCP Integrations

Per `prompt.md` §17: only add MCP servers that genuinely need tool access, with minimal
permissions, documented here. The studio wants **GitHub** and **Netlify**, in addition to the
already-configured chrome-devtools MCP (used for QA/browser checks, see `ak0f-qa`), so that
new projects get a **private GitHub repo created automatically**, commits pushed after every
workflow phase step, and a **preview site wired up for continuous deploys** so work is
testable live throughout Implementation — not just at the very end.

This file is a **live status record**, not a spec. Keep it current for your own machine: what
is registered, what is authenticated, and what step is still outstanding.

## Status

Both are **registered at user scope** (`~/.claude.json`, scope `user` — available in every
Claude Code session on this machine, any directory), via:

```
claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --scope user
claude mcp add netlify --scope user -- npx -y @netlify/mcp
```

Neither is **authenticated** yet — that step needs a credential/interactive login only the
account owner can provide, and can't be completed from an unattended session:

- **GitHub**: connection failed with "Incompatible auth server: does not support dynamic
  client registration" — the hosted GitHub MCP endpoint needs a Personal Access Token, not
  browser OAuth, when used from Claude Code (OAuth here only fully works in VS Code). Create
  one at github.com → Settings → Developer settings → Fine-grained tokens (or a classic token
  with `repo` scope for simplicity on a single-operator account), then re-add with the token
  attached:
  ```
  claude mcp remove github --scope user
  claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --scope user \
    --header "Authorization: Bearer <YOUR_PAT>"
  ```
  **Scope needed for auto-repo-creation** (not just read/write on existing repos): a classic
  PAT with `repo` scope covers create + read + write on private repos, which is what
  `ak0f-github` / `ak0f-devops` need to open a new private repo per project automatically. A
  narrower fine-grained token needs "Administration: Read and write" (to create repos) plus
  "Contents" and "Pull requests: Read and write" on the target account.
- **Netlify**: connection timed out after 30s — the official server does browser-based OAuth
  on first tool call, which can't complete in a non-interactive session. Run a normal
  (foreground, interactive) Claude Code session once and trigger any Netlify MCP tool (e.g.
  ask it to list your sites) — a browser window will open for login, and it stays
  authenticated after that. If that's inconvenient, set `NETLIFY_AUTH_TOKEN` as an env var for
  the MCP server instead (Netlify → User settings → Applications → Personal access tokens):
  ```
  claude mcp remove netlify --scope user
  claude mcp add netlify --scope user -e NETLIFY_AUTH_TOKEN=<YOUR_PAT> -- npx -y @netlify/mcp
  ```

Until authentication completes, `ak0f-github` / `ak0f-devops` fall back to the `gh` CLI and
the host's native GitHub-integration auto-deploy (see below) — the MCP servers add richer tool
access (Actions, Dependabot, site config from inside Claude) on top of that, they aren't
strictly required for the core "repo + auto-deploy" behavior.

## Fallback that works even before MCP auth is done

The core "repo + auto-deploy" behavior doesn't actually require the MCP servers to be
authenticated:

1. **Repo creation**: `gh repo create <name> --private --source=. --push` (via the `gh` CLI)
   creates the private repo and pushes in one step. If a session's `gh` isn't authenticated,
   run `gh auth login` once, interactively, yourself.
2. **Auto-deploy**: connect the new GitHub repo to the host **once**, either via its MCP (once
   authenticated) or manually in its dashboard ("Add new site → Import from Git"). After that
   one-time link, the host's own GitHub integration builds and deploys automatically on every
   push — no MCP, token, or Claude involvement needed for each individual deploy. This is what
   actually delivers "auto hosting and testing it on deployment": every commit `ak0f-github`
   pushes triggers a real preview build.

MCP just makes both of these controllable from inside a Claude Code session (create the repo,
check the deploy status, read build logs) instead of needing the dashboard/CLI by hand.

## Not added

- **chrome-devtools MCP** — already configured per project, kept as-is for browser-based QA.
- Anything else from `prompt.md` §17's example list (databases, filesystem, cloud providers,
  monitoring, project management) — no stated need yet. Add only when a real project requires
  that specific tool access, following the same pattern: identify why, identify permissions,
  minimize, document here.

## Verification note

MCP tooling changes fast. Re-verify the setup commands above against GitHub's and your host's
own current documentation before use if this file hasn't been touched in a few months, and
record the date you last checked.
