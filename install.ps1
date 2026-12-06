# OpenCode GameDev Studio — Windows installer
# Downloads and installs: Node.js LTS, Git, Python 3.13, uv, OpenCode v2 (via winget + npm).
# Then copies the config, 58 agents and 38 skills into %USERPROFILE%\.config\opencode
# with backups of your old files (*.bak-<timestamp>). Never deletes anything silently.
$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $false  # a nonzero winget/npm exit must not kill the installer
$KitRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Stamp = Get-Date -Format "yyyy-MM-dd-HHmmss"
$ConfigDir = Join-Path $env:USERPROFILE ".config\opencode"

function Test-Tool($Cmd) {
    $c = Get-Command $Cmd -ErrorAction SilentlyContinue
    if ($c) { Write-Host "  [OK] $Cmd" -ForegroundColor Green; return $true }
    Write-Host "  [NO] $Cmd" -ForegroundColor Yellow; return $false
}
function Refresh-Path {
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" +
                [System.Environment]::GetEnvironmentVariable("Path","User") + ";" +
                "$env:ProgramFiles\nodejs;$env:LOCALAPPDATA\Programs\Python\Python313;$env:USERPROFILE\.local\bin;$env:APPDATA\npm"
}
function Winget-Install($Id, $Label) {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        Write-Host "  [!] No winget — install $Label manually (see docs/01-install-opencode.md)." -ForegroundColor Yellow
        return $false
    }
    Write-Host "  Downloading and installing $Label (winget $Id)..." -ForegroundColor Cyan
    winget install --id $Id -e --accept-source-agreements --accept-package-agreements --silent | Out-Null
    if ($LASTEXITCODE -ne 0) { Write-Host "  [!] winget failed for $Label — install it manually (docs/01) and re-run this installer." -ForegroundColor Yellow }
    Refresh-Path
    return $true
}
function Backup-IfExists($Path) {
    if (Test-Path $Path) { Copy-Item $Path "$Path.bak-$Stamp" -Force; Write-Host "  backup: $(Split-Path $Path -Leaf).bak-$Stamp" }
}

Write-Host "`n=== OpenCode GameDev Studio — installation ===`n" -ForegroundColor Cyan

Write-Host "[1/5] Programs (missing ones will be downloaded):"
if (-not (Test-Tool "node"))   { Winget-Install "OpenJS.NodeJS.LTS" "Node.js LTS (needed for MCP servers)" }
if (-not (Test-Tool "git"))    { Winget-Install "Git.Git" "Git" }
if (-not (Test-Tool "python")) { Winget-Install "Python.Python.3.13" "Python 3.13 (for Unity/Godot MCP)" }
if (-not (Test-Tool "uv"))     { Winget-Install "astral-sh.uv" "uv (for Unity MCP)" }
Refresh-Path
foreach ($v in @("node","git","python","uv")) { if (Get-Command $v -ErrorAction SilentlyContinue) { Write-Host "  $v -> $(& $v --version 2>$null | Select-Object -First 1)" } }

Write-Host "`n[2/5] OpenCode v2:"
if (-not (Get-Command opencode -ErrorAction SilentlyContinue)) {
    if (Get-Command npm -ErrorAction SilentlyContinue) {
        Write-Host "  Installing OpenCode via npm (@opencode/cli)..."
        try { npm install -g @opencode/cli } catch { Write-Host "  npm returned an error (see above) — trying the fallback." -ForegroundColor Yellow }
        Refresh-Path
        if (-not (Get-Command opencode -ErrorAction SilentlyContinue)) {
            Write-Host "  @opencode/cli didn't install — trying the fallback package opencode-ai@latest..."
            try { npm install -g opencode-ai@latest } catch { Write-Host "  The fallback failed too." -ForegroundColor Yellow }
            Refresh-Path
        }
        if (-not (Get-Command opencode -ErrorAction SilentlyContinue)) {
            Write-Host "  OpenCode isn't in PATH yet: you may need a NEW terminal, or install it manually: https://opencode.ai (docs/01). Continuing with agents..." -ForegroundColor Yellow
        }
    } else {
        Write-Host "  No npm. Download OpenCode manually: https://opencode.ai (Windows ZIP) — docs/01." -ForegroundColor Yellow
    }
} else { Write-Host "  OpenCode is already installed: $(opencode --version)" }
Refresh-Path

Write-Host "`n[3/5] Local Ollama AI (optional, works offline):"
$wantOllama = Read-Host "  Install Ollama now? (y/N)"
if ($wantOllama -match '^[Yy]') { Winget-Install "Ollama.Ollama" "Ollama"; Write-Host "  After installing: ollama pull qwen2.5-coder:7b  (docs/02)" }

Write-Host "`n[4/5] Config, agents and skills -> $ConfigDir"
New-Item -ItemType Directory -Force -Path $ConfigDir | Out-Null
$cfgSrc = Join-Path $KitRoot "config\opencode.example.jsonc"
$cfgDst = Join-Path $ConfigDir "opencode.jsonc"
if (Test-Path $cfgDst) {
    Backup-IfExists $cfgDst
    $ow = Read-Host "  You already have a config. Replace it with the kit's? Your old one stays as .bak-$Stamp (y/N — your config stays untouched)"
    if ($ow -match '^[Yy]') { Copy-Item $cfgSrc $cfgDst -Force; Write-Host "  config replaced: $cfgDst" -ForegroundColor Green }
    else { Write-Host "  Your config was kept. Merge the MCP servers from config\opencode.example.jsonc yourself (docs/01)." -ForegroundColor Yellow }
} else {
    Copy-Item $cfgSrc $cfgDst -Force; Write-Host "  config installed: $cfgDst" -ForegroundColor Green
}

$agentsDst = Join-Path $ConfigDir "agents"
New-Item -ItemType Directory -Force -Path $agentsDst | Out-Null
Get-ChildItem (Join-Path $KitRoot ".opencode\agents\*.md") | ForEach-Object {
    $dest = Join-Path $agentsDst $_.Name
    if (Test-Path $dest) { Copy-Item $dest "$dest.bak-$Stamp" -Force }
    Copy-Item $_.FullName $dest -Force
}
Write-Host "  agents installed: $agentsDst ($((Get-ChildItem "$agentsDst\*.md").Count) files)" -ForegroundColor Green

$skillsSrc = Join-Path $KitRoot ".opencode\skills"
$skillsDst = Join-Path $ConfigDir "skills"
New-Item -ItemType Directory -Force -Path $skillsDst | Out-Null
Get-ChildItem $skillsSrc -Directory | ForEach-Object {
    $skillSrcPath = $_.FullName
    $destDir = Join-Path $skillsDst $_.Name
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    Get-ChildItem $skillSrcPath -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring($skillSrcPath.Length)
        $dest = Join-Path $destDir $rel
        New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
        if (Test-Path $dest) { Copy-Item $dest "$dest.bak-$Stamp" -Force }
        Copy-Item $_.FullName $dest -Force
    }
}
Write-Host "  skills installed: $skillsDst" -ForegroundColor Green

Write-Host "`n[5/5] Engine for MCP (its server will be enabled in the config):"
Write-Host "  1) Roblox Studio   2) Unreal   3) Unity   4) Godot   5) GameMaker   6) Several / skip for now"
$choice = Read-Host "Number (Enter = 6)"
$engineMap = @{ "1"="roblox-studio"; "2"="unreal"; "3"="unity"; "4"="godot"; "5"="gamemaker" }
if ($null -ne $choice -and $engineMap.ContainsKey($choice) -and (Test-Path $cfgDst)) {
    $name = $engineMap[$choice]
    $raw = Get-Content $cfgDst -Raw -Encoding UTF8
    $pattern = "(?s)(""${name}""\s*:\s*\{[^}]*?""disabled""\s*:\s*)true"
    if ($raw -match $pattern) {
        $raw = $raw -replace $pattern, '${1}false'
        [IO.File]::WriteAllText($cfgDst, $raw, (New-Object System.Text.UTF8Encoding $false))  # UTF-8 WITHOUT BOM: strict JSON parsers dislike BOM
        Write-Host "  server $name enabled in $cfgDst" -ForegroundColor Green
    } else { Write-Host "  server $name not found in the config or already enabled — check $cfgDst yourself." -ForegroundColor Yellow }
}
Write-Host "`n  Next, per engine: Roblox docs/03, Unreal docs/04, Unity docs/05, Godot docs/06, GameMaker docs/07."

Write-Host "`n--- Free AI ---"
Write-Host "A) OpenRouter free: a free key at https://openrouter.ai -> inside OpenCode: /connect -> OpenRouter"
Write-Host "B) Ollama locally: ollama pull qwen2.5-coder:7b, context OLLAMA_CONTEXT_LENGTH=32768 (docs/02)"
Write-Host "  This kit contains NO key: you need your own free key from https://openrouter.ai (Keys -> Create Key)."
$key = Read-Host "Enter YOUR OpenRouter key now, stored ONLY in this PC's environment variable? (Enter = skip, you can add it later via /connect)"
if ($key -and $key.Trim()) {
    [Environment]::SetEnvironmentVariable("OPENROUTER_API_KEY", $key.Trim(), "User")
    $env:OPENROUTER_API_KEY = $key.Trim()
    Write-Host "  Key saved to the user environment variable OPENROUTER_API_KEY. Open a NEW terminal." -ForegroundColor Green
}

Write-Host "`nDone! Next:"
Write-Host "  1) Open a NEW terminal, run: opencode"
Write-Host "  2) Inside OpenCode: /connect (key/model), then /mcps (engine check)"
Write-Host "  3) Diagnostics anytime: powershell -ExecutionPolicy Bypass -File .\check.ps1"
Write-Host "  Details: START-HERE.md and docs/ in the kit folder."
