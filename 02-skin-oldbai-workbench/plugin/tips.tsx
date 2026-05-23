// @ts-nocheck
/** @jsxImportSource @opentui/solid */
import type { TuiThemeCurrent } from "@opencode-ai/plugin/tui"
import { createMemo, For, Show } from "solid-js"

type Part = {
  text: string
  on: boolean
}

const split = (tip: string): Part[] => {
  const list: Part[] = []
  const exp = /\{highlight\}(.*?)\{\/highlight\}/g
  const hit = Array.from(tip.matchAll(exp))
  const out = hit.reduce(
    (state, item) => {
      const start = item.index ?? 0
      if (start > state.i) {
        state.list.push({
          text: tip.slice(state.i, start),
          on: false,
        })
      }
      state.list.push({
        text: item[1] ?? "",
        on: true,
      })
      state.i = start + item[0].length
      return state
    },
    {
      list,
      i: 0,
    },
  )

  if (out.i < tip.length) {
    out.list.push({
      text: tip.slice(out.i),
      on: false,
    })
  }

  return out.list
}

const msgs = [
  "输入 {highlight}@{/highlight} 加文件名，把文件加入本次请求。",
  "用 {highlight}!{/highlight} 开头可以直接运行命令，例如 {highlight}!git status{/highlight}。",
  "按 {highlight}Ctrl+P{/highlight} 打开命令面板。",
  "改完别急着说完成，先跑最近的检查，再给老白报结果。",
  "使用 {highlight}/models{/highlight} 或 {highlight}Ctrl+X M{/highlight} 切换模型。",
  "按 {highlight}Ctrl+X N{/highlight} 新建会话。",
  "使用 {highlight}/sessions{/highlight} 或 {highlight}Ctrl+X L{/highlight} 恢复历史会话。",
  "上下文过热时运行 {highlight}/compact{/highlight}，压缩会话内容。",
  "写长指令时按 {highlight}Shift+Enter{/highlight} 换行。",
  "输出不对时按 {highlight}Escape{/highlight} 中止智能体。",
  "运行 {highlight}/status{/highlight} 或 {highlight}Ctrl+X S{/highlight} 查看系统状态。",
  "AI 相关内容统一放 E 盘，别再散到 C 盘和 G 盘。",
  "本体汉化、皮肤汉化、OMO 汉化要分开放，别混成一坨。",
  "老白要的是能用、能查、能继续，不是半截过程报告。",
  "检查 OpenCode 入口时先看 {highlight}E:\\AI\\npm-global{/highlight} 和 E 盘 runtime。",
  "本地界面设置放在 {highlight}.opencode/tui.json{/highlight}，核心策略放在 {highlight}opencode.jsonc{/highlight}。",
  "使用 {highlight}/connect{/highlight} 授权更多模型提供商。",
  "把可复用命令脚本放到 {highlight}.opencode/command/{/highlight}。",
  "把角色配置放到 {highlight}.opencode/agent/{/highlight}。",
  "关键变更先落本地仓库，再决定是否发布。",
  "密钥只查是否存在，不回显、不进仓库。",
  "忘记快捷键时运行 {highlight}/help{/highlight}。",
]

const Roll = (props: { theme: TuiThemeCurrent }) => {
  const list = createMemo(() => split(msgs[Math.floor(Math.random() * msgs.length)] ?? msgs[0]!))
  return (
    <box flexDirection="row" maxWidth="100%">
      <text flexShrink={0} style={{ fg: props.theme.warning }}>
        ● 老白提示{" "}
      </text>
      <text flexShrink={1}>
        <For each={list()}>
          {(part) => <span style={{ fg: part.on ? props.theme.text : props.theme.textMuted }}>{part.text}</span>}
        </For>
      </text>
    </box>
  )
}

export const Tips = (props: { theme: TuiThemeCurrent; show: boolean }) => {
  return (
    <box height={4} minHeight={0} width="100%" maxWidth={75} alignItems="center" paddingTop={3} flexShrink={1}>
      <Show when={props.show}>
        <Roll theme={props.theme} />
      </Show>
    </box>
  )
}
