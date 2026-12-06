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
3. If you touched the installer, test it in a throwaway profile when possible
   (e.g. point `USERPROFILE` at a temp folder on Windows) and confirm the
   agents/skills land correctly and the chosen engine server toggles in the config.
4. If you touched docs, make sure relative links still resolve.

## Agents and skills

New agents go to `.opencode/agents/<name>.md` with `description` + `mode`
frontmatter; new skills to `.opencode/skills/<name>/SKILL.md` with `name` +
`description`. Don't pin a `model:` unless the agent truly needs a specific one —
inheritance from the user's config is the default.
