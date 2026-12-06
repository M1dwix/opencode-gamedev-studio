# START HERE — from download to your first game in ~15 minutes

## Step 1. The installer downloads everything itself

**Windows:** double-click `install.bat`
(or PowerShell: `powershell -ExecutionPolicy Bypass -File .\install.ps1`)

**macOS/Linux:**
```bash
bash ./install.sh
```

What happens:
1. Missing programs get installed: **Node.js LTS, Git, Python, uv** (Windows — winget).
2. **OpenCode v2** gets installed (Windows — `npm install -g @opencode/cli`;
   macOS/Linux — the official `curl https://opencode.ai/v2/install | bash`).
3. Config, **58 agents** and **38 skills** are copied into `~/.config/opencode/`.
   Your old files are never deleted — they stay as `*.bak-<timestamp>`.
4. The installer asks which engine to connect and enables its server in the config.

Manual install (if winget/npm are unavailable) — [docs/01](docs/01-install-opencode.md).

## Step 2. Free AI (pick one)

- **A. Cloud (simplest):** https://openrouter.ai → sign up (no card) →
  Keys → Create Key → inside OpenCode run `/connect` → OpenRouter → paste the key.
  By default the kit uses `openrouter/openrouter/free` — a router over free models.
  The same docs/02 has a tip about free **alpha/stealth/preview** models on OpenRouter
  (e.g. `stealth/tinsel-alpha`): find them with the Free filter + search
  `alpha`/`stealth` — they often live longer than regular `:free` models.
- **B. Local, offline:** https://ollama.com →
  `ollama pull qwen2.5-coder:7b` (or 14b/32b on a strong PC) →
  switch the model in the config to `ollama/qwen2.5-coder:7b` (hint in docs/02).

**No API key is included in this kit** — the free key is yours personally; the
installer never writes it into project files.

## Step 3. Connect your engine over MCP

Open the engine and enable its MCP (guide per engine):

| Engine | Guide |
|---|---|
| Roblox Studio | [docs/03](docs/03-roblox-mcp.md) — Assistant → Manage MCP Servers → Enable |
| Unreal Engine | [docs/04](docs/04-unreal-mcp.md) — Unreal MCP + All Toolsets plugins (5.9) or `npx ue-mcp init` |
| Unity | [docs/05](docs/05-unity-mcp.md) — MCP for Unity package → Configure All Detected Clients |
| Godot | [docs/06](docs/06-godot-mcp.md) — Godot MCP Toolkit, needs Node 22+ |
| GameMaker | [docs/07](docs/07-gamemaker.md) — official `gm-cli resourcetool mcp` |

## Step 4. Verify

Open a **new** terminal, go to your game project folder, run `opencode`:

- `/mcps` — your engine should show as **connected**
- or run diagnostics: `.\check.ps1` / `bash ./check.sh`

## Step 5. First task

Give it a plain-language task, e.g.:

> "Study this project and propose a plan for a simple mini-game: an endless
> runner over obstacles. Split the work between specialists and test the code."

The lead agent (`game-lead`) calls the right sub-agents itself (designer, engine
programmer, QA). Who is who — [docs/08](docs/08-agents-and-skills.md).
Copy the teamwork rules into your project: `templates/AGENTS.md` → project root.

## Step 6 (optional). No games involved

The same agent handles documents, spreadsheets, scripts and planning —
see [docs/09](docs/09-life-without-games.md) and ready prompts in
[examples/prompts-life.md](examples/prompts-life.md).

## If something doesn't work

[docs/10](docs/10-troubleshooting.md) — common issues: MCP not visible,
free-model limits, busy ports 8000/8080, Ollama "forgetting" context.
