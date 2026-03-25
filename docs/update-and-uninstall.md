# Update And Uninstall

## 更新方式

v1 採最保守、最容易被資安接受的模式：

1. 從公司允許的來源取得新版本 repo
2. 先執行 `./install.sh --dry-run` 看差異
3. 確認後再執行正式安裝

範例：

```bash
./install.sh --preset ops --target "$HOME/.claude" --dry-run
./install.sh --preset ops --target "$HOME/.claude" --yes --force
```

Windows PowerShell:

```powershell
.\install.ps1 -Preset ops -Target "$HOME\.claude" -DryRun
.\install.ps1 -Preset ops -Target "$HOME\.claude" -Yes -Force
```

## 版本資訊

repo 根目錄的 [VERSION](/Users/wmwangf/Documents/repo/TeamAgent/VERSION) 是 TeamAgent 發佈版本。

安裝完成後，Claude 目錄下也會寫入：

- `.teamagent-version`
- `.teamagent-install.json`

用途是讓管理者知道：

- 安裝的是哪個版本
- 安裝了哪些 packs
- 安裝目標路徑

## 升級建議

升級前先檢查：

1. command 是否有你們自己改過的本地版本
2. template 是否已有團隊客製內容
3. 是否需要先備份 Claude 目錄

如果團隊有客製化，建議把客製內容放回這個 repo，由 repo 管理，而不是只改安裝後的檔案。

## 解除安裝

使用 [uninstall.sh](/Users/wmwangf/Documents/repo/TeamAgent/uninstall.sh)：

```bash
./uninstall.sh --target "$HOME/.claude"
```

Windows PowerShell 使用 [uninstall.ps1](/Users/wmwangf/Documents/repo/TeamAgent/uninstall.ps1)：

```powershell
.\uninstall.ps1 -Target "$HOME\.claude"
```

先看移除計畫：

```bash
./uninstall.sh --target "$HOME/.claude" --dry-run
```

```powershell
.\uninstall.ps1 -Target "$HOME\.claude" -DryRun
```

## v1 限制

這版 uninstall 採明確列舉移除檔案的方式，安全但不聰明。  
如果未來內容持續擴充，建議改成依 `.teamagent-install.json` 進行精準移除。
