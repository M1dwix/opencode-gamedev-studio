# 10. Troubleshooting: when something doesn't work

## First — the kit's diagnostics

```powershell
# Windows
powershell -ExecutionPolicy Bypass -File .\check.ps1
```
```bash
# macOS/Linux
bash ./check.sh
```
It shows: program versions, whether config/agents/skills exist, whether a key is
set, and whether the MCP ports are listening (8000 Unreal, 8080 Unity, 6550 Godot).

## OpenCode won't start / "command not found"

- Open a **new** terminal (PATH refreshes only in new windows).
- Windows — check the npm package landed: `npm list -g --depth=0`.
  Didn't help — reinstall: `npm install -g @opencode/cli`.
- Logs: `~/.local/share/opencode/log/opencode.log`. Hung service: `opencode service restart`.
- Quick isolation test without the shared service: `opencode --standalone`.

## `/mcps` shows disconnected

Universal checklist for every engine:
1. The engine is **open**, with exactly the project you need.
2. In the OpenCode config **only your** server is enabled (`disabled: false`),
   the rest stay `true`. After editing the config, OpenCode reloads it (`/reload`).
3. Restart **both**: the editor and OpenCode.
4. Config format — v2 (`mcp.servers`). OpenCode v1 can't see our servers —
   upgrade to v2 (docs/01).

Per engine:
- **Roblox:** Studio updated; Assistant → Manage MCP Servers → Enable is on;
  `%LOCALAPPDATA%\Roblox\mcp.bat` exists (Windows). Roblox has no port — it's stdio.
- **Unreal:** Unreal MCP + All Toolsets plugins enabled, editor restarted after
  enabling; Auto Start Server on; port 8000 free (or the config URL matches your port).
- **Unity:** status **Connected** in the MCP for Unity window; port 8080 free
  (alternative 8090 — docs/05); the right project is selected (several Unity
  editors open — instance selection matters).
- **Godot:** plugin Active, Output shows `[MCPServer] listening...`;
  Node ≥ 22; OpenCode launched from the Godot project root; on Windows a
  `spawn npx` error is fixed with the `cmd /c` wrapper (docs/06).
- **GameMaker:** your **`.yyp` path** is in the command; `.yy/.yyp` were never
  hand-edited (docs/07).

## Port busy (8000 / 8080)

- Who listens (Windows): `netstat -ano | findstr :8000` → PID → `tasklist | findstr <PID>`.
- Who listens (Linux/macOS): `lsof -i :8000` or `ss -ltnp | grep 8000`.
- Either close the other program, or change the port in the engine's MCP settings
  **and** in `opencode.jsonc` to the same value. The two places must agree.

## Model not responding / OpenRouter free limits

- A rate-limit message is the free tier's limit (~50/day): wait, switch model
  (`/models`), use another free model, or go local with Ollama (docs/02).
- Key not picked up: open a new terminal after `setx`/exporting the variable,
  or reconnect via `/connect`; check availability with `opencode auth list`.
- Picking a model: `/models` inside OpenCode; the kit default is
  `openrouter/openrouter/free` (a router over the currently available free models).

## Ollama "forgets" the start of a long chat/project

- Raise the context and restart the Ollama server:
  `OLLAMA_CONTEXT_LENGTH=32768` variable (docs/02), then a new terminal.
- Confirm the model is really downloaded: `ollama list`.
- A 7B local model may lack "memory" for big projects — take 14b/32b or the cloud.

## Agents/skills not visible

- Check the path: `~/.config/opencode/agents/*.md` (not the project folder!) —
  the installer puts them globally so they work everywhere.
- An agent file needs frontmatter with `description` (and usually
  `mode: subagent`; `game-lead` is `mode: primary`).
- The kit deliberately strips `model:` from agent files — all agents inherit your
  model. If you added your own `model:`, check the `provider/model` format.
- Skills: a folder `~/.config/opencode/skills/<name>/SKILL.md` with `name` and `description`.
- After edits — `/reload` or restart OpenCode.

## npx/MCP bridges run an old version or won't start

- Godot: `npm i -g @npgamedev/godot-mcp-server@latest` (npx caches versions).
- GameMaker/ue-mcp: update via their init/update commands (docs/04, docs/07).
- Windows launching `npx` from OpenCode may need the wrapper: `["cmd.exe","/c","npx",...]`.

## Still stuck — where to look

1. OpenCode log: `~/.local/share/opencode/log/opencode.log` (search MCP/provider errors).
2. Engine log: Roblox Output / Unreal Output Log / Godot Output / Unity Console.
3. Rule R3: log → cause in one sentence → fix → re-verify the same way.
4. Your MCP server's own docs (links in docs/03–07) — community commands/ports differ.
