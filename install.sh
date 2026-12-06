#!/usr/bin/env bash
# OpenCode GameDev Studio — macOS / Linux installer
# Installs OpenCode v2 (official curl installer), copies config, agents and skills
# into ~/.config/opencode with backups of your old files.
set -euo pipefail
KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y-%m-%d-%H%M%S)"
CFG_DIR="$HOME/.config/opencode"

echo "=== OpenCode GameDev Studio — installation ==="
echo "[1/4] Programs:"
command -v node    >/dev/null && echo "  [OK] node $(node --version)"   || echo "  [NO] node — install Node.js 20+: https://nodejs.org (needed for MCP)"
command -v git     >/dev/null && echo "  [OK] git"                        || echo "  [NO] git — https://git-scm.com"
command -v python3 >/dev/null && echo "  [OK] python3"                    || echo "  [NO] python3 — for Unity/Godot MCP: https://python.org"
command -v uv      >/dev/null && echo "  [OK] uv"                         || echo "  [NO] uv — for Unity MCP: curl -LsSf https://astral.sh/uv/install.sh | sh"

echo "[2/4] OpenCode v2:"
if command -v opencode >/dev/null; then
  echo "  already installed: $(opencode --version)"
else
  echo "  Installing with the official opencode.ai/v2/install ..."
  curl -fsSL https://opencode.ai/v2/install | bash || {
    echo "  The curl installer failed — trying npm @opencode/cli"
    command -v npm >/dev/null && npm install -g @opencode/cli || echo "  No npm — install manually: https://opencode.ai (docs/01)"
  }
  export PATH="$HOME/.opencode/bin:$HOME/.bun/bin:$PATH"
fi

echo "[3/4] Config, agents, skills -> $CFG_DIR"
mkdir -p "$CFG_DIR/agents" "$CFG_DIR/skills"
CFG_DST="$CFG_DIR/opencode.jsonc"
if [ -f "$CFG_DST" ]; then
  cp "$CFG_DST" "$CFG_DST.bak-$STAMP"; echo "  backup: opencode.jsonc.bak-$STAMP"
  printf "  You already have a config. Replace it with the kit's? [y/N] "; read -r OW || true
  case "$OW" in y|Y) cp "$KIT_ROOT/config/opencode.example.jsonc" "$CFG_DST"; echo "  config replaced";; *) echo "  Your config was kept — merge the MCP servers from config/opencode.example.jsonc yourself";; esac
else
  cp "$KIT_ROOT/config/opencode.example.jsonc" "$CFG_DST"; echo "  config installed: $CFG_DST"
fi
for f in "$KIT_ROOT"/.opencode/agents/*.md; do
  base="$(basename "$f")"; dest="$CFG_DIR/agents/$base"
  [ -f "$dest" ] && cp "$dest" "$dest.bak-$STAMP"
  cp "$f" "$dest"
done
echo "  agents: $CFG_DIR/agents"
cp -R "$KIT_ROOT"/.opencode/skills/. "$CFG_DIR/skills/" 2>/dev/null || true
echo "  skills: $CFG_DIR/skills"

echo "[4/4] Engine for MCP:"
echo "  1) Roblox (macOS)  2) Unreal  3) Unity  4) Godot  5) GameMaker  6) Skip"
printf "Number (Enter = 6): "; read -r CHOICE || true
NAME=""
case "$CHOICE" in 1) NAME="roblox-studio";; 2) NAME="unreal";; 3) NAME="unity";; 4) NAME="godot";; 5) NAME="gamemaker";; esac
if [ -n "$NAME" ] && [ -f "$CFG_DST" ]; then
  NAME="$NAME" python3 - "$CFG_DST" <<'PY'
import re, os, sys
p = sys.argv[1]; name = os.environ["NAME"]
s = open(p, encoding="utf-8").read()
pat = re.compile(r'("' + re.escape(name) + r'"\s*:\s*\{[^}]*?"disabled"\s*:\s*)true', re.S)
s2, n = pat.subn(r"\1false", s, count=1)
open(p, "w", encoding="utf-8").write(s2)
print(f"  server {name} enabled" if n else f"  server {name} not found in the config — check it yourself")
PY
fi
echo "  Next, per engine: Roblox docs/03, Unreal docs/04, Unity docs/05, Godot docs/06, GameMaker docs/07."

echo "--- Free AI ---"
echo "A) OpenRouter free: a key at https://openrouter.ai -> inside OpenCode /connect"
echo "B) Ollama locally: https://ollama.com, ollama pull qwen2.5-coder:7b (docs/02)"
echo "No key ships with this kit — the free key is yours personally."

echo "Done! Open a new terminal: opencode, then /connect and /mcps inside."
