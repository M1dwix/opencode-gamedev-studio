# OpenCode GameDev Studio — diagnostics (Windows)
# Checks programs, config, agents, skills, MCP ports and key presence.
# Never prints the key value.
$ErrorActionPreference = "Continue"
$ConfigDir = Join-Path $env:USERPROFILE ".config\opencode"

function Test-Tool($Cmd) {
    $c = Get-Command $Cmd -ErrorAction SilentlyContinue
    if ($c) {
        $v = & $Cmd --version 2>$null | Select-Object -First 1
        Write-Host "  [OK] $Cmd $v"
        return $true
    }
    Write-Host "  [NO] $Cmd"
    return $false
}
function Test-Port($Port, $Name) {
    $ok = $false
    try { $ok = (Test-NetConnection -ComputerName 127.0.0.1 -Port $Port -WarningAction SilentlyContinue -InformationLevel Quiet) } catch { $ok = $false }
    if ($ok) { Write-Host "  [OK] port $Port ($Name) is listening" -ForegroundColor Green }
    else { Write-Host "  [--] port $Port ($Name) is not listening (normal if the engine is closed)" -ForegroundColor DarkYellow }
}

Write-Host "`n=== OpenCode GameDev Studio check ===`n" -ForegroundColor Cyan
Write-Host "Programs:"
Test-Tool "opencode" | Out-Null
Test-Tool "node" | Out-Null
Test-Tool "npm" | Out-Null
Test-Tool "git" | Out-Null
Test-Tool "python" | Out-Null
Test-Tool "uv" | Out-Null
Test-Tool "ollama" | Out-Null

Write-Host "`nConfig and agents ($ConfigDir):"
foreach ($f in @("opencode.jsonc","opencode.json")) {
    if (Test-Path (Join-Path $ConfigDir $f)) { Write-Host "  [OK] $f found" -ForegroundColor Green }
}
$agentsDst = Join-Path $ConfigDir "agents"
if (Test-Path $agentsDst) { Write-Host "  [OK] agents installed: $((Get-ChildItem "$agentsDst\*.md" -ErrorAction SilentlyContinue).Count)" }
else { Write-Host "  [NO] no agents folder — run install.bat" -ForegroundColor Yellow }
$skillsDst = Join-Path $ConfigDir "skills"
if (Test-Path $skillsDst) { Write-Host "  [OK] skills installed: $((Get-ChildItem "$skillsDst\*\SKILL.md" -ErrorAction SilentlyContinue).Count)" }

Write-Host "`nOpenRouter key:"
if ($env:OPENROUTER_API_KEY) { Write-Host "  [OK] OPENROUTER_API_KEY is set in this session (value hidden)" -ForegroundColor Green }
elseif ([Environment]::GetEnvironmentVariable("OPENROUTER_API_KEY","User")) { Write-Host "  [OK] set in the user environment (open a new terminal)" -ForegroundColor Green }
else { Write-Host "  [--] not set. Connect inside OpenCode: /connect -> OpenRouter (docs/02)" -ForegroundColor DarkYellow }

Write-Host "`nMCP ports (the engine must be open):"
Test-Port 8000 "Unreal built-in MCP"
Test-Port 8080 "Unity MCP for Unity (HTTP)"
Test-Port 6550 "Godot MCP Toolkit (editor)"

Write-Host "`nInside OpenCode, /mcps shows connected/disconnected per server."
Write-Host "If a server is disabled — enable it in $ConfigDir\opencode.jsonc (per-engine docs)."
Write-Host "OpenCode logs: $env:USERPROFILE\.local\share\opencode\log\opencode.log"
