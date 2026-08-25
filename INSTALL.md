# Install

The workflow has two halves. This repo ships both:

- **`standards/`, `templates/`, `prompt.md`** — the process definition. Stays in the cloned
  repo; nothing reads it from `~/.claude`.
- **`claude/`** — the runnable layer: 1 orchestrator skill, 13 procedure skills, 12 agents,
  10 slash commands. These get copied into `~/.claude/` so Claude Code can find them.

## Requirements

- [Claude Code](https://claude.com/claude-code) installed and working.
- Git.
- Optional: the `impeccable` skill, which the frontend agent calls for design craft. Without
  it the frontend agent still works, it just loses that step.

## Install

```bash
git clone https://github.com/ak0f/akif-s-agent.git
cd akif-s-agent
```

Then, on macOS/Linux (or Git Bash on Windows):

```bash
./install.sh --dry-run    # see what it would do
./install.sh
```

On Windows PowerShell:

```powershell
.\install.ps1 -DryRun
.\install.ps1
```

The installer copies `claude/**` into `~/.claude/`, substituting `<WORKFLOW_ROOT>` with the
absolute path of your clone so every `standards/…` reference resolves from any directory.
Anything it overwrites is first backed up to `~/.claude/.ak0f-backup/<timestamp>/`.

**Don't move the clone afterwards.** The installed files hold an absolute path to it. If you
do move it, re-run the installer from the new location.

To remove everything it installed: `./install.sh --uninstall` (or `.\install.ps1 -Uninstall`).

### Name collisions

The 10 slash commands use plain names — `/resume`, `/ship`, `/full-build`, and so on. If you
already have commands with those names, the installer lists them and backs them up before
replacing. Check that list before you confirm.

## Make the rules apply in every project

The commands work as soon as they're installed. To also make the standing rules apply when
you *haven't* typed a command, add this to `~/.claude/CLAUDE.md`, replacing the path with
your clone:

```markdown
# ak0f website workflow

The workflow is the default way to do software work in any project, in any directory.
Skill: `~/.claude/skills/ak0f-orchestrator/SKILL.md`. Workflow root:
`/absolute/path/to/akif-s-agent` — all `standards/…` and `templates/…` paths resolve
there, never against the working directory.

Pick the mode that matches the ask; don't run the full lifecycle for a small change:
`/just-build` · `/only-frontend` · `/only-backend` · `/mockup` · `/quick-fix` ·
`/design-pass` · `/review-only` · `/full-build` · `/ship` · `/resume`

Two rules hold in every project, whether or not the orchestrator was explicitly invoked:

- **No research phase** (`prompt.md` §13). Build from what the user said, the existing code,
  and the standards. Ask what you don't know, or write `unknown`. Never browse your way
  through a build; never invent a version, price, or legal requirement.
- **`standards/anti-generic-design.md` is a hard gate** on every user-facing surface. No
  unmotivated gradients, no badge above the hero, no three equal feature cards, no
  Zap/Shield/Sparkles icons in colored circles, no default fade-up scroll animation, no
  "Get Started" + "Learn More", no invented stats, no buzzwords. Every decision answers
  "what fits this company?" — not "what looks modern?" If swapping the logo would let a
  different company use the page unchanged, it isn't finished.
```

## Configure it

The standards ship with placeholders instead of someone else's studio details. Fill in the
ones you'll use and delete the rest — see the table in [`README.md`](README.md#configuring-it-for-yourself).

The two that matter most on day one:

- **`<CLIENTS_DIR>`** — where client projects live, e.g. `clients/`. If every project is a
  standalone repo, delete the concept; `state.json` then lives at each repo root, which is
  already the default outside a managed tree.
- **`<DESIGN_SYSTEM_DOC>`** — your own `DESIGN.md`, if you have a house design language.
  Having none is a fine answer: delete the reference and `standards/anti-generic-design.md`
  carries the quality bar on its own.

`standards/attribution.md` (the "built by" footer credit) is **off by default**. Enable it
only if you want it, and fill in `<STUDIO_NAME>` / `<STUDIO_URL>` plus your own two logo
files first.

`standards/mcp-integrations.md` describes an unauthenticated GitHub + Netlify MCP setup. It's
a status record for one machine, not a spec — rewrite it to match yours, or delete it. The
workflow's repo-and-preview-deploy behavior works through the `gh` CLI without any MCP server.

## Verify

Open a new Claude Code session in any repo and run:

```
/resume
```

It should report that there's no `state.json` yet rather than failing to find the skill. Then
try a real one:

```
/just-build a single-page site for a bike repair shop
```

If it can't locate `standards/`, the workflow root didn't substitute — re-run the installer
from the clone directory.
