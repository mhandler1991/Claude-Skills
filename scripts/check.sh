#!/usr/bin/env bash
# Pre-publish checks for every plugin in plugins/. Run before each commit; CI runs it too.
# Usage: bash scripts/check.sh [--no-cli]     (--no-cli skips the `claude plugin validate` steps)
set -uo pipefail
cd "$(dirname "$0")/.."
FAIL=0; NOCLI=0; [ "${1:-}" = "--no-cli" ] && NOCLI=1
ok()  { printf '  ✓ %s\n' "$*"; }
BADN=0
bad() { printf '  ✗ %s\n' "$*"; FAIL=1; BADN=$((BADN+1)); }
fm()  { awk -v k="$2" '/^---$/{c++; next} c==1 && $0 ~ "^"k":"{sub("^"k":[[:space:]]*",""); print; exit}' "$1"; }
jget(){ sed -n "s/.*\"$2\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" "$1" | head -1; }

echo "Marketplace"
M=.claude-plugin/marketplace.json
[ -f $M ] && ok "$M exists" || bad "$M missing"
grep -q '"version"' $M && bad "marketplace.json must not set a version (plugin.json is the only place)" || ok "no version in marketplace.json"

echo; echo "Allowlist (scripts/public-plugins.txt)"
AL=scripts/public-plugins.txt; BAD0=$BADN
if [ ! -f "$AL" ]; then
  bad "$AL missing (it lists the only plugins allowed in this public repo)"
else
  ALLOWED=$(grep -vE '^[[:space:]]*(#|$)' "$AL" | tr -d '\r' | sed 's/[[:space:]]*$//')
  [ -n "$ALLOWED" ] && ok "allowlist has $(printf '%s\n' "$ALLOWED" | wc -l | tr -d ' ') entry/entries" || bad "allowlist is empty"
  # 1. Every folder in plugins/ (including hidden ones and stray files) must be allowlisted.
  for entry in plugins/* plugins/.[!.]*; do
    [ -e "$entry" ] || continue
    N=$(basename "$entry")
    if [ -d "$entry" ] && printf '%s\n' "$ALLOWED" | grep -qxF "$N"; then :; else bad "plugins/$N is not on the allowlist (or is not a folder). Not public? Move it out of this repo folder."; fi
  done
  # 2. Every allowlisted name must exist as a folder.
  for N in $ALLOWED; do [ -d "plugins/$N" ] || bad "allowlisted '$N' has no folder in plugins/"; done
  # 3. marketplace.json entries must be exactly the allowlist (names and sources).
  if [ -f "$M" ] && command -v node >/dev/null 2>&1; then
    LISTED=$(node -e 'const m=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"));for(const p of m.plugins||[])console.log(p.name+"\t"+(typeof p.source==="string"?p.source:JSON.stringify(p.source)))' "$M" 2>&1) \
      || bad "$M is not valid JSON: $LISTED"
    while IFS=$'\t' read -r PN PS; do
      [ -n "$PN" ] || continue
      printf '%s\n' "$ALLOWED" | grep -qxF "$PN" || bad "marketplace.json lists '$PN', which is not on the allowlist"
      [ "$PS" = "./plugins/$PN" ] || bad "marketplace.json entry '$PN' has source '$PS', expected './plugins/$PN'"
    done <<< "$LISTED"
    for N in $ALLOWED; do printf '%s\n' "$LISTED" | cut -f1 | grep -qxF "$N" || bad "allowlisted '$N' is missing from marketplace.json"; done
  elif [ ! -f "$M" ]; then :; else bad "node is required for the marketplace allowlist check"; fi
  [ $BADN -eq $BAD0 ] && ok "plugins/ and marketplace.json match the allowlist"
fi

for dir in plugins/*/; do
  [ -d "$dir" ] || continue
  P=$(basename "$dir"); echo; echo "Plugin: $P"
  PJ="${dir}.claude-plugin/plugin.json"
  [ -f "$PJ" ] || { bad "$PJ missing"; continue; }
  [ "$(jget "$PJ" name)" = "$P" ] && ok "plugin.json name matches folder" || bad "plugin.json name '$(jget "$PJ" name)' differs from folder '$P'"
  VER=$(jget "$PJ" version)
  [[ "$VER" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] && ok "version $VER" || bad "version '$VER' is not MAJOR.MINOR.PATCH"
  grep -q "\"name\": *\"$P\"" $M && ok "listed in marketplace.json" || bad "not listed in marketplace.json"
  [ -f "${dir}README.md" ] && ok "README.md" || bad "${dir}README.md missing"
  for s in "${dir}"skills/*/; do
    [ -d "$s" ] || { bad "no skills/ folder"; break; }
    S=$(basename "$s"); F="${s}SKILL.md"
    [ -f "$F" ] || { bad "$F missing"; continue; }
    [ "$(fm "$F" name)" = "$S" ] && ok "skill $S: name matches folder" || bad "$F: name must be '$S'"
    L=$(awk '/^---$/{c++; next} c==1 && /^description:/{sub(/^description:[[:space:]]*/,""); print length($0); exit}' "$F")
    [ -n "$L" ] && [ "$L" -le 1024 ] && ok "skill $S: description $L chars (claude.ai limit 1024)" || bad "$F: description missing or over 1024 chars (${L:-none})"
  done
  if [ -f "${dir}skills/$P/VERSION" ]; then
    SV=$(tr -d '[:space:]' < "${dir}skills/$P/VERSION")
    [ "$SV" = "$VER" ] && ok "skill VERSION matches plugin.json" || bad "skill VERSION is '$SV', plugin.json is '$VER'"
  fi
  CL="${dir}skills/$P/CHANGELOG.md"
  if [ -f "$CL" ]; then
    TOP=$(grep -m1 '^## ' "$CL")
    case "$TOP" in "## $VER"*) ok "CHANGELOG top entry is $VER";; *) bad "CHANGELOG top entry is '$TOP', expected '## $VER...'";; esac
  fi
  if [ -f "${dir}claude-ai/SKILL.md" ]; then
    [ "$(fm "${dir}claude-ai/SKILL.md" name)" = "$P-web" ] && ok "claude.ai variant name" || bad "claude-ai/SKILL.md name must be $P-web"
  fi
  if [ "$P" = "project-kickoff" ]; then
    N=$(ls "${dir}skills/$P/references/claude-skills/"*.md 2>/dev/null | wc -l | tr -d ' ')
    [ "$N" = "7" ] && ok "7 skill templates" || bad "expected 7 skill templates, found $N"
    [ -e "${dir}skills/$P/references/claude-skills/ship.md" ] && bad "ship.md is back (removed in 0.2.0)"
  fi
done

echo; echo "Nothing private"
PAT='/Users/|/home/[a-z]|ghp_[A-Za-z0-9]{20,}|github_pat_|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{12,}|BEGIN [A-Z ]*PRIVATE KEY'
HITS=$(grep -rnE "$PAT" . --exclude-dir=.git --exclude-dir=dist --exclude=check.sh | head -5)
[ -z "$HITS" ] && ok "no paths, tokens or keys" || { bad "possible private data:"; echo "$HITS"; }
JUNK=$(find . -name .DS_Store -not -path './.git/*' | head -3)
[ -z "$JUNK" ] && ok "no .DS_Store" || bad ".DS_Store present: $JUNK"
if [ -f scripts/denylist.local.txt ]; then
  H=$(grep -rniF -f scripts/denylist.local.txt . --exclude-dir=.git --exclude-dir=dist --exclude=denylist.local.txt | head -5)
  [ -z "$H" ] && ok "local denylist clean" || { bad "local denylist hit:"; echo "$H"; }
else
  ok "no local denylist (optional: scripts/denylist.local.txt, one word per line, gitignored)"
fi
PH=$(grep -rn -e OWNER -e REPO_NAME README.md LICENSE .claude-plugin plugins/*/.claude-plugin plugins/*/README.md 2>/dev/null | head -3)
[ -z "$PH" ] && ok "placeholders filled in" || { bad "placeholders left (fill OWNER_NAME, OWNER_LC, REPO_NAME, OWNER by hand):"; echo "$PH"; }

if [ $NOCLI -eq 0 ]; then
  echo; echo "Claude Code validation"
  if command -v claude >/dev/null 2>&1; then
    run() { claude plugin validate "$1" --strict >/tmp/kit-validate.out 2>&1 && ok "$1" || { bad "claude plugin validate $1 failed:"; sed 's/^/      /' /tmp/kit-validate.out; }; }
    run .
    for dir in plugins/*/; do run "${dir%/}"; run "${dir}skills"; done
  else
    ok "claude CLI not found, skipped (CI runs it)"
  fi
fi
echo
[ $FAIL -eq 0 ] && echo "All checks passed." || { echo "Checks FAILED."; exit 1; }
