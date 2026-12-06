# 11. Publishing the kit on GitHub

The kit already ships a `.gitignore` (secrets and backups excluded) and
`pack.ps1`/`pack.sh`, which verify there are no keys or personal paths before
building the ZIP. Next: a code repository and/or a ZIP release.

## Path 1. Repository (the main one)

You need Git (the kit installer sets it up). In the kit folder:

```powershell
# Windows PowerShell
git init
git add .
git status            # verify: no .env, no keys, no *.bak-*
git commit -m "OpenCode GameDev Studio v2.1.0: agents, MCP engines, installers"
git branch -M main
```

Then create an empty repository on github.com (New repository, without a README —
to avoid a conflict), copy its URL and:

```powershell
git remote add origin https://github.com/<your-name>/<repo-name>.git
git push -u origin main
```

Or one command with the GitHub CLI (if `gh` is installed):
```powershell
gh repo create opencode-gamedev-studio --public --source=. --push --description "OpenCode + MCP: Roblox/Unreal/Unity/Godot/GameMaker agents and a one-click installer"
```

## Path 2. ZIP release (one-click download)

Users find a ZIP easier to grab. Build it with our script:

```powershell
# Windows — checks secrets/personal paths, then packs
powershell -ExecutionPolicy Bypass -File .\pack.ps1
```
```bash
# macOS/Linux
bash ./pack.sh
```
On GitHub: **Releases → Create a new release** → tag `v2.1.0` → attach the
produced `OpenCode-GameDev-Studio.zip` → Publish. Link the release from the
repo README via the Releases button.

## Pre-publish checklist

- [ ] `git status` is clean of secrets: no `.env`, no `sk-or-...` anywhere
      (`.gitignore` already excludes `.env*`, `*.bak-*`, and a key-bearing `opencode.json`).
- [ ] The README has no personal paths (`C:\Users\<your name>\...`) — only
      `%USERPROFILE%`, `%LOCALAPPDATA%`, `~/`.
- [ ] `VERSION.txt` and `CHANGELOG.md` are updated for your version.
- [ ] The license is in place (`LICENSE`, MIT) and `THIRD-PARTY-NOTICES.md`
      doesn't misrepresent third-party projects.
- [ ] `pack.ps1`/`pack.sh` ran without findings.

## Suggested repo description and Topics

Description (from the README): "One-click OpenCode setup with 58 game-dev
agents + MCP for Roblox/Unreal/Unity/Godot/GameMaker."
Topics: `opencode`, `mcp`, `gamemaker`, `godot`, `unity`, `unreal-engine`,
`roblox`, `ai-agents`, `game-dev`, `llm`

## Later updates

```powershell
# after edits
git add . ; git commit -m "What changed" ; git push
# new version — new tag/release, and pack.ps1 again for the ZIP
git tag v2.2.0 ; git push origin v2.2.0
```
