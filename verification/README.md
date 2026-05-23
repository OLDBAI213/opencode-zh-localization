# 验收说明

当前验收目标不是发布，而是确认本机 `opencode` 打开的就是：

1. 中文职责名。
2. Vault-Tec 皮肤。
3. OMO 智能体配置已按中文职责整理。
4. 入口 wrapper 指向 E 盘 runtime。

建议每次改完后跑：

```powershell
E:\AI\opencode\tools\check-opencode-health.ps1 -NoSmoke
E:\AI\opencode\tools\repair-opencode-entry.ps1 -CheckOnly
opencode agent list
opencode --version
```

不要把包含密钥的 debug 输出保存到这里。

