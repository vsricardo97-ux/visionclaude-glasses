# Prepara el "cerebro" (servidor del canal + sesión de Claude Code) en Windows, sin Mac.
# Uso, desde la raíz del repo:  powershell -ExecutionPolicy Bypass -File windows\setup-windows.ps1
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$channel = Join-Path $repo 'ClaudeVision\channel'
$session = Join-Path $repo 'session'

# El instalador oficial deja claude.exe en esta carpeta y no siempre la añade al PATH.
$env:Path += ";$env:USERPROFILE\.local\bin"
foreach ($tool in 'bun', 'claude') {
  if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
    throw "Falta '$tool'. Bun: https://bun.sh  ·  Claude Code: https://claude.com/claude-code"
  }
}

Push-Location $channel
bun install --frozen-lockfile
Pop-Location

New-Item -ItemType Directory -Force (Join-Path $session '.claude') | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding($false)

$bun = (Get-Command bun).Source -replace '\\', '/'
$server = (Join-Path $channel 'server.ts') -replace '\\', '/'
$mcp = @{
  mcpServers = @{
    visionclaude = @{
      command = $bun
      args    = @('run', $server)
      env     = @{ VISIONCLAUDE_NO_BROWSER = '1' }
    }
  }
} | ConvertTo-Json -Depth 6
[System.IO.File]::WriteAllText((Join-Path $session '.mcp.json'), $mcp, $utf8)

$settings = @{
  enabledMcpjsonServers = @('visionclaude')
  permissions = @{
    allow = @(
      'mcp__visionclaude__reply',
      'mcp__visionclaude__edit_message',
      'Read(~/.claude/channels/visionclaude/**)'
    )
  }
} | ConvertTo-Json -Depth 6
[System.IO.File]::WriteAllText((Join-Path $session '.claude\settings.local.json'), $settings, $utf8)

$claudeMd = Join-Path $session 'CLAUDE.md'
if (-not (Test-Path $claudeMd)) {
  Copy-Item (Join-Path $repo 'ClaudeVision\session-template\CLAUDE.md') $claudeMd
}

Write-Host ''
Write-Host 'Listo. Siguiente: powershell -ExecutionPolicy Bypass -File windows\start-windows.ps1'
Write-Host 'El token queda en %USERPROFILE%\.claude\channels\visionclaude\.channel-token'
