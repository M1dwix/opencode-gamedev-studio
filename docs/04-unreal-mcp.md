# 04. Unreal Engine over MCP

Two working paths — pick yours by engine version.
Official Epic documentation:
https://dev.epicgames.com/documentation/en-us/unreal-engine/unreal-mcp-in-unreal-editor

## Path A. Built-in Unreal MCP (UE 5.9+, experimental at Epic)

1. **Edit → Plugins**: enable **Unreal MCP** and **All Toolsets**
   (the Toolset Registry plugin comes along automatically). Restart the editor.
2. **Edit → Editor Preferences → Agentic Workflows → Model Context Protocol**:
   make sure **Auto Start Server** is on. The server listens on
   `http://127.0.0.1:8000/mcp` (port 8000 and the `/mcp` path can be changed there).
3. The kit config already describes the `unreal` server with this URL — remove
   `disabled` (the installer does it for you based on your engine choice).
4. Optionally, Epic can **Generate Client Config**
   (Editor Preferences → MCP → MCP Client → Generate Client Config) — not required
   for this kit; step 3 is enough.
5. Restart OpenCode, check `/mcps`, then ask the agent:
   "Place three cubes and a point light above them, take a screenshot."

Manual server control from the editor console:
`ModelContextProtocol.StartServer 8000` / `ModelContextProtocol.StopServer` /
`ModelContextProtocol.RefreshTools`. For commandlet autostart you need the
`-ModelContextProtocolStartServer` flag.

> Important: transport is Streamable HTTP on loopback **without authentication** —
> never expose the port externally. Tool calls run one at a time on the game
> thread — don't fire parallel request storms (rule R2).
> This is an experimental Epic feature: copy the project before release edits.

## Path B. Community UE-MCP (UE 5.4–5.8)

A third-party community bridge (the ue-mcp project, MIT): a TypeScript MCP server
(stdio) + a C++ bridge plugin inside the editor.

1. In your Unreal project folder run (needs Node.js 20+):
   ```bash
   npx ue-mcp init
   ```
   It interactively finds the `.uproject`, deploys the bridge plugin, enables the
   required UE plugins and writes the client config.
2. Open the project in the editor **once** and restart it after init — so the
   bridge plugin compiles and loads.
3. In the OpenCode config, instead of the built-in `unreal` add a local server:
   ```jsonc
   "ue-mcp": {
     "type": "local",
     "command": ["npx", "ue-mcp", "C:/Games/MyGame/MyGame.uproject"],
     "disabled": false
   }
   ```
   Use your exact `.uproject` path. Verify via the agent:
   `project(action="get_status")`, then `level(action="get_outliner")`.
4. Update the bridge: `npx ue-mcp update`.

Details: https://github.com/elliotttate/ue-mcp and https://ue-mcp.com/docs.
Different UE-MCP projects have different commands/ports — there is no single
button; follow your bridge's README.

## General

- Unreal MCP works only while the editor is open.
- Port 8000 may be busy — Epic lets you change the port in the MCP settings;
  then update the URL in the kit config to match.
- Verify Blueprint/material edits with screenshots and the Output Log.
- Debug without the agent: `npx @modelcontextprotocol/inspector` →
  `http://127.0.0.1:8000/mcp` (Transport: Streamable HTTP).
