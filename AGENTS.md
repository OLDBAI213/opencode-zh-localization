# 仓库规则

这个仓库只整理 OpenCode 中文本地化成果，不是发布仓库。

## 分区规则

- `01-core-opencode/`：只放 OpenCode 本体相关改动。
- `02-skin-oldbai-workbench/`：只放皮肤、主题、皮肤插件相关改动。
- `03-omo-openagent/`：只放 OMO / oh-my-openagent 智能体、命令、协作配置相关改动。
- `tools/`：只放本机检查、修复、迁移脚本。
- `docs/`：只放状态、映射、验收和交接说明。

## 工作规则

- 不提交密钥、token、认证文件和 debug config 原文。
- 不把 `*.exe`、`node_modules/`、缓存、构建产物放进仓库。
- 更新一类汉化时，只改对应分区，并同步更新 `docs/STATUS-2026-05-23.md` 或新的状态文件。
- 任何声称“命令行输入 opencode 可用”的改动，都要跑 `tools/check-opencode-health.ps1 -NoSmoke`。
