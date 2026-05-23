const ROLE_NAMES: Record<string, string> = {
  "Sisyphus - ultraworker": "主控调度员",
  sisyphus: "主控调度员",
  "Hephaestus - Deep Agent": "深度执行员",
  hephaestus: "深度执行员",
  "Prometheus - Plan Builder": "方案拆解员",
  prometheus: "方案拆解员",
  "Atlas - Plan Executor": "计划执行员",
  atlas: "计划执行员",
  "Metis - Plan Consultant": "方案顾问",
  metis: "方案顾问",
  "Momus - Plan Critic": "方案挑错员",
  momus: "方案挑错员",
  "Sisyphus-Junior": "快速执行员",
  "sisyphus-junior": "快速执行员",
  oracle: "架构审查员",
  librarian: "资料检索员",
  explore: "快速搜代码员",
  explorer: "代码库侦查员",
  "multimodal-looker": "图片识别员",
  designer: "界面设计员",
  fixer: "修复执行员",
  build: "构建执行员",
  compaction: "上下文压缩员",
  general: "通用处理员",
  plan: "方案规划员",
  summary: "摘要整理员",
  title: "标题整理员",
  "deepseek-flash": "快速备用模型",
  "deepseek-pro": "强力备用模型",
  "oldbai-orchestrator": "老白主控备用",
  "oldbai-explorer": "老白侦查员",
  "oldbai-fixer": "老白修复员",
  "oldbai-reviewer": "老白审查员",
  "cocoloop-skills:simplification-reviewer": "简化审查员",
  "cocoloop-skills:tui-runtime-reviewer": "界面稳定审查员",
  "cocoloop-skills:validation-planner": "验收规划员",
}

const ROLE_DESCRIPTIONS: Record<string, string> = {
  主控调度员: "日常默认入口。负责理解目标、分派专家、整合结果和最后验收。",
  深度执行员: "负责复杂任务的深入实现、长链路排查和重活处理。",
  方案拆解员: "负责把大目标拆成可执行计划、交付物和检查点。",
  计划执行员: "负责按已经确认的计划推进落地。",
  方案顾问: "负责补充可行性、边界条件和遗漏项。",
  方案挑错员: "负责找漏洞、风险、反例和容易失败的地方。",
  快速执行员: "负责边界清楚的小任务快速处理。",
  架构审查员: "负责架构、边界、长期维护和风险审查。",
  资料检索员: "负责查资料、找上下文和整理证据。",
  代码侦查员: "负责搜索代码、定位入口和判断影响范围。",
  快速搜代码员: "负责快速查找文件、关键词和代码入口。",
  代码库侦查员: "负责较完整地定位调用链、现有模式和影响范围。",
  图片识别员: "负责读取截图、图片和视觉信息。",
  界面设计员: "负责界面体验、布局和可见质量。",
  修复执行员: "负责具体代码修复和最近验证。",
  构建执行员: "负责构建、打包和工程执行任务。",
  上下文压缩员: "负责压缩长会话，保留后续需要的关键信息。",
  通用处理员: "负责没有明确专门分工的普通任务。",
  方案规划员: "负责规划当前任务的执行路线。",
  摘要整理员: "负责整理当前上下文和会话摘要。",
  标题整理员: "负责整理会话标题和摘要标题。",
  快速备用模型: "使用更快模型处理轻量任务。",
  强力备用模型: "使用更强模型处理复杂任务。",
  老白主控备用: "老白本地规则备用主控。",
  老白侦查员: "老白本地规则下的代码和资料侦查。",
  老白修复员: "老白本地规则下的代码修复执行。",
  老白审查员: "老白本地规则下的结果审查。",
  简化审查员: "负责检查是否有不必要复杂度。",
  界面稳定审查员: "负责检查 TUI 运行时稳定性。",
  验收规划员: "负责设计验证路径和验收检查。",
}

const MODE_NAMES: Record<string, string> = {
  primary: "前台入口",
  subagent: "后台分工",
  all: "全部",
}

export function agentDisplayName(name: string | undefined) {
  if (!name) return ""
  return ROLE_NAMES[name] ?? name
}

export function agentDisplayDescription(input: { name: string; description?: string; native?: boolean }) {
  const displayName = agentDisplayName(input.name)
  const roleDescription = ROLE_DESCRIPTIONS[displayName]
  if (roleDescription) return roleDescription
  if (input.native) return "内置"
  return input.description
}

export function agentModeDisplayName(mode: string | undefined) {
  if (!mode) return ""
  return MODE_NAMES[mode] ?? mode
}
