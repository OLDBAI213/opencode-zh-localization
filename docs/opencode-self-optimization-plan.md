# OpenCode 自优化当前状态

## 当前正式状态
- 正式入口：`E:\AI\opencode`。
- 当前 OpenCode 版本：`0.0.0-zh-local-202605230641`。
- 当前默认 agent：`主控调度员`。
- 当前正常前台 primary agent：只保留 `主控调度员`。
- 当前默认模型：`aiwano/gpt-5.5`。
- 当前小模型：`aiwano/gpt-5.4-mini`。
- 当前主要配置目录：`E:\AI\opencode\config`。
- 当前启动 wrapper：`E:\AI\npm-global\opencode.ps1` / `opencode.cmd` / `opencode`。

## 当前已接入能力
- 主控：完整 `oh-my-openagent`，前台只暴露 `主控调度员`。
- 流程：`Superpowers`。
- MCP：`websearch`、`context7`、`grep_app`、`lsp`、`ast_grep`、`playwright`。
- 后台终端：`opencode-pty`。
- 独立工作区工具：`opencode-worktree`。
- 用量观察：`opencode-quota`、`tokenscope`、`ccusage`。
- 备用模型子 agent：`快速备用模型`、`强力备用模型`。

## 重复执行入口
- 一键体检脚本：`E:\AI\opencode\tools\check-opencode-health.ps1`。
- 一键修复启动入口脚本：`E:\AI\opencode\tools\repair-opencode-entry.ps1`。
- OpenCode 命令：`check-opencode-health`。
- OpenCode 命令：`repair-opencode-entry`。
- 继续自优化命令：`continue-opencode-optimization`。
- 配置检查命令：`check-opencode-optimization`。

## 能力路由
| 场景 | 默认路线 |
| --- | --- |
| 正常需求沟通、方案、派工、收口 | `主控调度员` |
| 本地代码在哪里、调用链、配置位置 | `代码侦查员` / `lsp` / `ast_grep` |
| 外部文档、GitHub、库用法 | `资料检索员` / `context7` / `websearch` |
| 浏览器、前端、页面行为验证 | `playwright` |
| 长任务、开发服务、后台日志 | `opencode-pty`，Windows 优先 `pwsh` |
| 大任务深度执行 | `深度执行员` 作为 subagent |
| 已有计划逐项执行 | `计划执行员` 作为 subagent |
| 计划生成或计划审查 | `方案拆解员` / `方案顾问` / `方案挑错员` |
| 疑难架构、复杂判断 | `架构审查员` |
| DeepSeek 兜底或模型对照 | `快速备用模型` / `强力备用模型` 作为 subagent |
| 隔离 git 工作区 | `opencode-worktree` |
| 消耗和上下文分析 | `opencode-quota` / `tokenscope` / `ccusage` |

## 验证清单
- [x] `opencode --version` 返回 `0.0.0-zh-local-202605230641`。
- [x] `opencode debug config` 安全字段显示 `default_agent = 主控调度员`。
- [x] 正常前台 primary agent 只剩 `主控调度员`。
- [x] MCP 六项 connected：`websearch`、`context7`、`grep_app`、`lsp`、`ast_grep`、`playwright`。
- [x] 默认 `opencode run` 可返回固定 smoke 文本。
- [x] 主控可通过 task 调用子 agent。
- [x] `快速备用模型` 可作为子 agent 被主控调用。
- [x] `opencode-pty` 可用，Windows 命令优先用 `pwsh`。
- [x] `opencode-worktree` 入口可打开 TUI。

## 安全规则
- 不保存或输出完整 `opencode debug config`，它可能展开 provider key。
- 检查配置时只提取 agent、model、plugin、MCP、command 等非密钥字段。
- 不把 API key、token、secret 写入文档、日志、截图或报告。
- `opencode-mem` / `codemem` 当前不进入正式配置，原因是 Windows native 依赖不稳定。
- GPL / AGPL 项目默认只作为独立工具，不混入本地代码。

## 恢复入口
重启或断档后先读：
- `E:\AI\opencode\AGENTS.md`
- `E:\AI\opencode\docs\opencode-self-optimization-plan.md`
- `E:\AI\opencode\logs\opencode-self-optimization-log.md`

然后运行：
- `E:\AI\opencode\tools\check-opencode-health.ps1 -NoSmoke`
