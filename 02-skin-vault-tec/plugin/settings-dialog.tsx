// @ts-nocheck
/** @jsxImportSource @opentui/solid */
import { useKeyboard } from "@opentui/solid"
import type { TuiPluginApi } from "@opencode-ai/plugin/tui"
import { createMemo, createSignal } from "solid-js"

type Api = TuiPluginApi

export type SettingsState = {
  set: boolean
  scan: boolean
  scanSpeed: number
  vignette: number
  sidebar: boolean
  tips: boolean
}

export type ToggleField = "set" | "scan" | "sidebar" | "tips"
export type NumberField = "scanSpeed" | "vignette"
export type Field = ToggleField | NumberField

type SettingRow = {
  key: Field
  title: string
  description: string
  category: string
  kind: "toggle" | "number"
  step?: number
  min?: number
  max?: number
  digits?: number
}

const rows: SettingRow[] = [
  {
    key: "set",
    title: "应用 Vault-Tec 主题",
    description: "启用后自动应用已配置主题",
    category: "视觉",
    kind: "toggle",
  },
  {
    key: "scan",
    title: "CRT 扫描线",
    description: "显示动态垂直同步光带",
    category: "视觉",
    kind: "toggle",
  },
  {
    key: "scanSpeed",
    title: "扫描线速度",
    description: "调整垂直同步光带动画速度",
    category: "视觉",
    kind: "number",
    step: 0.002,
    min: 0,
    digits: 3,
  },
  {
    key: "vignette",
    title: "暗角强度",
    description: "调整屏幕边缘变暗强度",
    category: "视觉",
    kind: "number",
    step: 0.05,
    min: 0,
    max: 1,
    digits: 2,
  },
  {
    key: "sidebar",
    title: "Vault 侧边栏",
    description: "显示辅助插画和监控卡片",
    category: "布局",
    kind: "toggle",
  },
  {
    key: "tips",
    title: "Vault 提示",
    description: "显示主页自定义提示",
    category: "主页",
    kind: "toggle",
  },
]

export const settingByField = Object.fromEntries(rows.map((item) => [item.key, item])) as Record<Field, SettingRow>

export const createSettingKey = (id: string) => {
  return {
    set: `${id}.setting.set_theme`,
    scan: `${id}.setting.scanlines`,
    scanSpeed: `${id}.setting.scanline_speed`,
    vignette: `${id}.setting.vignette`,
    sidebar: `${id}.setting.sidebar`,
    tips: `${id}.setting.tips`,
  } as const
}

const status = (value: boolean) => {
  return value ? "开" : "关"
}

const metric = (value: SettingsState, key: NumberField) => {
  if (key === "scanSpeed") return value.scanSpeed.toFixed(3)
  return value.vignette.toFixed(2)
}

export const SettingsDialog = (props: {
  api: Api
  value: () => SettingsState
  flip: (key: ToggleField) => void
  tune: (key: NumberField, dir: -1 | 1) => void
}) => {
  const [cur, setCur] = createSignal<Field>(rows[0]?.key ?? "set")
  const theme = createMemo(() => props.api.theme.current)
  const DialogSelect = props.api.ui.DialogSelect

  const current = createMemo(() => settingByField[cur()] ?? settingByField.set)
  const options = createMemo(() => {
    const value = props.value()
    return rows.map((item) => {
      const footer = item.kind === "toggle" ? status(value[item.key]) : metric(value, item.key)
      return {
        title: item.title,
        value: item.key,
        description: item.description,
        category: item.category,
        footer,
      }
    })
  })

  useKeyboard((evt) => {
    const item = current()
    if (!item) return

    if (evt.name === "space" && item.kind === "toggle") {
      evt.preventDefault()
      evt.stopPropagation()
      props.flip(item.key)
      return
    }

    if (evt.name !== "left" && evt.name !== "right") return
    evt.preventDefault()
    evt.stopPropagation()
    if (item.kind === "toggle") {
      props.flip(item.key)
      return
    }
    props.tune(item.key, evt.name === "left" ? -1 : 1)
  })

  return (
    <box flexDirection="column">
      <DialogSelect
        title="Vault-Tec 设置"
        placeholder="筛选设置"
        options={options()}
        current={cur()}
        onMove={(item) => setCur(item.value)}
        onSelect={(item) => {
          setCur(item.value)
          const next = settingByField[item.value]
          if (next?.kind === "toggle") {
            props.flip(next.key)
          }
        }}
      />
      <box paddingRight={2} paddingLeft={4} flexDirection="row" gap={2} paddingTop={1} paddingBottom={1} flexShrink={0}>
        <text>
          <span style={{ fg: theme().text }}>
            <b>切换</b>{" "}
          </span>
          <span style={{ fg: theme().textMuted }}>空格 / 回车 / 左右方向键</span>
        </text>
        <text>
          <span style={{ fg: theme().text }}>
            <b>调整</b>{" "}
          </span>
          <span style={{ fg: theme().textMuted }}>左右方向键</span>
        </text>
      </box>
    </box>
  )
}
