# 03. Roblox Studio over MCP

The easiest path: current Roblox Studio already ships a built-in MCP server.
No separate plugin needed. Transport is **stdio** — there is no network port.
Official Roblox docs: https://create.roblox.com/docs/studio/mcp

## Enabling it in Studio

1. Update Roblox Studio to the latest version.
2. Open your place.
3. Open **Assistant** (right panel) → **…** → **Manage MCP Servers**.
4. Enable **Studio as MCP server**. A green indicator and a connected-clients
   counter appear once OpenCode connects.

Newer Studio also offers **Assistant Settings → MCP Servers → Quick connect** —
a list of supported clients (Codex, Claude, Cursor, …). If OpenCode isn't there,
use the manual path below.

## Config for OpenCode (already in the kit)

In `config/opencode.example.jsonc` the `roblox-studio` server is defined for Windows:
```
cmd.exe /c %LOCALAPPDATA%\Roblox\mcp.bat
```
On macOS instead:
```
/Applications/RobloxStudio.app/Contents/MacOS/StudioMCP
```
The installer enables the server for you based on your engine choice (it removes
`disabled: true`). If you do it by hand — remove `disabled` (or set it to `false`)
only on roblox-studio.

## Verification

1. Fully restart OpenCode (Studio must be open with MCP enabled).
2. In OpenCode: `/mcps` — Roblox Studio should be **connected**, and Studio shows
   the green indicator.
3. Ask the agent: "List the open Studio windows and the name of the open place"
   (with several windows the agent uses `studio_id`).

## Tips and safety

- An MCP client can **read and modify** the open place. Before large edits, save a
  copy of the place or make a Git commit (if your project uses Rojo/Git).
- `save_place` from the agent saves like a normal Save but does **not publish**;
  if the place was never saved manually, save it yourself once first.
- If tools aren't visible: restart both Studio and OpenCode; check that `mcp.bat`
  exists (Studio provides it on update), and that the config has no syntax errors
  (commas/braces).
- With several Studio windows open the agent asks for `studio_id`; don't poke two
  different engines at once (rule R2 in templates/AGENTS.md).
