#!/usr/bin/env bash
# OpenCode GameDev Studio — diagnostics (macOS/Linux)
CFG_DIR="$HOME/.config/opencode"
echo "=== OpenCode GameDev Studio check ==="
for c in opencode node npm git python3 uv ollama; do
  if command -v "$c" >/dev/null; then echo "  [OK] $c $("$c" --version 2>/dev/null | head -1)"; else echo "  [NO] $c"; fi
done
echo "Config and agents ($CFG_DIR):"
[ -f "$CFG_DIR/opencode.jsonc" ] && echo "  [OK] opencode.jsonc" || echo "  [--] opencode.jsonc not found"
[ -d "$CFG_DIR/agents" ] && echo "  [OK] agents: $(ls "$CFG_DIR"/agents/*.md 2>/dev/null | wc -l)" || echo "  [NO] no agents folder — run install.sh"
[ -d "$CFG_DIR/skills" ] && echo "  [OK] skills: $(find "$CFG_DIR/skills" -name SKILL.md 2>/dev/null | wc -l)"
echo "OpenRouter key:"
[ -n "${OPENROUTER_API_KEY:-}" ] && echo "  [OK] set (value hidden)" || echo "  [--] not set: inside OpenCode /connect -> OpenRouter (docs/02)"
echo "MCP ports (engine open?):"
for p in 8000 8080 6550; do
  if (command -v nc >/dev/null && nc -z 127.0.0.1 "$p" 2>/dev/null) || (command -v ss >/dev/null && ss -ltn 2>/dev/null | grep -q ":$p "); then
    echo "  [OK] port $p is listening"
  else echo "  [--] port $p is not listening (normal with the engine closed)"; fi
done
echo "Inside OpenCode check: /mcps"
