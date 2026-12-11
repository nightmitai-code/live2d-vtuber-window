@echo off
chcp 65001 >nul
title Live2D VTuber Window
REM ============================================================
REM Live2D VTuber Window launcher (Windows)
REM Put this file in the repository root (next to package.json)
REM and double-click it. It starts the dev server in the
REM background if needed, then opens Chrome in app mode at
REM http://localhost:5173/?vtuber=1 — a small window with
REM only the character, no Studio UI.
REM Opening expression: change ?vtuber=1 to e.g.
REM ?vtuber=1&expr=happy (default, happy, focused, amused,
REM sleepy, shy, surprised, smug, sad).
REM ============================================================
cd /d %~dp0

REM 1. Start the dev server in the background if port 5173 is not serving yet
powershell -NoProfile -Command "$c = Test-NetConnection -ComputerName localhost -Port 5173 -WarningAction SilentlyContinue; if (-not $c.TcpTestSucceeded) { Start-Process cmd -ArgumentList '/c npm run dev' -WindowStyle Minimized }"

REM 2. Wait for the server, up to 30 seconds
powershell -NoProfile -Command "for ($i=0; $i -lt 30; $i++) { try { $r = Invoke-WebRequest -Uri 'http://localhost:5173/' -UseBasicParsing -TimeoutSec 2; if ($r.StatusCode -eq 200) { exit 0 } } catch { Start-Sleep -Seconds 1 } }"

REM 3. Open the VTuber floating window (standalone Chrome app window)
start "" chrome --app="http://localhost:5173/?vtuber=1" --window-size=480,720 --window-position=1400,150
