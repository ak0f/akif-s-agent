#!/usr/bin/env bash
# Installs the ak0f website workflow into ~/.claude on this machine.
#
#   ./install.sh                 # install / update
#   ./install.sh --dry-run       # show what would change, write nothing
#   ./install.sh --uninstall     # remove everything this script installed
#
# Existing files are backed up to ~/.claude/.ak0f-backup/<timestamp>/ before being
# overwritten. Nothing outside ~/.claude/{agents,commands,skills} is touched.

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SRC="$REPO/claude"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$CLAUDE_DIR/.ak0f-backup/$STAMP"

DRY_RUN=0
UNINSTALL=0
for arg in "$@"; do
  case "$arg" in
    --dry-run)   DRY_RUN=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help)   sed -n '2,10p' "$0" | sed 's/^# \?//'; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

say() { printf '%s\n' "$*"; }
run() { if [ "$DRY_RUN" = 1 ]; then say "  would: $*"; else "$@"; fi; }

if [ "$UNINSTALL" = 1 ]; then
  say "Removing ak0f workflow from $CLAUDE_DIR"
  run rm -rf "$CLAUDE_DIR/skills/ak0f" "$CLAUDE_DIR/skills/ak0f-orchestrator"
  run rm -f "$CLAUDE_DIR"/agents/ak0f-*.md
  for f in "$SRC"/commands/*.md; do
    run rm -f "$CLAUDE_DIR/commands/$(basename "$f")"
  done
  say "Done. Backups (if any) are still under $CLAUDE_DIR/.ak0f-backup/"
  exit 0
fi

[ -d "$SRC" ] || { echo "error: $SRC not found — run this from the repo" >&2; exit 1; }

say "Workflow root : $REPO"
say "Installing to : $CLAUDE_DIR"
[ "$DRY_RUN" = 1 ] && say "(dry run — nothing will be written)"
say ""

# Warn about slash commands that would collide with something already installed.
COLLIDE=""
for f in "$SRC"/commands/*.md; do
  t="$CLAUDE_DIR/commands/$(basename "$f")"
  [ -e "$t" ] && COLLIDE="$COLLIDE $(basename "$f" .md)"
done
if [ -n "$COLLIDE" ]; then
  say "Note: these slash commands already exist and will be backed up, then replaced:"
  say " $COLLIDE"
  say ""
fi

install_file() {
  local src="$1" dest="$2"
  if [ -e "$dest" ]; then
    run mkdir -p "$(dirname "$BACKUP/${dest#$CLAUDE_DIR/}")"
    run cp "$dest" "$BACKUP/${dest#$CLAUDE_DIR/}"
  fi
  run mkdir -p "$(dirname "$dest")"
  if [ "$DRY_RUN" = 1 ]; then
    say "  would: write $dest"
  else
    # Substitute the workflow root so every standards/ path resolves absolutely.
    sed "s|<WORKFLOW_ROOT>|$REPO|g" "$src" > "$dest"
  fi
}

n=0
while IFS= read -r src; do
  rel="${src#$SRC/}"
  install_file "$src" "$CLAUDE_DIR/$rel"
  n=$((n + 1))
done < <(find "$SRC" -type f -name '*.md' | sort)

say ""
say "Installed $n files."
[ "$DRY_RUN" = 1 ] || { [ -d "$BACKUP" ] && say "Replaced files backed up to: $BACKUP"; }
say ""
say "Next:"
say "  1. Open a new Claude Code session and run /resume or /just-build to check it loaded."
say "  2. Fill in the placeholders listed in README.md (<CLIENTS_DIR>, <STUDIO_NAME>, ...)."
say "  3. If you don't do outbound pitching, delete ~/.claude/commands/mockup.md."
