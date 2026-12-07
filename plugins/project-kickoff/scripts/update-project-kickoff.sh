#!/bin/bash
# update-project-kickoff.sh
#
# Installs the newest project-kickoff-claude-code*.zip from ~/Downloads into
# ~/.claude/skills/project-kickoff, keeping a timestamped backup of whatever
# was installed before. Nothing is deleted except its own scratch folder.
#
# Usage:  bash ~/Downloads/update-project-kickoff.sh             install / update
#         bash ~/Downloads/update-project-kickoff.sh --status    show versions, change nothing
#         bash ~/Downloads/update-project-kickoff.sh --force     install even if it looks old or the same
#
# It refuses, before touching anything, to install a zip that is unversioned
# (an older build), the same version, or older than what's installed.

set -euo pipefail

SKILLS_DIR="$HOME/.claude/skills"
BACKUP_DIR="$HOME/.claude/backups"   # outside skills/ on purpose: a backup inside it would load as a second skill
TARGET="$SKILLS_DIR/project-kickoff"

say()  { printf '%s\n' "$*"; }
ok()   { printf '  ✓ %s\n' "$*"; }
warn() { printf '  ! %s\n' "$*"; }
step() { printf '\n→ %s\n' "$*"; }
fail() { printf '\n  ✗ %s\n' "$*" >&2; exit 1; }

FORCE=0; MODE=install
for arg in "$@"; do
  case "$arg" in
    --status) MODE=status ;;
    --force)  FORCE=1 ;;
    -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
    *) fail "Unknown option: $arg (try --help)" ;;
  esac
done

dir_version() { if [ -f "$1/VERSION" ]; then tr -d '[:space:]' < "$1/VERSION"; else echo "unversioned"; fi; }
zip_version() { local v; v=$(unzip -p "$1" project-kickoff/VERSION 2>/dev/null | tr -d '[:space:]' || true); if [ -n "$v" ]; then echo "$v"; else echo "unversioned"; fi; }
newest_zip()  { ls -t "$HOME"/Downloads/project-kickoff-claude-code*.zip 2>/dev/null | head -n 1 || true; }
valid_ver()   { [[ "$1" =~ ^[0-9]+(\.[0-9]+){0,2}$ ]]; }
# prints 1 if $1 > $2, -1 if $1 < $2, 0 if equal (numeric dotted versions)
ver_cmp() {
  local IFS=.; local -a A=($1) B=($2); local i x y
  for i in 0 1 2; do
    x=${A[$i]:-0}; y=${B[$i]:-0}
    if (( x > y )); then echo 1; return; fi
    if (( x < y )); then echo -1; return; fi
  done
  echo 0
}
# Copies synced from your claude.ai account land in ~/.claude/skills/synced/ and are NOT updated by this script.
report_synced() {
  local d found=0
  for d in "$SKILLS_DIR"/synced/*/project-kickoff; do
    [ -d "$d" ] || continue
    found=1
    warn "Synced copy (from your claude.ai account): version $(dir_version "$d")"
    say "      $d"
  done
  if [ "$found" -eq 1 ]; then
    say "      This script doesn't change it. Claude Code can see both copies, so update or remove"
    say "      the skill in your claude.ai skills settings too, or you'll have two versions installed."
  fi
}

if [ "$MODE" = "status" ]; then
  say ""
  if [ -d "$TARGET" ]; then INSTALLED=$(dir_version "$TARGET"); say "Installed:  $INSTALLED"; else INSTALLED=""; say "Installed:  not installed"; fi
  ZIP=$(newest_zip)
  if [ -n "$ZIP" ]; then
    ZV=$(zip_version "$ZIP")
    say "Download:   $ZV   ($ZIP)"
    say ""
    if [ "$ZV" = "unversioned" ]; then
      say "That download has no version number, so it's an older build. Get the newest zip from the chat first."
    elif [ "$INSTALLED" = "$ZV" ]; then
      say "Up to date."
    else
      say "Different from what's installed. Run without --status to install the download."
    fi
  else
    say "Download:   none found in ~/Downloads"
  fi
  say ""
  report_synced
  exit 0
fi

TMPROOT="${TMPDIR:-/tmp}"
TMPROOT="${TMPROOT%/}"
TMP=""
cleanup() {
  # Only ever remove the scratch folder this script created.
  case "$TMP" in
    "$TMPROOT"/kickoff-update.*) rm -rf "$TMP" ;;
  esac
}
trap cleanup EXIT

step "Finding the newest download"
ZIP=$(newest_zip)
[ -n "$ZIP" ] || fail "No project-kickoff-claude-code*.zip in ~/Downloads. Download it first, then run this again."
ok "Using: $ZIP"

step "Unpacking to a scratch folder"
TMP=$(mktemp -d "$TMPROOT/kickoff-update.XXXXXX")
unzip -q "$ZIP" -d "$TMP" || fail "Couldn't unzip that file. Is the download complete?"
SRC="$TMP/project-kickoff"
[ -f "$SRC/SKILL.md" ] || fail "That zip has no project-kickoff/SKILL.md. Wrong file? (The claude.ai version is project-kickoff-web and isn't for this.)"
grep -q '^name: project-kickoff' "$SRC/SKILL.md" || fail "SKILL.md in that zip isn't the project-kickoff skill."
NEW_V=$(dir_version "$SRC")
valid_ver "$NEW_V" || NEW_V="unversioned"
TEMPLATES=$(ls "$SRC"/references/claude-skills/*.md 2>/dev/null | wc -l | tr -d ' ')
ok "This zip: version $NEW_V, $TEMPLATES skill templates"

OLD_V="none"
if [ -d "$TARGET" ]; then OLD_V=$(dir_version "$TARGET"); fi
ok "Currently installed: $OLD_V"

step "Checking this is actually an update"
if [ "$FORCE" -ne 1 ]; then
  if [ "$NEW_V" = "unversioned" ]; then
    fail "That zip has no version number, so it's an older build (very likely a stale download). Nothing was changed.
     Download the newest zip from the chat (its name ends in a version, like project-kickoff-claude-code-0.2.0.zip),
     delete the old zip from ~/Downloads, and run this again. To install it anyway, add --force."
  fi
  if valid_ver "$OLD_V"; then
    C=$(ver_cmp "$NEW_V" "$OLD_V")
    if [ "$C" = "0" ]; then ok "Already on $OLD_V. Nothing to do."; say ""; report_synced; exit 0; fi
    if [ "$C" = "-1" ]; then
      fail "That zip ($NEW_V) is older than what's installed ($OLD_V). Nothing was changed. To install it anyway, add --force."
    fi
  fi
fi
ok "OK to install $NEW_V over $OLD_V"

step "Backing up the current install"
mkdir -p "$SKILLS_DIR" "$BACKUP_DIR"
BK=""
if [ -d "$TARGET" ]; then
  BK="$BACKUP_DIR/project-kickoff-$OLD_V-$(date +%Y%m%d-%H%M%S)"
  mv "$TARGET" "$BK"
  ok "Old version ($OLD_V) saved at $BK"
else
  ok "Nothing installed yet (first install)"
fi

step "Installing the new version"
mv "$SRC" "$TARGET"
ok "Installed at $TARGET"

step "Checking the result"
[ -f "$TARGET/SKILL.md" ]    && ok "SKILL.md"    || fail "SKILL.md is missing after install"
[ -f "$TARGET/OVERVIEW.md" ] && ok "OVERVIEW.md" || fail "OVERVIEW.md is missing after install"
[ -d "$TARGET/references" ]  && ok "references/" || fail "references/ is missing after install"
COUNT=$(ls "$TARGET"/references/claude-skills/*.md 2>/dev/null | wc -l | tr -d ' ')
ok "$COUNT skill templates found"
if [ -e "$TARGET/references/claude-skills/ship.md" ]; then
  warn "ship.md is present, which means this still looks like an older version of the skill"
fi
[ "$(dir_version "$TARGET")" = "$NEW_V" ] && ok "Installed version reads $NEW_V" || fail "Installed version doesn't match the download"

say ""
say "Done:  $OLD_V  →  $NEW_V"
say ""
report_synced
say ""
say "Two manual steps left:"
say "  1. Quit and reopen VS Code (or Cmd+Shift+P, then \"Developer: Reload Window\")."
say "  2. Ask Claude: \"Read the VERSION file in the project-kickoff skill and tell me the number.\""
if [ -n "$BK" ]; then
  say ""
  say "To roll back:  rm -rf \"$TARGET\" && mv \"$BK\" \"$TARGET\""
fi
say "What changed: $TARGET/CHANGELOG.md"
say "Old backups live in $BACKUP_DIR and are safe to delete once you're happy."
