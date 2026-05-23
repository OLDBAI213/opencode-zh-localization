param(
  [switch]$Full,
  [switch]$NoSmoke
)

$ErrorActionPreference = "Continue"

$ExpectedMcp = @("websearch", "context7", "grep_app", "lsp", "ast_grep", "playwright")
$ExpectedPrimary = "主控调度员"
$ExpectedModel = "aiwano/gpt-5.5"
$ExpectedSmallModel = "aiwano/gpt-5.4-mini"
$ExpectedPlugins = @("oh-my-openagent", "opencode-pty", "@slkiser/opencode-quota", "@ramtinj95/opencode-tokenscope")
$GlobalRoot = "E:\AI\npm-global"
$WrapperPath = Join-Path $GlobalRoot "opencode.ps1"
$LocalizedExe = "E:\AI\opencode\localization\runtime\opencode-current.exe"
$LegacyLocalizedExe = "E:\AI\opencode\localization\runtime\opencode.exe"
$ActiveTuiConfig = "C:\Users\Administrator\.config\opencode\tui.json"
$SkinPluginPath = "E:\AI\opencode\localization\plugins\oc-plugin-oldbai-workbench"
$RealExeBaseline = Join-Path $GlobalRoot "node_modules\opencode-ai\node_modules\opencode-windows-x64-baseline\bin\opencode.exe"
$RealExeModern = Join-Path $GlobalRoot "node_modules\opencode-ai\node_modules\opencode-windows-x64\bin\opencode.exe"
$PlaceholderExe = Join-Path $GlobalRoot "node_modules\opencode-ai\bin\opencode.exe"

$results = New-Object System.Collections.Generic.List[object]

function Add-Check {
  param(
    [string]$Name,
    [bool]$Ok,
    [string]$Detail = ""
  )
  $script:results.Add([pscustomobject]@{
    Check = $Name
    Ok = $Ok
    Detail = $Detail
  }) | Out-Null
}

function Strip-Ansi {
  param([string]$Text)
  if ($null -eq $Text) { return "" }
  return (($Text -replace "`e\[[0-9;?]*[ -/]*[@-~]", "") -replace "sk-[A-Za-z0-9_\-]+", "[REDACTED]")
}

$realExe = if (Test-Path -LiteralPath $LocalizedExe) { $LocalizedExe } elseif (Test-Path -LiteralPath $LegacyLocalizedExe) { $LegacyLocalizedExe } elseif (Test-Path -LiteralPath $RealExeBaseline) { $RealExeBaseline } elseif (Test-Path -LiteralPath $RealExeModern) { $RealExeModern } else { "" }
Add-Check "real opencode binary exists" ($realExe -ne "") $realExe
if ($realExe) {
  $realSize = (Get-Item -LiteralPath $realExe).Length
  Add-Check "real opencode binary is not placeholder" ($realSize -gt 1000000) "$realSize bytes"
}

Add-Check "opencode wrapper exists" (Test-Path -LiteralPath $WrapperPath) $WrapperPath
if (Test-Path -LiteralPath $WrapperPath) {
  $wrapperText = Get-Content -LiteralPath $WrapperPath -Raw
  Add-Check "wrapper points to real binary" ($wrapperText -match "localization\\runtime\\opencode-current.exe" -or $wrapperText -match "localization\\runtime\\opencode.exe" -or $wrapperText -match "opencode-windows-x64") "opencode.ps1"
  Add-Check "wrapper loads user env keys without printing" ($wrapperText -match "AIWANO_API_KEY" -and $wrapperText -match "DEEPSEEK_API_KEY") "env bootstrap present"
}

if (Test-Path -LiteralPath $PlaceholderExe) {
  $binSize = (Get-Item -LiteralPath $PlaceholderExe).Length
  $wrapperBypassesShim = (Test-Path -LiteralPath $WrapperPath) -and ((Get-Content -LiteralPath $WrapperPath -Raw) -match "localization\\runtime\\opencode-current.exe|localization\\runtime\\opencode.exe|opencode-windows-x64")
  Add-Check "bin shim is safe or bypassed" ($binSize -gt 1000000 -or $wrapperBypassesShim) "$binSize bytes"
}

Add-Check "tui config exists" (Test-Path -LiteralPath $ActiveTuiConfig) $ActiveTuiConfig
if (Test-Path -LiteralPath $ActiveTuiConfig) {
  try {
    $tuiConfig = Get-Content -LiteralPath $ActiveTuiConfig -Raw | ConvertFrom-Json
    $tuiPluginsText = ($tuiConfig.plugin | ConvertTo-Json -Depth 8 -Compress)
    Add-Check "skin internal theme configured" ($tuiConfig.theme -eq "vault-tec") "internal theme: $($tuiConfig.theme)"
    Add-Check "skin plugin path configured" ($tuiPluginsText -match "E:/AI/opencode/localization/plugins/oc-plugin-oldbai-workbench") "oldbai workbench plugin"
  } catch {
    Add-Check "tui config parses" $false $_.Exception.Message
  }
}

Add-Check "skin plugin exists" (Test-Path -LiteralPath $SkinPluginPath) $SkinPluginPath
if (Test-Path -LiteralPath $SkinPluginPath) {
  $skinFiles = @("tui.tsx", "tips.tsx", "settings-dialog.tsx", "context.tsx", "server.ts", "prompt.txt", "README.md") | ForEach-Object { Join-Path $SkinPluginPath $_ }
  $skinText = ($skinFiles | Where-Object { Test-Path -LiteralPath $_ } | ForEach-Object { Get-Content -LiteralPath $_ -Raw }) -join "`n"
  $legacyContextPrefix = "PIP" + "BOY"
  $foreignSkinLabels = @(
    "Vault" + "-Tec",
    $legacyContextPrefix,
    "PIP" + "-BOY",
    "Pip" + "Boy",
    "Vault 提示",
    "Vault 侧边栏",
    "VT-OS",
    "VAULT-TEC",
    "核爆",
    "Overseer",
    "Pip-Boy",
    "RobCo",
    "V\.A\.T\.S",
    "Vault 101"
  ) -join "|"
  Add-Check "skin visible brand is oldbai" ($skinText -match "老白 AI 工作台" -and $skinText -match "老白工作台设置" -and $skinText -match "老白提示") "老白工作台"
  Add-Check "skin debug logs removed" ($skinText -notmatch "console\.(log|warn|error)|\[$legacyContextPrefix\]") "no terminal debug spam"
  Add-Check "skin foreign visible labels removed" ($skinText -cnotmatch $foreignSkinLabels) "internal theme name may still be vault-tec"
}

$version = ""
try {
  $version = Strip-Ansi ((& opencode --version 2>&1) | Out-String).Trim()
  Add-Check "opencode command runs" ($LASTEXITCODE -eq 0 -and $version.Length -gt 0) $version
} catch {
  Add-Check "opencode command runs" $false $_.Exception.Message
}

$cfg = $null
try {
  $raw = & opencode debug config 2>$null | Out-String
  $cfg = $raw | ConvertFrom-Json
  Add-Check "debug config parses" $true "safe fields only"
} catch {
  Add-Check "debug config parses" $false $_.Exception.Message
}

if ($cfg) {
  $agentNames = @($cfg.agent.PSObject.Properties.Name)
  $primaryAgents = @($cfg.agent.PSObject.Properties | Where-Object { $_.Value.mode -eq "primary" } | ForEach-Object { $_.Name })
  $plugins = @()
  foreach ($p in @($cfg.plugin)) {
    if ($p -is [array]) { $plugins += [string]$p[0] } else { $plugins += [string]$p }
  }
  $mcpNames = if ($cfg.mcp) { @($cfg.mcp.PSObject.Properties.Name) } else { @() }

  Add-Check "default agent is single front door" ($cfg.default_agent -eq $ExpectedPrimary) $cfg.default_agent
  Add-Check "default agent exists" ($agentNames -contains $ExpectedPrimary) $ExpectedPrimary
  Add-Check "only one primary agent" ($primaryAgents.Count -eq 1 -and $primaryAgents[0] -eq $ExpectedPrimary) ($primaryAgents -join ", ")
  Add-Check "default model" ($cfg.model -eq $ExpectedModel) $cfg.model
  Add-Check "small model" ($cfg.small_model -eq $ExpectedSmallModel) $cfg.small_model

  foreach ($m in $ExpectedMcp) {
    Add-Check "mcp configured: $m" ($mcpNames -contains $m) ($mcpNames -join ", ")
  }

  foreach ($needle in $ExpectedPlugins) {
    $hasPlugin = @($plugins | Where-Object { $_ -match [regex]::Escape($needle) }).Count -gt 0
    Add-Check "plugin configured: $needle" $hasPlugin ($plugins -join ", ")
  }
}

try {
  $mcpText = Strip-Ansi ((& opencode mcp list 2>&1) | Out-String)
  foreach ($m in $ExpectedMcp) {
    Add-Check "mcp connected: $m" ($mcpText -match [regex]::Escape($m) -and $mcpText -match "(connected|已连接)") $m
  }
} catch {
  Add-Check "mcp list runs" $false $_.Exception.Message
}

if (-not $NoSmoke) {
  try {
    $smoke = Strip-Ansi ((& opencode run "Reply exactly HEALTH_SMOKE_OK. No extra text." 2>&1) | Out-String)
    Add-Check "default opencode run" ($smoke -match "HEALTH_SMOKE_OK") "HEALTH_SMOKE_OK"
  } catch {
    Add-Check "default opencode run" $false $_.Exception.Message
  }
}

if ($Full) {
  try {
    $delegate = Strip-Ansi ((& opencode run "Use the task tool to ask 快速执行员 to reply exactly HEALTH_SUBAGENT_OK. Then reply exactly HEALTH_PARENT_SUBAGENT_OK only if the subagent returned HEALTH_SUBAGENT_OK." 2>&1) | Out-String)
    Add-Check "subagent delegation" ($delegate -match "HEALTH_PARENT_SUBAGENT_OK") "快速执行员"
  } catch {
    Add-Check "subagent delegation" $false $_.Exception.Message
  }

  try {
    $deepseek = Strip-Ansi ((& opencode run "Use task to ask 快速备用模型 only this: Reply exactly HEALTH_DEEPSEEK_OK. Then summarize the exact subagent result in one line." 2>&1) | Out-String)
    Add-Check "deepseek subagent" ($deepseek -match "HEALTH_DEEPSEEK_OK") "快速备用模型"
  } catch {
    Add-Check "deepseek subagent" $false $_.Exception.Message
  }

  try {
    $pty = Strip-Ansi ((& opencode run "Use pty_spawn to run pwsh -NoProfile -Command `"Write-Output HEALTH_PTY_OK`". Then use pty_read to confirm HEALTH_PTY_OK. If a session remains, pty_kill cleanup=true. Reply exactly HEALTH_PTY_OK only if confirmed." 2>&1) | Out-String)
    Add-Check "pty tool smoke" ($pty -match "HEALTH_PTY_OK") "pwsh"
  } catch {
    Add-Check "pty tool smoke" $false $_.Exception.Message
  }

  try {
    $url = "data:text/html,%3Chtml%3E%3Chead%3E%3Ctitle%3EHEALTH_PLAYWRIGHT_OK%3C/title%3E%3C/head%3E%3Cbody%3EHEALTH_PLAYWRIGHT_OK%3C/body%3E%3C/html%3E"
    $pw = Strip-Ansi ((& opencode run "Use the playwright MCP browser tool to navigate to this URL: $url . Read the page title. Reply exactly HEALTH_PLAYWRIGHT_OK only if the title is HEALTH_PLAYWRIGHT_OK." 2>&1) | Out-String)
    Add-Check "playwright mcp smoke" ($pw -match "HEALTH_PLAYWRIGHT_OK") "browser title"
  } catch {
    Add-Check "playwright mcp smoke" $false $_.Exception.Message
  }
}

$failed = @($results | Where-Object { -not $_.Ok })
$status = if ($failed.Count -eq 0) { "PASS" } else { "FAIL" }

Write-Host "OpenCode Health: $status"
Write-Host "Time: $((Get-Date).ToString('yyyy-MM-dd HH:mm:ss'))"
Write-Host ""
$results | Sort-Object Ok, Check | Format-Table Check, Ok, Detail -AutoSize

if ($failed.Count -gt 0) {
  Write-Host ""
  Write-Host "Failed checks:"
  $failed | Format-Table Check, Detail -AutoSize
  exit 1
}

exit 0
