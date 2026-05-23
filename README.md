# OpenCode 中文本地化整理仓库

这是本机 OpenCode 汉化工作的本地整理仓库，只用于归档、继续开发和以后准备提交材料；当前没有发布、没有推送远端。

## 当前状态

- 本体汉化：已把命令行、TUI 智能体显示、运行页脚、对话区智能体名称改成中文职责名。
- 皮肤汉化：已整理为老白工作台皮肤，插件目录改为老白命名，内部主题名暂时保留 `vault-tec` 以兼容加载。
- OMO 汉化：已整理 `oh-my-openagent` 的中文智能体职责名、命令入口和本地协作说明。
- 现用命令：在命令行输入 `opencode`，应打开当前汉化后的 OpenCode，并使用老白工作台皮肤。

## 目录分工

| 目录 | 用途 |
| --- | --- |
| `01-core-opencode/` | OpenCode 本体汉化：源码改动、入口 wrapper、基础配置 |
| `02-skin-oldbai-workbench/` | 老白工作台皮肤：插件、主题、TUI 加载配置 |
| `03-omo-openagent/` | OMO / oh-my-openagent 汉化：智能体职责名、命令、协作规则 |
| `tools/` | 本机检查和修复脚本 |
| `docs/` | 状态、映射、原项目工作说明 |
| `verification/` | 当前验收说明和后续证据落点 |

## 现用位置

- 当前可执行文件：`E:\AI\opencode\localization\runtime\opencode-current.exe`
- 命令入口：`E:\AI\npm-global\opencode.ps1`、`E:\AI\npm-global\opencode.cmd`、`E:\AI\npm-global\opencode`
- 活跃配置：`C:\Users\Administrator\.config\opencode`
- E 盘整理配置：`E:\AI\opencode\config`
- 活跃皮肤：`E:\AI\opencode\localization\plugins\oc-plugin-oldbai-workbench`

## 已知阻塞

本地化本身已通过检查；真实模型调用目前卡在凭证，表现为能进入 `主控调度员 · gpt-5.5`，但模型请求返回 `Invalid token`。复查还发现活跃配置里仍有明文凭证形态，未写入本仓库，后续需要确认后迁移到环境变量并轮换。

## 不放进仓库的内容

- 不放运行二进制：`*.exe`
- 不放缓存、依赖、构建产物：`node_modules/`、`dist/`、`cache/`、`tmp/`
- 不放密钥、token、个人认证文件
- 不放正在运行窗口锁住的旧 runtime
