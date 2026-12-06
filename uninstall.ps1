# OpenCode GameDev Studio — kit rollback (Windows)
# Restores your *.bak-<timestamp> config/agent/skill files.
$ErrorActionPreference = "Stop"
$ConfigDir = Join-Path $env:USERPROFILE ".config\opencode"
Write-Host "Rolling back the kit in $ConfigDir"
Write-Host "Programs (Node/Git/Python/uv/OpenCode) are NOT removed — other projects may need them."
$ok = Read-Host "Continue? (y/N)"
if ($ok -notmatch '^[Yy]') { exit 0 }

function Restore-Latest($Path) {
    $baks = Get-ChildItem "$Path.bak-*" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending
    if ($baks) { Copy-Item $baks[0].FullName $Path -Force; Write-Host "  restored from $($baks[0].Name)"; return $true }
    return $false
}
$cfg = Join-Path $ConfigDir "opencode.jsonc"
if (-not (Restore-Latest $cfg)) { Remove-Item $cfg -Force -ErrorAction SilentlyContinue; Write-Host "  kit config removed (no backup existed)" }
$restored = 0
Get-ChildItem (Join-Path $ConfigDir "agents\*.bak-*") -ErrorAction SilentlyContinue | ForEach-Object {
    $orig = $_.FullName.Substring(0, $_.FullName.IndexOf(".bak-"))
    Copy-Item $_.FullName $orig -Force; $restored++
}
if ($restored) { Write-Host "  agents restored from backups: $restored" }
Write-Host "  Remaining agents/skills in $ConfigDir are left as-is (they may be yours). Delete extras manually if needed."
Write-Host "Done. Fully restart OpenCode."
