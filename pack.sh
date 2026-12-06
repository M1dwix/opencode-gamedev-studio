#!/usr/bin/env bash
# OpenCode GameDev Studio — build a clean ZIP for GitHub (macOS/Linux)
set -euo pipefail
KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NAME="$(basename "$KIT_ROOT")"
ZIP="$(dirname "$KIT_ROOT")/$NAME.zip"
echo "=== Checking for secrets and personal paths ==="
BAD=0
if grep -RInE --exclude=pack.sh --exclude-dir=.git -e 'sk-or-[A-Za-z0-9_-]{20,}' -e '/Users/[A-Za-z]+/' "$KIT_ROOT" 2>/dev/null | head -5; then :; fi
if grep -RIlE --exclude=pack.sh --exclude-dir=.git -e 'sk-or-[A-Za-z0-9_-]{20,}' -e '/Users/[A-Za-z]+/' "$KIT_ROOT" 2>/dev/null | grep -q .; then BAD=1; fi
[ -n "$(find "$KIT_ROOT" -name .env -print -quit)" ] && { echo "FOUND a .env file!"; BAD=1; }
[ "$BAD" = 1 ] && { echo "BUILD STOPPED: remove the secrets above."; exit 1; }
echo "  clean."
rm -f "$ZIP"
(cd "$(dirname "$KIT_ROOT")" && zip -qr "$NAME.zip" "$NAME" -x "*/.git/*" "*/node_modules/*" "*.bak-*" "*.zip")
echo "Done: $ZIP"
echo "Upload the ZIP as a release: GitHub Releases -> Create a new release. Workflow: docs/11-github.md"
