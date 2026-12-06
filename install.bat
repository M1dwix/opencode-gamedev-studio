@echo off
setlocal EnableExtensions
chcp 65001 >nul
title OpenCode GameDev Studio — Installer
echo ============================================================
echo  OpenCode GameDev Studio - installer (Windows)
echo  Downloads: Node.js LTS, Git, Python, uv, OpenCode v2
echo  Then: agents + skills + config with backups
echo ============================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
if errorlevel 1 (
  echo.
  echo ERROR: installer failed. See messages above.
  echo Manual install guide: docs\01-install-opencode.md
  pause
  exit /b 1
)
echo.
echo Done. Open a NEW terminal, run: opencode
pause
exit /b 0
