# OpenCode 中文本地化

让 OpenCode（AI 编程工具）的界面说中文。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-0.1.0-blue.svg)](https://github.com/OLDBAI213/opencode-zh-localization/releases)

---

## 这是什么

OpenCode 默认界面是英文。本项目把它的核心界面汉化成中文，包括命令行、终端界面（TUI）、运行页脚和智能体显示名，并附带一个中文化的"老白工作台"皮肤。不改功能，只改语言。

## 汉化范围

- **OpenCode 本体**：命令行、TUI 智能体显示、运行页脚、对话区智能体名称 → 中文职责名
- **皮肤**：老白工作台皮肤，汉化后的 TUI 主题
- **OMO / oh-my-openagent**：中文智能体职责名、命令入口、本地协作说明

## 快速开始

```bash
# 安装汉化后的 OpenCode
# 应用补丁到 OpenCode 源码，或使用预构建入口
```

汉化改动和配置位于 `01-core-opencode/`，皮肤位于 `02-skin-oldbai-workbench/`。

## 目录

| 目录 | 用途 |
|------|------|
| `01-core-opencode/` | OpenCode 本体汉化：源码改动、入口 wrapper、配置 |
| `02-skin-oldbai-workbench/` | 老白工作台皮肤：插件、主题、TUI 加载配置 |
| `03-omo-openagent/` | OMO / oh-my-openagent 汉化 |
| `tools/` | 检查和修复脚本 |
| `docs/` | 状态、映射、说明 |

## License

MIT
