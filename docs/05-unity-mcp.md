# 05. Unity over MCP

The recommended path is the free **MCP for Unity** package (CoplayDev, MIT).
Current documentation: https://coplaydev.github.io/unity-mcp/
Architecture: a Python server (via `uv`) + a Unity package; transport is HTTP
(the default) or stdio.

## Installing the package into your project

Requires Unity 2021.3 LTS+, Python 3.10+ and `uv` (the kit installer sets up
Python and uv on Windows; the package wizard re-checks them anyway).

1. In Unity: **Window → Package Manager** → **+** button → Add package from git URL:
   ```
   https://github.com/CoplayDev/unity-mcp.git?path=/MCPForUnity#main
   ```
   (pin a version by replacing `#main` with a tag, e.g. `#v10.0.0`; alternatives —
   the Asset Store, or OpenUPM: `openupm add com.coplaydev.unity-mcp`.)
2. After import a wizard opens (or manually: **Window → MCP for Unity**).
   Get the Python/uv checks to green.
3. Pick OpenCode (if listed) or **Configure All Detected Clients** /
   **Configure Selected**. Status **Connected** = done.

## Config for OpenCode

The package supports HTTP (by default `http://127.0.0.1:8080/mcp`) — exactly what
the kit's `config/opencode.example.jsonc` declares as the `unity` server.
If the package's auto-configuration didn't see OpenCode, enable the `unity`
server by hand (remove `disabled`) and restart OpenCode. Verify with `/mcps`.

Fallback stdio variant (no HTTP, single client):
```jsonc
"unity": {
  "type": "local",
  "command": ["uvx", "--from", "mcpforunityserver", "mcp-for-unity", "--transport", "stdio"],
  "disabled": false
}
```
On Windows `uvx` may live at a long WinGet Links path
(`%LOCALAPPDATA%\Microsoft\WinGet\Links\uvx.exe`) — then point `command` at the
full path to `uvx.exe`.

## Verification

Ask the agent: "Create a red, a blue and a yellow cube in the current scene" —
the cubes should appear in the open Unity editor.

## Gotchas

- **Port 8080 is not a constant**: it can be taken (e.g. by Tailscale).
  Then change the port in the MCP for Unity settings to 8090, re-run Configure,
  and update the URL in the kit config to match.
- On Windows `localhost` sometimes resolves to IPv6 `::1` — the kit deliberately
  uses `127.0.0.1`; don't change it to localhost without a reason.
- HTTP transport is better for several clients; stdio is simpler but single-client.
- With the editor closed the server may start but expose no editor tools — that's normal.
- The built-in MCP of the old Unity AI Assistant package can conflict —
  if you hit problems, disable it in favour of MCP for Unity.
