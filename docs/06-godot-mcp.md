# 06. Godot over MCP

Godot has no single official MCP — you use a project plugin + a bridge server.
The kit's recommended variant is **Godot MCP Toolkit** +
the `@npgamedev/godot-mcp-server` npm bridge (Godot 4.2+, **Node.js 22+**).
Repository: https://github.com/NPGameDev/godot-mcp-toolkit

Architecture: the plugin in the editor opens a WebSocket; the bridge (launched by
the MCP client = OpenCode) connects to it. There are two channels: the editor
and the live game (playtest).

## Setup

1. Check Node: `node --version` must be 22+.
2. Install the **Godot MCP Toolkit** plugin into your project:
   - Godot 4.7: the editor's **Asset Store** tab → search "Godot MCP Toolkit" → Download/Install.
   - Godot 4.2–4.6: download the zip from the plugin page and unpack into `addons/`
     (or import via AssetLib → Import…).
3. Enable it: **Project → Project Settings → Plugins → Godot MCP Toolkit → Active**.
   The Output should show `[MCPServer] listening on 127.0.0.1:6550`.
4. Generate the client config: **Project → Tools → MCP Toolkit → Write .mcp.json**
   (or use the manual variant below).
5. Launch OpenCode **from the root of the Godot project**.

## Config for OpenCode (already in the kit)

The `godot` server in `config/opencode.example.jsonc`:
```
npx -y @npgamedev/godot-mcp-server
```
Remove its `disabled`. Ports: editor — **6550** (scan range 6550–6560),
live game (runtime/playtest) — **6570** (scan range 6570–6585). You don't need to
pin a port by hand — the bridge discovers the project via a shared registry.

## Verification

Restart OpenCode, `/mcps` — godot connected. First task:
"Check the project's scripts and run the main scene, show me the errors."

## Alternatives (if the Toolkit doesn't fit)

- **Coding-Solo/godot-mcp** (`npx @coding-solo/godot-mcp`) — a simple file bridge:
  works headless with the editor closed (run the project, read debug output,
  scenes/nodes), Node 18+, but **no screenshots or input simulation**.
  https://github.com/Coding-Solo/godot-mcp
- **hi-godot/godot-ai** — plugin + Python server (needs `uv`, Godot 4.7+):
  https://github.com/hi-godot/godot-ai
- **OREBRON/godot-mcp** — ready binaries, no Node/Python needed.

## Gotchas

- Node < 22 — the Toolkit bridge won't start.
- Windows: a `spawn npx ENOENT` error is fixed with the `cmd /c` wrapper:
  ```jsonc
  "command": ["cmd.exe", "/c", "npx", "-y", "@npgamedev/godot-mcp-server"]
  ```
- `npx` may cache an old bridge version — install it globally:
  `npm i -g @npgamedev/godot-mcp-server@latest`.
- Don't pin the port on only one side (editor/bridge) — a classic "won't connect" cause.

## Safety (important for any Godot MCP)

Some Godot MCP servers can execute GDScript/C# code. Don't open untrusted
projects through the agent, and commit to Git before the agent works.
