# OpenCode GameDev Studio — build a clean ZIP for a GitHub release (Windows)
# Checks the kit for keys or personal paths, then packs a ZIP next to the folder.
$ErrorActionPreference = "Stop"
$KitRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Name = Split-Path $KitRoot -Leaf
$Zip = Join-Path (Split-Path $KitRoot -Parent) "$Name.zip"

Write-Host "=== Checking for secrets and personal paths ===" -ForegroundColor Cyan
$bad = $false
$patterns = @('sk-or-[A-Za-z0-9\-_]{20,}','C:\\Users\\[A-Za-z]+\\','/Users/[A-Za-z]+/','api[_-]?key\s*[:=]\s*["''][A-Za-z0-9_\-]{20,}["'']')
foreach ($p in $patterns) {
    $hits = Get-ChildItem $KitRoot -Recurse -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Extension -in @('.md','.json','.jsonc','.ps1','.sh','.bat','.txt') -and $_.FullName -notmatch 'pack\.ps1$' } |
        Select-String -Pattern $p -ErrorAction SilentlyContinue | Select-Object -First 5
    if ($hits) { $bad = $true; Write-Host "  FOUND ($p):" -ForegroundColor Red; $hits | ForEach-Object { Write-Host "    $($_.Path):$($_.LineNumber)" } }
}
if (Get-ChildItem $KitRoot -Recurse -File -Filter ".env") { $bad = $true; Write-Host "  FOUND a .env file!" -ForegroundColor Red }
if ($bad) { Write-Host "`nBUILD STOPPED: remove the secrets/paths above and retry." -ForegroundColor Red; exit 1 }
Write-Host "  clean." -ForegroundColor Green

if (Test-Path $Zip) { Remove-Item $Zip -Force }
Compress-Archive -Path "$KitRoot\*" -DestinationPath $Zip -CompressionLevel Optimal
$size = [math]::Round((Get-Item $Zip).Length/1MB,2)
$agents = (Get-ChildItem "$KitRoot\.opencode\agents\*.md").Count
$skills = (Get-ChildItem "$KitRoot\.opencode\skills\*\SKILL.md").Count
Write-Host "`nDone: $Zip ($size MB, $agents agents, $skills skills)" -ForegroundColor Green
Write-Host "Upload this ZIP as a GitHub release: Releases -> Create a new release -> attach this file."
Write-Host "The git workflow: docs/11-github.md"
