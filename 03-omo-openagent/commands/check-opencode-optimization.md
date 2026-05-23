---
description: 检查 opencode 配置、MCP、agents、skills 是否正常。
agent: 主控调度员
model: aiwano/gpt-5.5
---
检查老白 opencode 自优化状态：$ARGUMENTS

必须检查：
- opencode 配置 JSON 是否合法
- opencode mcp list 是否能看到 context7 和 grep_app
- opencode agent list 是否能看到 主控调度员，且 老白主控备用 只作为 subagent 保留
- 如需检查 opencode debug config，只能提取 default_agent、model、small_model、provider 名、plugin 来源、commands 等非密钥字段；不要读取、保存或汇报 apiKey / token / secret 原文
- E:/AI/opencode/docs/opencode-self-optimization-plan.md 是否存在
- E:/AI/opencode/logs/opencode-self-optimization-log.md 是否存在

把检查结果追加到：
- E:/AI/opencode/logs/opencode-self-optimization-log.md

最后只用中文短格式汇报。
