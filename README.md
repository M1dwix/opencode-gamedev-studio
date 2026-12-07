<p align="center">
  <img src="assets/discord-icon.png" width="44" alt="OpenCode GameDev Studio"> <strong>+</strong> <img src="https://cdn.jsdelivr.net/npm/simple-icons/icons/roblox.svg" width="32" alt="Roblox Studio"> <img src="https://cdn.jsdelivr.net/npm/simple-icons/icons/unrealengine.svg" width="32" alt="Unreal Engine"> <img src="https://cdn.jsdelivr.net/npm/simple-icons/icons/unity.svg" width="32" alt="Unity"> <img src="https://cdn.jsdelivr.net/npm/simple-icons/icons/godotengine.svg" width="32" alt="Godot"> <img src="https://cdn.jsdelivr.net/npm/simple-icons/icons/gamemaker.svg" width="32" alt="GameMaker">
</p>

<h1 align="center">OpenCode GameDev Studio</h1>

<p align="center">
  Turn OpenCode into a full game development studio<br>
  58 AI agents • 38 workflow skills • 100% Free — no key included, bring your own or go local Ollama
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/M1dwix/opencode-gamedev-studio" alt="License: MIT"></a>
  <a href=".opencode/agents"><img src="https://img.shields.io/badge/agents-58-blueviolet" alt="58 Agents"></a>
  <a href=".opencode/skills"><img src="https://img.shields.io/badge/skills-38-green" alt="38 Skills"></a>
  <a href="https://opencode.ai"><img src="https://img.shields.io/badge/powered%20by-OpenCode-orange" alt="Powered by OpenCode"></a>
  <a href="https://github.com/M1dwix/opencode-gamedev-studio/releases/latest"><img src="https://img.shields.io/github/v/release/M1dwix/opencode-gamedev-studio" alt="Latest release"></a>
  <a href="https://github.com/M1dwix/opencode-gamedev-studio/releases"><img src="https://img.shields.io/github/downloads/M1dwix/opencode-gamedev-studio/total" alt="Downloads"></a>
  <a href="https://github.com/M1dwix/opencode-gamedev-studio/commits/main"><img src="https://img.shields.io/github/last-commit/M1dwix/opencode-gamedev-studio" alt="Last commit"></a>
</p>

---

## Why this exists

A ready starter kit on top of the free, open-source **OpenCode**:
one installer downloads everything you need (Node.js, Git, Python, uv, OpenCode),
installs **58 game-dev AI agents** and **38 skills**, and connects the engines
**Roblox Studio / Unreal / Unity / Godot / GameMaker** over MCP — and the same
agent works beyond games: documents, spreadsheets, automation scripts and daily
planning (see [docs/09](docs/09-life-without-games.md)).

> This is **not** a fork of OpenCode and not a separate AI. It is settings,
> agents and instructions. OpenCode itself, the engines and the MCP servers are
> separate projects with their own licenses (see
> [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)).

## Quick start (Windows, ~10 minutes)

1. Download this repository: **Code → Download ZIP** on GitHub, unzip it.
2. Double-click **`install.bat`** — it installs Node.js LTS, Git, Python, uv and
   OpenCode (if missing), copies the agents, and asks which engine to connect.
3. Get a **free** OpenRouter key (openrouter.ai → Keys → Create Key, no card
   required) and enter it in OpenCode with `/connect`.
   Or install local Ollama instead — fully offline ([docs/02](docs/02-free-ai.md)).
4. Enable MCP in your engine ([docs/03](docs/03-roblox-mcp.md)–[07](docs/07-gamemaker.md)),
   open your game project, run `opencode`, check `/mcps` — then give a task:

   > "Make a simple NPC shopkeeper for this game and test it"

macOS/Linux: `bash ./install.sh`. Step by step — [START-HERE.md](START-HERE.md).

## What's inside

| Part | What it does |
|---|---|
| `install.bat` / `install.ps1` / `install.sh` | Downloads and installs Node.js, Git, Python, uv, OpenCode; copies config, agents and skills with backups of your old files |
| `check.ps1` / `check.sh` | Diagnostics: program versions, agents, MCP ports, key presence |
| `.opencode/agents/` (58) | Directors (creative/technical), producer, designers, programmers, QA, plus specialists per engine: Roblox, Unreal (+GAS/Blueprint/UMG/replication), Unity (+DOTS/Addressables/UI/shaders), Godot (+GDScript/GDExtension/shaders), GameMaker (+GML/UI/networking/shaders/assets/performance) |
| `.opencode/skills/` (38) | Skills: brainstorm, design-system, code-review, balance-check, sprint-plan, team-combat/level/ui/audio/narrative/polish/release, roblox-studio, and more |
| `config/opencode.example.jsonc` | OpenCode v2 global config: free OpenRouter model, local Ollama, all engine MCP servers (disabled by default — enable only yours) |
| `docs/01`–`11` | Guides: installing every program, free AI, connecting MCP to each engine, agents, life without games, troubleshooting, publishing to GitHub |
| `examples/` | Ready-made prompts: for games and for everyday life |
| `templates/AGENTS.md` | How sub-agents work together in a project: audit is read-only, ≤2 parallel engine requests, "log → cause → fix → re-verify" loop |
| `pack.ps1` / `pack.sh` | Builds the release ZIP (checks the folder for keys/personal paths first) |

## Engines over MCP — at a glance

| Engine | How it connects | Guide |
|---|---|---|
| Roblox Studio | Built-in Studio MCP (stdio, no port) | [docs/03](docs/03-roblox-mcp.md) |
| Unreal Engine 5.9 | Built-in Unreal MCP, `http://127.0.0.1:8000/mcp` | [docs/04](docs/04-unreal-mcp.md) |
| Unreal 5.4–5.8 | Community: `npx ue-mcp init` | [docs/04](docs/04-unreal-mcp.md) |
| Unity | MCP for Unity (CoplayDev), `http://127.0.0.1:8080/mcp` | [docs/05](docs/05-unity-mcp.md) |
| Godot 4.x | Godot MCP Toolkit + `@npgamedev/godot-mcp-server` (Node 22+) | [docs/06](docs/06-godot-mcp.md) |
| GameMaker | Official `gm-cli resourcetool mcp` (stdio) | [docs/07](docs/07-gamemaker.md) |

## Agents and skills

The lead agent splits the task between specialists itself: **explore** maps the
project first, **qa-lead** audits (read-only), **lead-programmer** applies targeted
fixes — the rules are in `templates/AGENTS.md`; copy it into your project folder.
The full roster of 58 agents and 38 skills — [docs/08](docs/08-agents-and-skills.md).

## Not only games

The same OpenCode, with no engine at all, can: digest documents and spreadsheets,
write scripts for routine chores (rename files, merge reports), draft letters,
resumes, study plans and budgets, build websites and small apps. With prompt
templates — [docs/09](docs/09-life-without-games.md) and
[examples/prompts-life.md](examples/prompts-life.md).

## About free AI limits

- Free OpenRouter models have limits (~50 requests/day currently,
  up to 1000/day after a one-time credit purchase) — the list of free models
  changes, so the default is the `openrouter/free` router, not one fixed model.
  A separate tip in [docs/02](docs/02-free-ai.md): OpenRouter also hosts free
  **alpha/stealth/preview** models (e.g. `stealth/tinsel-alpha`) — often available
  longer than regular `:free` ones, but they don't lift the account limit.
- Ollama is fully free and offline on your PC, but needs 16–32 GB RAM.
- **No API key is included in this kit** — and none should be: the free key is
  issued to you personally on openrouter.ai (steps in docs/02). The installer
  never writes a key into project files.

## Requirements

- Windows 10/11, macOS or Linux
- Everything else the installer downloads itself: Node.js LTS, Git, Python 3.13, uv, OpenCode v2
- One game engine of your choice: Roblox Studio, Unreal 5.x, Unity 2021.3 LTS+, Godot 4.2+, GameMaker

## License

The kit's own files (installers, docs, agent/skill prompts) — MIT, see
[LICENSE](LICENSE). OpenCode, the engines and the MCP servers belong to their
authors — see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
