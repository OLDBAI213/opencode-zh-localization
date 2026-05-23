# 01-core-opencode：本体汉化

这里放 OpenCode 本体层面的汉化和入口整理。

## 已收录内容

- `source/`：本次改过的 OpenCode 源码文件，保留原项目相对路径。
- `wrappers/`：当前命令行入口 wrapper，指向 E 盘 runtime。
- `config/opencode.json`：无密钥的基础配置，包含默认模型和默认中文主控智能体。

## 本体汉化重点

- 智能体名称按职责显示，不按英文代号直译。
- `opencode agent list` 显示中文名称和中文职责说明。
- TUI 智能体选择、补全、会话标题、运行页脚等位置使用中文职责名。
- 默认入口为 `主控调度员`。

## 现用 runtime

当前实际运行文件在：

```text
E:\AI\opencode\localization\runtime\opencode-current.exe
```

runtime 二进制不进仓库，只记录位置和构建状态。

