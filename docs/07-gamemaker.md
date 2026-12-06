# 07. GameMaker over MCP

Good news: GameMaker now has an official MCP.
**gm-cli** by YoYoGames (Opera), Apache 2.0, the `@gamemaker/gm-cli` package.
Built-in MCP mode **ResourceTool**, **stdio** transport (no network port).
Repository: https://github.com/YoYoGames/gm-cli

## Connection (official path)

1. In your GameMaker project folder (where the `.yyp` lives) check the bridge:
   ```bash
   npx @gamemaker/gm-cli@latest init
   ```
   `init` generates an AGENTS.md + an MCP config for the client.
   Or compile/run the project from a terminal without the IDE:
   ```bash
   npx @gamemaker/gm-cli@latest compile --errors-only
   npx @gamemaker/gm-cli@latest run --errors-only
   ```
2. The kit config's `gamemaker` server is a stub — **add your `.yyp` path**:
   ```jsonc
   "gamemaker": {
     "type": "local",
     "command": ["npx", "-y", "@gamemaker/gm-cli@latest", "resourcetool", "mcp", "--project", "C:/Games/MyGame/MyGame.yyp"],
     "disabled": false
   }
   ```
   (on macOS/Linux use a normal POSIX path starting with `/`).
3. Remove `disabled`, restart OpenCode, verify: `/mcps` → gamemaker connected.

## Working rules with gm-cli

- **Never hand-edit `.yy` / `.yyp`** — only through the ResourceTool MCP:
  the IDE and toolchain store resources in these files; manual edits break the project.
- **`.gml` code** — with OpenCode's normal file tools (the kit's GML agents:
  `gamemaker-gml-specialist` and colleagues).
- The IDE does **not auto-sync** with MCP edits — reopen the project/resource
  in the IDE to see changes.
- Known breakage: ResourceTool may rewrite a `.yy` extension to
  `"$GMExtension":"v1"`, breaking the project in IDE LTS 2026.0. Fix by pinning
  the toolchain version to your IDE:
  `gm-cli resourcetool mcp --resource-tool-version=2026.0.17`

## Community alternatives (file-based, stdio, no port)

| Server | What it offers |
|---|---|
| `yearningss/gamemaker-mcp` (npm `gamemaker-mcp`, Node 20+) | 165–225 tools: static GML analysis, guard-edits, Igor builds, a test runner; CLI `install/doctor/connect` |
| `Ampersand-Game-Studios/gms-mcp` (Python 3.11+, `pipx install gms-mcp`) | Assets/navigation/diagnostics/Igor + an optional TCP bridge to the running game (commands + logs), safe/standard/full profiles |

Links: https://github.com/yearningss/gamemaker-mcp ·
https://github.com/Ampersand-Game-Studios/gms-mcp

## Limitations

No GameMaker MCP (official included) provides human-style input simulation or
gameplay screenshots like the UE/Roblox editors. The closest: the yearningss test
runner and the gms-mcp TCP bridge to a running game. Compilation and runs go
through Igor (gm-cli `compile`/`run` above).
Commit to Git before agent work — resource edits are fast and massive.
