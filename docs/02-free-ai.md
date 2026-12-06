# 02. Free AI: OpenRouter free or local Ollama

OpenCode itself is the "driver"; the model (the brain) connects separately.
The kit offers two free variants. You don't pay anyone.

## Variant A. OpenRouter — free cloud models

1. Sign up free: https://openrouter.ai (no credit card needed).
2. **Keys → Create Key** → copy the key (`sk-or-v1-...`).
3. Inside OpenCode run `/connect` → pick the **OpenRouter** provider → paste the key.
   Or one command: `opencode auth login openrouter --method key`
4. The kit's default model is `openrouter/openrouter/free` — a router that picks
   an available free model itself, so the list of free models can change while
   your config keeps working. For one fixed free model, browse
   https://openrouter.ai/models?max_price=0 and use an ID like the examples in the config.
5. Switch models any time with `/models` inside OpenCode.

Free-tier limits of OpenRouter (these change over time):
~50 requests/day per account without purchases, up to 1000/day after a one-time
credit purchase (from $10), ~20 requests/minute. Enough for prototyping and study.

### Tip: free alpha / stealth / preview models (the longest free ride)

Not all free models on OpenRouter carry the `:free` suffix. Some strong models
sit under names with **`alpha`**, **`stealth`** or **`preview`** tags
(unannounced/test releases) — while they are listed, they often work as free
models and stay available longer than regular `:free` entries in the main feed.

How to find them yourself (the list changes — check on setup day):
1. Open https://openrouter.ai/models — enable the **Free** filter (or sort by price 0).
2. Search one by one for `:free`, `alpha`, `stealth`, `preview` — scan the results.
3. Put the chosen ID into the config as the model, e.g.:
   ```jsonc
   "model": "openrouter/stealth/tinsel-alpha"
   ```
   (Dec 2026 snapshot: free models include `stealth/tinsel-alpha`
   and IDs like `nvidia/nemotron-3-ultra-550b-a55b:free`,
   `google/gemma-4-26b-a4b-it:free` — always confirm the current list and the exact
   ID, slashes included, on the website.)

About using free models around the clock:
- Alpha/stealth/preview models **do not lift the free account's overall limit**
  (~50 requests/day without purchases, see above) — they are not unlimited.
- The longest free-running setup is the combo "router + several free models":
  the kit defaults to `openrouter/openrouter/free`, which switches between
  available free models by itself. Keep 2–3 more `:free`/alpha IDs as spares in
  config comments and switch via `/models` when one disappears or hits its limit.
- Alpha/preview models can vanish at any moment without notice — treat them as
  a free main/backup path, not a guarantee. For truly non-stop offline work,
  local Ollama (variant B below) is the reliable option.
- Inside OpenCode, the models available to you are listed by `/models`.

**Key safety:** the key is free and issued to you personally on openrouter.ai —
**this kit contains no key at all**.
Never paste a key into project files or commit it. Safe ways: `/connect`
(OpenCode stores it itself) or an environment variable:
```powershell
# Windows PowerShell — into the user environment
[Environment]::SetEnvironmentVariable("OPENROUTER_API_KEY","sk-or-v1-...","User")
# then open a NEW terminal
```
```bash
# macOS/Linux
export OPENROUTER_API_KEY="sk-or-v1-..."
```

## Variant B. Ollama — local, no internet, no limits

1. Install https://ollama.com (the kit's Windows installer offers it).
2. Pull a model sized for your hardware (16–32 GB RAM for comfort):
   ```bash
   ollama pull qwen2.5-coder:7b    # weak machine, fast
   ollama pull qwen2.5-coder:14b   # balance
   ollama pull qwen2.5-coder:32b   # strong PC (needs lots of RAM/VRAM)
   ```
3. The kit config already defines the Ollama provider. Enable it:
   set `"model": "ollama/qwen2.5-coder:7b"` in `~/.config/opencode/opencode.jsonc`.
4. **Raise the context**, otherwise the model "forgets" the start of a long project:
   ```powershell
   # Windows: user variable, then a new terminal
   [Environment]::SetEnvironmentVariable("OLLAMA_CONTEXT_LENGTH","32768","User")
   ```
   ```bash
   # macOS/Linux — before starting the Ollama server
   export OLLAMA_CONTEXT_LENGTH=32768
   ```
5. Verify: inside OpenCode `/models` — your Ollama model should appear.

Local models are weaker than top cloud ones, but unlimited and private.
For everyday tasks (docs/09) a small Ollama is often enough.

## Which to choose

| | OpenRouter free | Ollama local |
|---|---|---|
| Needs internet | yes | no |
| Request limits | yes (free tier) | none |
| Model strength | higher | depends on your PC |
| RAM | irrelevant | 16–32 GB |
| Privacy | goes to the cloud | stays on your machine |

You can use both: cloud for hard code, Ollama for offline routine.
