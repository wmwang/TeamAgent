# Windows Notes

## 建議路徑

Windows 使用者正式建議使用：

- [install.ps1](/Users/wmwangf/Documents/repo/TeamAgent/install.ps1)
- [uninstall.ps1](/Users/wmwangf/Documents/repo/TeamAgent/uninstall.ps1)

不要把 `Git Bash` 視為正式標準流程，只把它當備援方案。

## 為什麼不只靠 Git Bash

雖然公司電腦已有 Git，理論上可透過 Git Bash 執行：

```bash
./install.sh --preset developer
```

但正式 rollout 不建議只依賴這條路，原因是：

- 一般 Windows 使用者更熟悉 PowerShell
- 路徑顯示與系統整合在 PowerShell 較自然
- 後續內部支援成本較低
- 文件與教學更容易一致

## PowerShell 執行範例

```powershell
.\install.ps1 -Preset developer
.\install.ps1 -ListPacks
.\install.ps1 -Version
```

## 執行政策提醒

如果內部 Windows 環境限制 PowerShell script 執行，可能需要在受控範圍內允許：

- 由 IT 統一設定 execution policy
- 或由已簽核的啟動方式執行腳本

這一點屬於公司端環境治理，不是 TeamAgent 本身能繞過的。

## 驗證重點

Windows 安裝完成後至少確認：

1. 目標 Claude 目錄已建立
2. `commands` 與 `templates` 已出現對應檔案
3. `.teamagent-version` 與 `.teamagent-install.json` 已生成
