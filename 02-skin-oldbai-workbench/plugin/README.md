# OpenCode 老白工作台中文皮肤插件

这是本地维护的 OpenCode 终端皮肤插件。内部主题名暂时沿用 `vault-tec` 保持兼容，插件目录和用户可见文案使用老白本机工作台：绿色终端风格、中文提示、E 盘优先、本体/皮肤/OMO 分区提醒。

## 使用方式

当前推荐通过本地配置加载：

```json
{
  "plugin": [
    [
      "E:/AI/opencode/localization/plugins/oc-plugin-oldbai-workbench",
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

## 当前本土化范围

- 主页提示
- 设置弹窗
- 命令面板标题
- 侧边栏文案
- 主题文件加载声明
- 系统提示词
