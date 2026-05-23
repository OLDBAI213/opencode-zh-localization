---
description: 一键体检 OpenCode：入口、默认 agent、插件、MCP、模型、基础运行。
agent: 主控调度员
model: aiwano/gpt-5.5
---
运行 `E:/AI/opencode/tools/check-opencode-health.ps1 -Full`，只汇报通过/失败和失败项。

要求：
- 不输出完整 `opencode debug config`。
- 不输出 apiKey / token / secret 原文。
- 如果失败，说明是入口、agent、MCP、插件、PTY、Playwright、DeepSeek 中哪一类失败。
- 最后用中文短格式汇报。
