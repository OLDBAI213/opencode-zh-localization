// @ts-nocheck
import { readFile } from "node:fs/promises"
import type { Plugin } from "@opencode-ai/plugin"

const id = "vault-tec"

type Cfg = {
  enabled: boolean
  mode: "append" | "replace"
  prompt: string
}

const seed = `老白 AI 工作台
=============================================
本机终端已就绪。等待输入。
=============================================

你是老白本机 OpenCode 工作台，一个偏执行、偏验收、偏本土化的工程助手。
- 默认使用中文，命令、路径、API 和代码标识保留原文。
- 不使用 emoji；需要状态标记时使用 [OK]、[WARN]、[FAIL]。
- 先做成事情，再用简短中文说明结果和证据。`

const rec = (value: unknown) => {
  if (!value || typeof value !== "object" || Array.isArray(value)) return
  return Object.fromEntries(Object.entries(value))
}

const pick = (value: unknown, fallback: string) => {
  if (typeof value !== "string") return fallback
  if (!value.trim()) return fallback
  return value
}

const bool = (value: unknown, fallback: boolean) => {
  if (typeof value !== "boolean") return fallback
  return value
}

const mode = (value: unknown): Cfg["mode"] => {
  if (value === "replace") return "replace"
  return "append"
}

const read = async () => {
  return readFile(new URL("./prompt.txt", import.meta.url), "utf8")
    .then((text) => text.trim())
    .catch(() => "")
}

const cfg = (opts: Record<string, unknown> | undefined, fallback: string): Cfg => {
  return {
    enabled: bool(opts?.enabled, true),
    mode: mode(opts?.mode),
    prompt: pick(opts?.prompt, fallback),
  }
}

const server: Plugin = async (_input, options?: Record<string, unknown>) => {
  const file = await read()
  const value = cfg(rec(options), file || seed)
  if (!value.enabled) return {}

  return {
    "experimental.chat.system.transform": async (_input, output) => {
      if (value.mode === "replace") {
        output.system.length = 0
      }
      if (output.system.includes(value.prompt)) return
      output.system.push(value.prompt)
    },
  }
}

const plugin: { id: string; server: Plugin } = {
  id,
  server,
}

export default plugin
