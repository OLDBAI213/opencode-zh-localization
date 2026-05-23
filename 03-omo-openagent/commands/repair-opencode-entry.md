---
description: 一键修复 OpenCode 启动入口，防止 npm 后 opencode.exe 变回占位脚本。
agent: 主控调度员
model: aiwano/gpt-5.5
---
运行 `E:/AI/opencode/tools/repair-opencode-entry.ps1`，然后运行 `E:/AI/opencode/tools/check-opencode-health.ps1 -NoSmoke`。

要求：
- 只汇报是否修复、备份目录、当前版本、体检是否通过。
- 不输出 apiKey / token / secret 原文。
- 如果失败，说明缺少真实 Windows 二进制、wrapper 写入失败、还是 `opencode --version` 失败。
