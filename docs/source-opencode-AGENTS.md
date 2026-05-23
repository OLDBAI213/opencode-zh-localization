# OpenCode Project Notes

## Purpose
- This directory is the local OpenCode home on E drive.
- Treat `E:\AI\opencode\config` as the main configuration source.
- Most C drive OpenCode paths are links or migrated copies that point back here.
- Keep this setup practical: improve delivery, verification, project context, browser checks, background tasks, and usage visibility.

## Current Working Setup
- Default agent: `主控调度员`.
- Default model: `aiwano/gpt-5.5`.
- Small model: `aiwano/gpt-5.4-mini`.
- Main config files:
  - `E:\AI\opencode\config\opencode.jsonc`
  - `E:\AI\opencode\config\opencode.json`
  - `E:\AI\opencode\config\tui.json`
- Startup wrapper:
  - `E:\AI\npm-global\opencode.ps1`
  - `E:\AI\npm-global\opencode.cmd`
  - `E:\AI\npm-global\opencode`

## Installed Capabilities
- `oh-my-openagent`: full OMO multi-agent workflow; use it as the normal main workflow layer.
- `Superpowers`: planning, debugging, verification, handoff, and stronger work discipline.
- `websearch`: web search when current outside information is needed.
- `context7`: library and framework documentation lookup.
- `grep_app`: remote code search.
- `lsp`: local code understanding through language-server style tools.
- `ast_grep`: structural code search.
- `playwright`: browser/page testing through MCP.
- `opencode-pty`: long-running terminal sessions and background command output.
- `opencode-worktree`: standalone git worktree manager for isolated project work.
- `opencode-quota`, `tokenscope`, `ccusage`: token, session, and usage visibility.
- `快速备用模型` and `强力备用模型`: optional DeepSeek agents; do not make them the default unless explicitly requested.

## Agent Switch Page
- The switch page should show only one normal user-facing primary agent: `主控调度员`.
- `主控调度员` is the communicator, planner, dispatcher, and final verifier.
- Do not expose older or specialist agents as primary choices unless the user explicitly asks for a separate entry.
- Specialist roles stay behind the primary agent as subagents:
  - `深度执行员`: deeper autonomous execution for complex work.
  - `计划执行员`: executes an existing todo list until complete.
  - `方案拆解员`: builds plans; not the normal chat entry.
  - `老白主控备用`: older custom fallback logic, kept as subagent only.
  - `快速备用模型` and `强力备用模型`: backup model comparison or fallback only.
  - `快速执行员`: focused executor.
  - `代码侦查员`: local code search.
  - `资料检索员`: external docs, GitHub examples, library internals.
  - `架构审查员`: hard read-only reasoning.
  - `方案挑错员` and `方案顾问`: plan review and pre-plan checks.
  - `老白修复员` / `老白审查员`: bounded implementation and review.

## How To Use The Capabilities
- For normal coding tasks, use the default OpenCode flow first.
- For browser-visible apps, use `playwright` to verify real page behavior.
- For long-running services, use `opencode-pty`; on Windows prefer `pwsh` over `powershell`.
- For large or risky git changes, consider `opencode-worktree` before editing the main working tree.
- For usage questions, use quota/tokenscope/ccusage rather than guessing.
- For DeepSeek, ask `主控调度员` to use `快速备用模型` or `强力备用模型` as a backup/comparison subagent.

## Repeatable Commands
- `check-opencode-health`: run the full health check through OpenCode.
- `repair-opencode-entry`: repair wrappers if npm resets `opencode.exe` to a placeholder.
- `continue-opencode-optimization`: continue this optimization work from local records.
- `check-opencode-optimization`: lighter configuration/status check.
- Direct script: `E:\AI\opencode\tools\check-opencode-health.ps1 -Full`.
- Direct script: `E:\AI\opencode\tools\repair-opencode-entry.ps1`.

## Capability Routing
| Scenario | Route |
| --- | --- |
| Normal conversation, planning, dispatch, final report | `主控调度员` |
| Local code location, call chains, config search | `代码侦查员`, `lsp`, `ast_grep` |
| External docs, GitHub examples, library internals | `资料检索员`, `context7`, `websearch` |
| Browser-visible app checks | `playwright` |
| Long-running commands, dev servers, logs | `opencode-pty` with `pwsh` |
| Deep execution | `深度执行员` as subagent |
| Execute an existing plan | `计划执行员` as subagent |
| Plan building and critique | `方案拆解员`, `方案顾问`, `方案挑错员` |
| Hard read-only reasoning | `架构审查员` |
| Backup model comparison | `快速备用模型`, `强力备用模型` as subagents |
| Isolated git workspace | `opencode-worktree` |
| Usage and token analysis | `opencode-quota`, `tokenscope`, `ccusage` |

## Safety Rules
- Do not print or save full `opencode debug config` output. It can expand provider keys.
- When checking config, extract only safe fields such as agent, model, plugin names, MCP names, and command names.
- Do not write API keys into docs, logs, markdown, screenshots, or reports.
- Do not force-install `opencode-mem` or `codemem` into the formal setup until Windows native dependency issues are solved.
- Keep GPL/AGPL projects standalone unless the user explicitly accepts license obligations.
- Before changing config, create a backup under `E:\AI\opencode\backups`.
- After changing config or wrappers, run a real smoke check with `opencode run`.

## Verification Checklist
- `opencode --version` should run from PowerShell.
- Sanitized config check should show:
  - `default_agent = 主控调度员`
  - `model = aiwano/gpt-5.5`
  - `small_model = aiwano/gpt-5.4-mini`
  - only one normal user-facing primary agent: `主控调度员`
  - MCPs include `websearch`, `context7`, `grep_app`, `lsp`, `ast_grep`, `playwright`
  - plugins include Superpowers, OMO, quota, tokenscope, and `opencode-pty`
- `opencode mcp list` should show the six MCP servers connected.
- `opencode run "Reply exactly OPEN_OK"` should return `OPEN_OK`.

## Known Notes
- `opencode-pty` works, but `powershell` may fail as a PTY spawn command; use `pwsh`.
- `opencode-worktree` opens an interactive TUI and should be used inside a real git repository.
- DeepSeek chat works as optional agents, but DeepSeek embeddings returned 404 in prior checks, so it is not suitable for code indexing here.
- `opencode-mem` and `codemem` were evaluated but not installed because native dependencies failed on this Windows setup.
- If `opencode-ai/bin/opencode.exe` becomes a tiny placeholder file after npm activity, point wrappers back to `E:\AI\opencode\localization\runtime\opencode-current.exe` or the real binary under `opencode-ai/node_modules/opencode-windows-x64-baseline/bin/opencode.exe`.
