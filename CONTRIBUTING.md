# Contributing

Thanks for trying the kit. Issues and pull requests are welcome.

## Ground rules

- **Never commit secrets.** No API keys, no `.env`, no `opencode.json` with a key,
  no `*.bak-*` backups. The kit must never contain a real key — releases are built
  with `pack.ps1` / `pack.sh`, which scan for them first.
- **No personal paths.** Use `%USERPROFILE%`, `%LOCALAPPDATA%`, `~/` — never
  `C:\Users\<your name>\...`.
- Docs and comments in English, please. Keep instructions Windows/macOS/Linux-aware.

## Before opening a PR

1. Run the diagnostics for your OS: `check.ps1` / `check.sh`.
2. Run the repo validation script (checks agent/skill frontmatter, markdown
   links, config parsing and secret leaks):
   ```bash
   python .github/scripts/validate.py
   ```
3. If you touched the installer, follow the installer testing protocol below.
4. If you touched docs, make sure relative links still resolve.

## Testing the installer

Use a disposable VM (or container) with snapshots and no personal credentials
or shared host folders — never test the installer against your real profile
or real OpenCode config.

Test two starting states:

1. **Clean OS** — nothing installed; the installer should fetch every tool itself.
2. **Existing setup** — older dependencies plus a pre-existing
   `~/.config/opencode/opencode.jsonc` with a marker comment. Confirm the marker
   survives (decline the config overwrite) and a `*.bak-<timestamp>` backup is
   taken before any replace. Pointing `USERPROFILE` at a temp folder on Windows
   is the quick local equivalent of the VM snapshot.

Two regression checks worth running explicitly:

- **Interrupted install:** abort during the OpenCode npm step (Ctrl+C, or block
  the npm registry), rerun the installer, and confirm it completes and the
  pre-existing config is still intact / restorable from its backup.
- **Run-twice idempotency:** snapshot PATH and the config hash after a
  successful install, run the installer again, and compare — no duplicated
  PATH entries, config unchanged, agents/skills counts stable, and earlier
  backups not replaced (only new timestamped ones added). A clean first
  install alone will not catch a retry duplicating entries or eating the
  original backup.

Windows quick checks:

```powershell
(Get-FileHash $env:USERPROFILE\.config\opencode\opencode.jsonc).Hash
([Environment]::GetEnvironmentVariable('Path','User') -split ';' | Group-Object | Where-Object Count -gt 1).Name
Get-ChildItem $env:USERPROFILE\.config\opencode\*.bak-* | Sort-Object LastWriteTime -Descending | Select-Object -First 3
```

## Agents and skills

New agents go to `.opencode/agents/<name>.md` with `description` + `mode`
frontmatter; new skills to `.opencode/skills/<name>/SKILL.md` with `name` +
`description`. Don't pin a `model:` unless the agent truly needs a specific one —
inheritance from the user's config is the default.
