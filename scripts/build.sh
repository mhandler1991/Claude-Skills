#!/usr/bin/env bash
# Builds downloadable packages for one plugin into dist/.   Usage: bash scripts/build.sh <plugin-name>
#   dist/<plugin>-claude-code-<ver>.zip   the skill folder (also what update-<plugin>.sh installs)
#   dist/<plugin>-web-<ver>.zip/.skill    claude.ai package, only if plugins/<plugin>/claude-ai/SKILL.md exists
#   dist/update-<plugin>.sh               installer, only if plugins/<plugin>/scripts/ has one
#   dist/SHA256SUMS
set -euo pipefail
P="${1:?Usage: bash scripts/build.sh <plugin-name>}"
cd "$(dirname "$0")/.."; ROOT="$PWD"; D="plugins/$P"
[ -d "$D/skills/$P" ] || { echo "No skill folder at $D/skills/$P" >&2; exit 1; }
VER=$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$D/.claude-plugin/plugin.json" | head -1)
rm -rf dist; mkdir -p dist
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

mkdir "$TMP/cc"; cp -R "$D/skills/$P" "$TMP/cc/$P"
find "$TMP" -name .DS_Store -delete
(cd "$TMP/cc" && zip -qr -X "$ROOT/dist/$P-claude-code-$VER.zip" "$P")

if [ -f "$D/claude-ai/SKILL.md" ]; then
  mkdir "$TMP/web"; cp -R "$D/skills/$P" "$TMP/web/$P-web"
  cp "$D/claude-ai/SKILL.md" "$TMP/web/$P-web/SKILL.md"
  (cd "$TMP/web" && zip -qr -X "$ROOT/dist/$P-web-$VER.zip" "$P-web")
  cp "dist/$P-web-$VER.zip" "dist/$P-web-$VER.skill"
fi
for u in "$D"/scripts/update-*.sh; do [ -f "$u" ] && cp "$u" dist/; done

cd dist
if command -v sha256sum >/dev/null 2>&1; then sha256sum * > SHA256SUMS; else shasum -a 256 * > SHA256SUMS; fi
echo "Built $P $VER:"; ls -1
