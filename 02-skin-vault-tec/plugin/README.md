# OpenCode Vault-Tec 中文皮肤插件

这是本地维护的 OpenCode 终端皮肤插件，目标是把默认终端界面改成绿色 CRT 风格，并让设置、提示、命令标题和系统提示尽量使用中文。

## 使用方式

当前推荐通过本地配置加载：

```json
{
  "plugin": [
    [
      "E:/AI/opencode/localization/plugins/oc-plugin-vault-tec-zh",
      {
        "enabled": true,
        "theme": "vault-tec",
        "set_theme": true,
        "scanlines": true,
        "vignette": 0.75,
        "sidebar": true,
        "tips": true
      }
    ]
  ]
}
```

## 配置项

服务侧配置放在 `opencode.jsonc`：

- `enabled`: 是否启用系统提示增强，默认 `true`
- `mode`: 写入方式，`append` 为追加，`replace` 为替换，默认 `append`
- `prompt`: 可选，自定义系统提示

终端界面配置放在 `tui.json`：

- `enabled`: 是否启用 TUI 皮肤，默认 `true`
- `theme`: 要应用的主题名，默认 `vault-tec`
- `set_theme`: 启动时自动应用主题，默认 `true`
- `scanlines`: 是否启用 CRT 扫描线，默认 `true`
- `scanline_speed`: 扫描线速度，默认 `0.012`
- `vignette`: 暗角强度，默认 `0.75`
- `sidebar`: 是否显示侧边栏，默认 `true`
- `tips`: 是否显示中文主页提示，默认 `true`

## 当前汉化范围

- 主页提示
- 设置弹窗
- 命令面板标题
- 侧边栏文案
- 主题文件加载声明
- 系统提示词
