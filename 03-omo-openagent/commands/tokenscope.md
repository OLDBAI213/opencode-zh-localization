---
description: Analyze token usage across the current OpenCode session.
---

Call the tokenscope tool directly without delegating to other agents.
Leave sessionID unset unless the user explicitly asked to analyze a different session.
Use limitMessages=3 and includeSubagents=true unless the user asks for a narrower report.
Then read token-usage-output.txt and summarize the key findings in Chinese.
