# 03-omo-openagent：OMO 汉化

这里放 OMO / oh-my-openagent 相关汉化和本机协作配置。

## 已收录内容

- `config/oh-my-openagent.jsonc`：智能体职责中文名、模型分配、并发配置。
- `agents/`：本机 oldbai 系列智能体说明。
- `commands/`：本机命令入口，已把默认主控改成中文职责名。
- `docs/`：单入口多智能体协议；旧的小白/Hermes 产品上下文已移出，避免误导 OpenCode 汉化维护。

## 命名原则

OMO 内部代号不直接展示给老白，界面上按职责显示：

- `sisyphus` -> `主控调度员`
- `hephaestus` -> `深度执行员`
- `prometheus` -> `方案拆解员`
- `oracle` -> `架构审查员`
- `momus` -> `方案挑错员`
- `metis` -> `方案顾问`
- `atlas` -> `计划执行员`
- `explore` -> `快速搜代码员`
- `librarian` -> `资料检索员`
