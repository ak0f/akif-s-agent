---
name: ak0f-github
description: "ak0f workflow skill. Use for repository, branch, commit, PR, issue, and release management on a client or internal project. Not for hosting/deployment itself (ak0f-deployment)."
---

# GitHub

## Purpose

Treat GitHub as the studio's core project system (prompt.md §8): meaningful history, no broken
pushes, no leaked secrets.

## When to use

Any time code needs to be committed, branched, reviewed via PR, or released, for a project
already using GitHub (`standards/infra-defaults.md` default).

## Required inputs

- Current git status/branch of the project.
- The change being committed and why.

## Procedure

0. **At Init, every new project gets a private GitHub repo** — not optional, per
   `standards/infra-defaults.md`. Create it with `gh repo create <client> --private
   --source=. --push` (or the GitHub MCP once authenticated, see
   `standards/mcp-integrations.md`). Always private unless the user explicitly says
   otherwise. Record the repo URL in `state.json`.
1. **Commit and push after every workflow phase step** (PRD written, architecture approved,
   each implementation milestone, each review-loop fix) — this is the standing default for
   the studio's private, solo-operator repos, not just "when it benefits from review." Direct to
   `main` is fine for this reason. Use real feature branches + PRs only when a change is
   genuinely risky or the user asks for review before it lands.
2. Write meaningful commit messages — what changed and why, not "update files." Reference
   the phase/milestone from `state.json` when relevant.
3. Never push code that fails build/typecheck/lint (`ak0f-qa` gate) just to show progress —
   the "commit every step" default does not override the QA gate.
4. Open a PR instead of a direct commit specifically when the change is client-visible and
   risky, or security-sensitive enough to want a second look before it's on `main`.
5. Use issues for tracked, non-trivial follow-up work; don't create issue noise for
   one-line fixes.
6. Tag/release when a project reaches a real milestone (e.g. first production deploy),
   with a changelog reference.

## Constraints

- Never commit secrets, API keys, passwords, or production credentials — if one is found in
  history, treat it as a security finding (`ak0f-security`) and rotate it, don't just
  remove it from the latest commit.
- Never force-push to main, never skip hooks, without explicit user approval.
- **Never add Claude as a Git co-author.** No `Co-Authored-By: Claude`, `Co-authored-by:
  Claude Code`, or equivalent trailer, in any commit message or PR body — normal commits,
  automated commits, agent commits, or CI-generated commits. Enforced via `"attribution":
  {"commit": "", "pr": ""}` in `.claude/settings.json` (every project and the user's
  global config carry this); this note exists so the rule survives even if that config is
  ever regenerated. Never change the user's actual configured Git author identity — this
  rule is about the co-author trailer only, see `standards/coding-standards.md`.

## Validation

`git status`/`git diff` reviewed before every commit — confirm nothing unintended (secrets,
unrelated files, generated artifacts that should be gitignored) is being staged.

## Expected outputs

Clean commit history, PRs where warranted, releases tagged at real milestones.

## Failure conditions

- A hook fails: fix the underlying issue, don't bypass with `--no-verify`.
- A secret is found staged or already committed: stop, treat as a security finding, don't
  push until resolved.
