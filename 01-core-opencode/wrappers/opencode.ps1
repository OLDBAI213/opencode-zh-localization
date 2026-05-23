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
