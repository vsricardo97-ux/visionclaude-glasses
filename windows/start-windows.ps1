# Arranca Claude Code con el canal de las gafas. Deja esta ventana abierta mientras uses las gafas.
$ErrorActionPreference = 'Stop'
$session = Join-Path (Split-Path -Parent $PSScriptRoot) 'session'
if (-not (Test-Path $session)) { throw 'Ejecuta antes windows\setup-windows.ps1' }
Set-Location $session
claude --dangerously-load-development-channels server:visionclaude
