# 超级小白产品上下文：给谁用、用来干什么、系统怎么配合

## 1. 给谁用

超级小白首先不是通用聊天机器人，也不是公开 SaaS 产品。

它首先服务 **老白本人**：一个在 Windows 本地环境里同时管理 Codex、Hermes/OpenCode、脚本、浏览器、飞书、GitHub、内容发布、配置迁移和长期自优化的高频 AI 工作流用户。

老白的真实需求不是“有一个会聊天的小白”，而是：

1. **连续性**：上次改到哪、为什么这么改、哪些坑踩过，下次不能重新问一遍。
2. **执行力**：不是只提建议，要能把任务拆成可执行动作，交给 Codex 或工具完成。
3. **判断力**：不能为了快就凑合，不能为了一个功能牺牲系统整体。
4. **学习力**：不能闭门造车；遇到复杂问题要查 GitHub、论文、官方文档、案例，再决定本地怎么做。
5. **纠错能力**：老白指出问题后，系统要知道错在哪里、属于哪类错误、如何避免复发。
6. **主控感**：老白只想跟一个入口说话，不想记每个 agent、skill、MCP、脚本怎么用。

## 2. 核心使用场景

### 场景 A：本地 AI 工程系统自优化

例子：OpenCode 配置、Hermes 技能、Codex 规则、MCP、agents、provider、TUI、token 工具。

流程：
1. 老白提出目标或指出问题。
2. 主控判断是配置、架构、bug、体验还是风险操作。
3. 读取本地记忆和项目规则。
4. 必要时派只读探索或外部研究。
5. 形成方案。
6. 交给 Codex 实施。
7. 主控验收结果并沉淀经验。

### 场景 B：复杂产品/架构方案

例子：超级小白、记忆系统、技能治理、工具总线、浏览器自动化、长期演化机制。

流程：
1. 先定义用户、场景、边界、成功标准。
2. 查外部成熟方案。
3. 先挑错，再设计。
4. 形成蓝图和实施 brief。
5. Codex 按 brief 干活。
6. 主控复核是否偏离原则。

### 场景 C：明确工程改造

例子：创建文件骨架、修配置、加脚本、整理 registry、写验证命令。

流程：
1. 主控给 Codex 明确读写范围。
2. Codex 实施。
3. Codex 给证据。
4. 主控判断能不能用。

### 场景 D：老白纠错/不满意

例子：老白说“太泛泛”“看不懂”“又停了”“你没研究”。

流程：
1. 先承认具体问题，不辩解。
2. 分类：报告失败、规则缺失、记忆缺失、方案过浅、工具误用、架构偏差。
3. 记录 observation。
4. 若重复出现，升级 candidate rule。
5. 有验证后写入 learned rule。

### 场景 E：外部学习和借鉴

例子：研究 MCP、LangGraph、Mem0、Agent Registry、skills-mcp、论文。

流程：
1. 先明确本地要解决的问题。
2. 查外部资料。
3. 提取机制，不照搬产品。
4. 写外部借鉴卡。
5. 决策：直接用、借机制、自研、暂缓、拒绝。

## 3. 系统大局：各部分怎么配合

```text
老白
  |
  v
单入口主控（理解目标、判断场景、查记忆、派工、收口）
  |
  +--> 记忆系统（规则、偏好、经验、外部借鉴、纠错）
  |
  +--> 场景路由器（直接做 / 探索 / 修复 / 审查 / 外部研究 / 风险确认）
  |
  +--> 能力目录（skills、commands、agents、MCP、脚本、外部工具）
  |
  +--> 执行层（Codex、fixer、工具、脚本、浏览器、飞书、GitHub）
  |
  +--> 观测账本（tool/model/handoff/guardrail/memory/eval 事件）
  |
  +--> 纠错系统（observation -> candidate -> verified -> deprecated）
  |
  v
老白短格式汇报（能不能用、改了什么、证据、还缺什么、要老白做什么）
```

主控不是所有活都自己干；主控负责判断、设计、派工、整合、验收。Codex 是主要实施者。

## 4. 记忆系统如何运行

### 4.1 记忆分层

| 层 | 存什么 | 不存什么 | 用途 |
| --- | --- | --- | --- |
| 短期状态 | 当前任务目标、临时判断、当前文件、当前阻塞 | 长期规则、密钥 | 当前任务连续性 |
| 长期规则 | 老白确认过的硬准则、项目规则、报告纪律 | 一次性情绪、临时日志 | 下次启动时还能遵守 |
| 用户偏好 | 老白稳定偏好：短报告、先挑错、不凑合、不闭门造车 | 单次抱怨原文 | 个性化和协作风格 |
| 已验证经验 | 修过的坑、有效做法、恢复入口、验证方法 | 没验证的猜测 | 避免重复踩坑 |
| 外部借鉴 | 来源、借什么、不借什么、本地适配、验证 | 纯链接收藏 | 防止闭门造车 |
| 纠错记录 | 症状、分类、候选规则、验证、废弃条件 | 永久化的冲动承诺 | 知错能改 |
| 事件账本 | 工具/模型/交接/护栏/记忆操作摘要 | 完整敏感输出 | 可追踪、可复盘 |

### 4.2 写入流程

```text
发生事件/老白纠错/任务完成
  -> 判断是否值得记
  -> 分类：偏好 / 规则 / 经验 / 外部借鉴 / 纠错 / 工具事件
  -> 检查禁止项：密钥、临时日志、运行态、未验证猜测
  -> 写入对应文件或保持为短期状态
  -> 标记 source、confidence、status、recall_trigger
```

### 4.3 召回流程

```text
新任务进入
  -> 生成任务入口四层合同
  -> 根据 task_type、project_boundary、source_of_truth 匹配记忆
  -> 默认只召回 3-5 条最相关短结构记忆
  -> 记忆作为候选证据，不直接覆盖用户当前要求
  -> 主控用当前目标和项目规则裁决
```

### 4.4 纠错运行流程

```text
老白指出问题
  -> 先解释问题是什么
  -> 分类：报告失败 / 规则缺失 / 记忆污染 / 工具误用 / 架构偏差 / 一次性偏差
  -> 写 observation
  -> 如果重复或影响系统边界，升级 candidate rule
  -> 用后续任务验证
  -> 有证据后升级 verified rule
  -> 过期、冲突、负担过大则 deprecated
```

## 5. 各子系统之间怎么连接

### 5.1 主控和记忆

- 主控读记忆：只读相关短结构，不全量灌入上下文。
- 主控写记忆：只写已分类、可复用、无敏感内容的结果。
- 记忆不直接命令主控，只提供证据。

### 5.2 主控和 Codex

- 主控给 Codex：目标、读写范围、禁止事项、实施顺序、验证方式、汇报格式。
- Codex 给主控：改了什么、文件、验证结果、风险。
- Codex 不负责重新定义产品方向。

### 5.3 主控和外部研究

- 主控提出本地问题。
- librarian/web 查外部资料。
- 研究结果必须写成“借什么、不借什么、本地怎么验”。
- 只有通过证据准入门，才进入方案。

### 5.4 主控和能力目录

- 主控先查能力目录，判断是否已有技能/工具/agent。
- 能力目录只保存元数据、触发条件、权限、证据要求。
- 真正执行时才加载具体 skill 或调用工具。

### 5.5 主控和工具/MCP

- MCP 只负责跨边界能力连接。
- 本地直接函数/脚本能解决的，不强行 MCP 化。
- 每次工具调用都记录 purpose、scope、summary、verification。

## 6. 当前方案缺口

### 6.1 已从日志和对话确认的老白高频场景

以下不是凭空猜的，来自 `E:/AI/opencode/logs/opencode-self-optimization-log.md` 和 OpenCode 会话搜索/读取结果。

| 高频场景 | 老白真实意图 | 系统必须怎么支持 | 证据线索 |
| --- | --- | --- | --- |
| 1. 本地 AI 工具配置和模型切换 | 让 Hermes/OpenCode/Codex 用正确模型、API、provider，并能验证 | 安全读取本地配置、避免泄露密钥、能判断可用/不可用、能重启或提醒重启 | MiMo/API 配置、多次 provider/base_url 修复、MiniMax quota 提示关闭 |
| 2. OpenCode 自优化和恢复 | 把 opencode 配置、插件、agents、MCP、skills 迁到 E 盘并可恢复 | 维护恢复计划、执行日志、配置验证、重启提示、旧残留清理 | `opencode-self-optimization-log.md` 记录迁移、Z.responses 修复、旧 OMO 清理 |
| 3. 单入口多智能体主控 | 老白只和一个入口说话，主控负责派工、整合、验证 | 前台只暴露 `主控调度员`；`老白主控备用`、`代码侦查员`、`修复执行员`、`老白审查员`、`架构审查员`、`资料检索员` 作为后台分工 | `single-entry-multi-agent-protocol.md` 和多次智能体解释会话 |
| 4. Hermes TUI / 皮肤 / 面板框架 | 做 Hermes 专属周边：可换皮肤、布局、形象、面板，未来可发布 GitHub | 先调研 Hermes 架构和协议，再设计独立 TUI 增强客户端、插件化面板、主题系统 | 会话 `ses_1b6396dd...`：Hermes TUI、Vault-Tec、面板系统、JSON-RPC 网关 |
| 5. GitHub 项目库和发布 | 本地研究和产出放到 `E:/AI/github`，以后能发布分享 | 项目边界、README/license、构建验证、git/GitHub 网络问题处理、发布前自检 | 会话中 `E:/AI/github/hermes-enhanced`、git push 网络失败、先弄好再发布 |
| 6. 浏览器自动化和内容发布 | 登录网页、发文章、多平台发布、Wechatsync、封面图等 | browser-automation 作为真工作流 skill，必须有账号/发布确认和证据 | skills 审查：browser-automation/content-marketing/github-operations 是真工作流 |
| 7. 飞书相关能力 | 监控飞书连接、飞书面板、用 lark-cli 或飞书 skill 做实际操作 | 飞书不从 Hermes TUI 网关拿数据；要走 lark-cli/飞书技能，明确权限和风险 | TUI 会话中确认 Feishu 与 tui_gateway 独立，飞书面板需直接调 lark-cli |
| 8. 技能治理 | Hermes skills 很多，但要知道哪些真有用、哪些该压缩/归档 | skills inventory、四分类治理、capability catalog、渐进加载 | `hermes-skills-inventory-v1.md`、`hermes-local-skills-audit-v1.md` |
| 9. 诊断/Doctor/Readiness | 不想靠感觉判断“应该能用”，要知道 ready/warning/blocked | Doctor + dry-run + readiness，配置/provider/MCP/skills/memory 安全检查 | `hermes-next-10-upgrades.md` 第 9 项、opencode 多次复查日志 |
| 10. 报告和协作纠错 | 老白不接受泛泛报告、一步一停、没证据、看不懂 | 短格式、先挑错、证据先行、被纠错后写 observation/candidate rule | 当前会话多次纠错：“太泛泛”“没研究”“不要一步干一步停一步” |

### 6.2 这些场景对超级小白的产品要求

1. **它必须是老白本地工作流主控**，不是通用聊天产品。
2. **它必须懂配置和恢复**：provider、model、MCP、agents、skills、TUI、日志、重启边界。
3. **它必须懂工程产出**：本地项目库、GitHub 发布、TypeScript/Python/脚本、验证命令。
4. **它必须懂 UI/TUI 产品思维**：布局、皮肤、面板、用户混淆、原生 TUI 共存、插件化。
5. **它必须懂外部连接边界**：飞书、浏览器、GitHub、股票/API、网页发布都需要权限和证据。
6. **它必须有记忆和纠错闭环**：老白反复纠正的行为要能沉淀，不靠“下次注意”。
7. **它必须能把活交给 Codex**：方案要能变成读写范围、实施顺序、验证口径。

### 6.3 仍然缺口

1. 历史会话搜索能看到多个关键场景，但不是所有旧会话都能按项目路径列出；需要后续继续按关键词补查。
2. Hermes 当前真实代码结构已在旧会话拆过，但本轮没有重新读完整源码；后续具体实现前要让 Codex/探索 agent 再核实。
3. 记忆系统第一阶段还是文件骨架，不是自动检索服务。
4. readiness 先是手动检查合同，不是完整自动化 doctor。

这些缺口不能掩盖，必须作为下一步研究/实施前置。

## 7. 对 Codex 方案的影响

给 Codex 的实施方案必须补上：

1. 目标用户是老白，不是泛用用户。
2. 核心场景是本地 AI 工程系统、复杂方案、明确工程改造、纠错、外部学习。
3. 记忆系统必须按写入、召回、纠错、废弃四段运行。
4. 主控、Codex、记忆、能力目录、工具账本之间必须有连接合同。
5. 第一阶段只落骨架，不能伪装成完整智能体。

## 8. 老白高频场景到系统模块的映射

| 场景 | 入口合同 | 记忆 | 能力目录 | 工具/执行 | 观测/验收 |
| --- | --- | --- | --- | --- | --- |
| 模型/API/配置切换 | config/risky | provider 历史、有效 base_url、密钥禁写规则 | config-check、doctor | 读配置、验证模型列表、必要时重启 | JSON 校验、非密钥字段、可用/不可用 |
| opencode 自优化 | architecture/config | 恢复计划、执行日志、旧坑 | agents、MCP、skills、commands | Codex 改文件，主控验收 | debug 摘要、mcp/agent list、重启提示 |
| Hermes TUI 周边 | product/ui/research | 用户偏好、TUI 决策、协议调查 | Hermes connector、theme、panel plugins | Codex 实现 TS/Ink，浏览器/终端验证 | 编译、截图/终端捕获、协议连通 |
| GitHub 项目发布 | risky/github | 项目库规则、发布前检查 | github-operations、publish command | git/gh/npm 文档 | 构建、README、license、push 结果 |
| 飞书面板/能力 | integration/risky | 飞书连接边界、权限确认 | lark-cli/lark skills | lark-cli、飞书 API | 只读/发送确认、结果链接/截图 |
| 浏览器发布 | browser/risky | 平台坑位、账号状态 | browser-automation、content-marketing | Playwright/CDP/Wechatsync | 发布 URL、截图、失败摘要 |
| 纠错和报告 | correction | observations/corrections/learned-rules | report discipline | 主控修正，不一定派工 | 是否下次改善，规则是否可废弃 |
