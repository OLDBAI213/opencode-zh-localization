param(
  [switch]$CheckOnly
)

$ErrorActionPreference = "Stop"

$GlobalRoot = "E:\AI\npm-global"
$WrapperPs1 = Join-Path $GlobalRoot "opencode.ps1"
$WrapperCmd = Join-Path $GlobalRoot "opencode.cmd"
$WrapperSh = Join-Path $GlobalRoot "opencode"
$LocalizedExe = "E:\AI\opencode\localization\runtime\opencode-current.exe"
$LegacyLocalizedExe = "E:\AI\opencode\localization\runtime\opencode.exe"
$BaselineExe = Join-Path $GlobalRoot "node_modules\opencode-ai\node_modules\opencode-windows-x64-baseline\bin\opencode.exe"
$ModernExe = Join-Path $GlobalRoot "node_modules\opencode-ai\node_modules\opencode-windows-x64\bin\opencode.exe"
$FallbackExe = Join-Path $GlobalRoot "node_modules\opencode-ai\bin\opencode.exe"

function Get-RealExe {
  if (Test-Path -LiteralPath $LocalizedExe) { return $LocalizedExe }
  if (Test-Path -LiteralPath $LegacyLocalizedExe) { return $LegacyLocalizedExe }
  if (Test-Path -LiteralPath $BaselineExe) { return $BaselineExe }
  if (Test-Path -LiteralPath $ModernExe) { return $ModernExe }
  if (Test-Path -LiteralPath $FallbackExe) { return $FallbackExe }
  return ""
}

function Test-Wrapper {
  $realExe = Get-RealExe
  $ps1Text = if (Test-Path -LiteralPath $WrapperPs1) { Get-Content -LiteralPath $WrapperPs1 -Raw } else { "" }
  $cmdText = if (Test-Path -LiteralPath $WrapperCmd) { Get-Content -LiteralPath $WrapperCmd -Raw } else { "" }
  $shText = if (Test-Path -LiteralPath $WrapperSh) { Get-Content -LiteralPath $WrapperSh -Raw } else { "" }
  $realSize = if ($realExe -and (Test-Path -LiteralPath $realExe)) { (Get-Item -LiteralPath $realExe).Length } else { 0 }

  [pscustomobject]@{
    RealExe = $realExe
    RealExeLooksValid = ($realSize -gt 1000000)
    Ps1Ok = (($ps1Text -match "localization\\runtime\\opencode-current.exe" -or $ps1Text -match "localization\\runtime\\opencode.exe" -or $ps1Text -match "opencode-windows-x64") -and $ps1Text -match "AIWANO_API_KEY" -and $ps1Text -match "DEEPSEEK_API_KEY")
    CmdOk = ($cmdText -match "localization\\runtime\\opencode-current.exe" -or $cmdText -match "localization\\runtime\\opencode.exe" -or $cmdText -match "opencode-windows-x64")
    ShOk = ($shText -match "localization/runtime/opencode-current.exe" -or $shText -match "localization/runtime/opencode.exe" -or $shText -match "opencode-windows-x64")
    RealExeBytes = $realSize
  }
}

$status = Test-Wrapper

if ($CheckOnly) {
  $status | Format-List
  if (-not ($status.RealExeLooksValid -and $status.Ps1Ok -and $status.CmdOk -and $status.ShOk)) { exit 1 }
  exit 0
}

if (-not $status.RealExeLooksValid) {
  throw "No valid OpenCode Windows binary found under $GlobalRoot"
}

$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$backupDir = "E:\AI\opencode\backups\entry-repair-$stamp"
New-Item -ItemType Directory -Path $backupDir -Force | Out-Null

foreach ($path in @($WrapperPs1, $WrapperCmd, $WrapperSh)) {
  if (Test-Path -LiteralPath $path) {
    Copy-Item -LiteralPath $path -Destination (Join-Path $backupDir (Split-Path $path -Leaf)) -Force
  }
}

$ps1Content = @'
#!/usr/bin/env pwsh
$basedir=Split-Path $MyInvocation.MyCommand.Definition -Parent

$realExe = "E:\AI\opencode\localization\runtime\opencode-current.exe"
if (-not (Test-Path -LiteralPath $realExe)) {
  $realExe = "E:\AI\opencode\localization\runtime\opencode.exe"
}
if (-not (Test-Path -LiteralPath $realExe)) {
  $realExe = Join-Path $basedir "node_modules/opencode-ai/node_modules/opencode-windows-x64-baseline/bin/opencode.exe"
}
if (-not (Test-Path -LiteralPath $realExe)) {
  $realExe = Join-Path $basedir "node_modules/opencode-ai/node_modules/opencode-windows-x64/bin/opencode.exe"
}
if (-not (Test-Path -LiteralPath $realExe)) {
  $realExe = Join-Path $basedir "node_modules/opencode-ai/bin/opencode.exe"
}

foreach ($name in @("AIWANO_API_KEY", "DEEPSEEK_API_KEY", "OMO_SEND_ANONYMOUS_TELEMETRY", "OMO_DISABLE_POSTHOG")) {
  if (-not [Environment]::GetEnvironmentVariable($name, "Process")) {
    $value = [Environment]::GetEnvironmentVariable($name, "User")
    if ($value) {
      [Environment]::SetEnvironmentVariable($name, $value, "Process")
    }
  }
}

$env:OPENCODE_LANG = "zh"
$env:LANG = "zh_CN.UTF-8"

if ($MyInvocation.ExpectingInput) {
  $input | & $realExe $args
} else {
  & $realExe $args
}
exit $LASTEXITCODE
'@

$cmdContent = @'
@ECHO off
GOTO start
:find_dp0
SET dp0=%~dp0
EXIT /b
:start
SETLOCAL
CALL :find_dp0
IF EXIST "E:\AI\opencode\localization\runtime\opencode-current.exe" (
  "E:\AI\opencode\localization\runtime\opencode-current.exe" %*
) ELSE IF EXIST "E:\AI\opencode\localization\runtime\opencode.exe" (
  "E:\AI\opencode\localization\runtime\opencode.exe" %*
) ELSE IF EXIST "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64-baseline\bin\opencode.exe" (
  "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64-baseline\bin\opencode.exe" %*
) ELSE IF EXIST "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64\bin\opencode.exe" (
  "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64\bin\opencode.exe" %*
) ELSE (
  "%dp0%\node_modules\opencode-ai\bin\opencode.exe" %*
)
'@

$shContent = @'
#!/bin/sh
basedir=$(dirname "$(echo "$0" | sed -e 's,\\,/,g')")

case `uname` in
    *CYGWIN*|*MINGW*|*MSYS*)
        if command -v cygpath > /dev/null 2>&1; then
            basedir=`cygpath -w "$basedir"`
        fi
    ;;
esac

if [ -x "E:/AI/opencode/localization/runtime/opencode-current.exe" ]; then
  exec "E:/AI/opencode/localization/runtime/opencode-current.exe" "$@"
elif [ -x "E:/AI/opencode/localization/runtime/opencode.exe" ]; then
  exec "E:/AI/opencode/localization/runtime/opencode.exe" "$@"
elif [ -x "$basedir/node_modules/opencode-ai/node_modules/opencode-windows-x64-baseline/bin/opencode.exe" ]; then
  exec "$basedir/node_modules/opencode-ai/node_modules/opencode-windows-x64-baseline/bin/opencode.exe" "$@"
elif [ -x "$basedir/node_modules/opencode-ai/node_modules/opencode-windows-x64/bin/opencode.exe" ]; then
  exec "$basedir/node_modules/opencode-ai/node_modules/opencode-windows-x64/bin/opencode.exe" "$@"
else
  exec "$basedir/node_modules/opencode-ai/bin/opencode.exe" "$@"
fi
'@

Set-Content -LiteralPath $WrapperPs1 -Value $ps1Content -Encoding UTF8
Set-Content -LiteralPath $WrapperCmd -Value $cmdContent -Encoding ASCII
Set-Content -LiteralPath $WrapperSh -Value $shContent -Encoding ASCII

$after = Test-Wrapper
$version = (& opencode --version 2>&1 | Out-String).Trim()

[pscustomobject]@{
  Status = "repaired"
  BackupDir = $backupDir
  Version = $version
  RealExe = $after.RealExe
  RealExeLooksValid = $after.RealExeLooksValid
  Ps1Ok = $after.Ps1Ok
  CmdOk = $after.CmdOk
  ShOk = $after.ShOk
} | Format-List

if (-not ($after.RealExeLooksValid -and $after.Ps1Ok -and $after.CmdOk -and $after.ShOk -and $version)) {
  exit 1
}

exit 0
