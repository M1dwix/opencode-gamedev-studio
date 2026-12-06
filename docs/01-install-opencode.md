# 01. Installing OpenCode and every program

The automatic path — `install.bat` / `install.ps1` (Windows) or `install.sh`
(macOS/Linux): it downloads Node.js LTS, Git, Python, uv and OpenCode v2 itself.
This page is the manual variant, and explains what the installer does.

## OpenCode v2 — official ways

Source: https://opencode.ai/docs/ (v2.x branch).

| Platform | Way | Command / link |
|---|---|---|
| macOS / Linux | Official installer | `curl -fsSL https://opencode.ai/v2/install \| bash` |
| macOS / Linux | Homebrew | `brew install anomalyco/tap/opencode-v2` |
| All (needs npm) | npm | `npm install -g @opencode/cli` |
| All (needs Bun) | Bun | `bun install -g --trust @opencode/cli` |
| Windows | Standalone ZIP (no npm) | https://opencode.ai/update/api/latest/cli/opencode/opencode-windows-x64.zip (unzip, put the exe in PATH) |
| All | Desktop app | https://opencode.ai/download |

Notes:
- **winget/choco/scoop are not supported for OpenCode** — on Windows use the npm
  variant (as our installer does) or the standalone ZIP.
- The old npm package `opencode-ai` is the v1 line; for v2 you need `@opencode/cli`.
  Our installer tries `@opencode/cli` first, then falls back to `opencode-ai@latest`.
- There is no official minimum Node version for OpenCode itself (it's a native
  binary), but **engine MCP servers** need Node: usually 20+, Godot Toolkit — 22+.

## The remaining programs (why each one)

| Program | Why | Windows (winget) | macOS/Linux |
|---|---|---|---|
| Node.js LTS | MCP servers (Godot, GameMaker, ue-mcp), delivering OpenCode via npm | `OpenJS.NodeJS.LTS` | https://nodejs.org or brew |
| Git | Versioning your game project before agent edits | `Git.Git` | https://git-scm.com |
| Python 3.13 | Unity MCP (Python server) | `Python.Python.3.13` | https://python.org |
| uv | Running the Unity Python MCP in one command | `astral-sh.uv` | `curl -LsSf https://astral.sh/uv/install.sh \| sh` |
| Ollama (optional) | Local free AI without internet | `Ollama.Ollama` | https://ollama.com |

## Where the installer puts files

| What | Where |
|---|---|
| Global config | `~/.config/opencode/opencode.jsonc` (Windows: `%USERPROFILE%\.config\opencode\`) |
| Agents | `~/.config/opencode/agents/*.md` (58 files) |
| Skills | `~/.config/opencode/skills/<name>/SKILL.md` (38) |
| Project config (optional) | `<project>/opencode.jsonc` or `<project>/.opencode/opencode.jsonc` |

Old files are kept as `*.bak-<timestamp>` next to the new ones before being
replaced. Rollback — `uninstall.ps1` (Windows).

## Config format (important)

OpenCode v2: MCP servers live in `mcp.servers`, disabling is `"disabled": true`
(v2 has no `enabled` field). If you run OpenCode v1 and the servers aren't
visible — upgrade to v2 (commands above); our config targets v2.

After installing: new terminal → `opencode --version` → inside the TUI `/mcps`.
