# 02-skin-oldbai-workbench：皮肤汉化

这里放老白工作台皮肤和主题相关内容。内部主题文件暂时仍叫 `vault-tec.json`，这是为了兼容当前 OpenCode 主题加载；用户可见文案不再使用外来皮肤梗。

## 已收录内容

- `plugin/`：本地化后的 `oc-plugin-oldbai-workbench` 插件。
- `themes/vault-tec.json`：当前绿色终端主题配置。
- `config/tui.json`：当前 TUI 插件加载配置。

## 皮肤状态

当前 `tui.json` 指向：

```text
theme = vault-tec
plugin = E:/AI/opencode/localization/plugins/oc-plugin-oldbai-workbench
```

也就是说，命令行输入 `opencode` 时，应加载老白工作台皮肤，而不是裸 TUI。
