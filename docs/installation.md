# Installation Guide

## 目標

安裝流程要符合內部資安要求：

- 不依賴外網
- 不在安裝時下載套件
- 可從內部 clone 的 repo 直接部署

## 安裝模型

安裝採用本地複製模式：

1. 使用者從公司允許的來源取得此 repo
2. 在本機或受控環境執行平台對應安裝器
3. 安裝器依照所選 pack，把 `packages/` 內的內容複製到指定 Claude 目錄
4. 安裝後寫入版本與安裝 metadata，方便後續維護

## 支援平台

### macOS / Linux

使用：

```bash
./install.sh
```

### Windows

正式建議使用 PowerShell：

```powershell
.\install.ps1
```

若公司電腦已有 Git，也可以用 Git Bash 執行 `install.sh`，但不建議當正式標準流程。

補充注意事項可參考 [Windows Notes](/Users/wmwangf/Documents/repo/TeamAgent/docs/windows-notes.md)。

## 預設目標

預設會安裝到：

```bash
$HOME/.claude
```

Windows 預設同樣會解析到使用者家目錄下的 `.claude`：

```powershell
$HOME\.claude
```

如公司有標準路徑，可在 rollout 時統一指定：

```bash
./install.sh --target /path/to/company-standard-claude-dir
```

```powershell
.\install.ps1 -Target "C:\path\to\company-standard-claude-dir"
```

## 互動式安裝

```bash
./install.sh
```

```powershell
.\install.ps1
```

會詢問要安裝哪些 pack。

建議預設值：

- `core`
- `dev`

若團隊需要維運能力，再額外選：

- `ops`

若部門要同步推動文件文化，再加上：

- `docs`

## 可用 preset

### developer

- `core`
- `dev`

### ops

- `core`
- `dev`
- `ops`

### full

- `core`
- `dev`
- `ops`
- `docs`

列出所有 pack 與 preset：

```bash
./install.sh --list-packs
```

```powershell
.\install.ps1 -ListPacks
```

## 非互動安裝

適合內部 IT 或 bootstrap script：

```bash
./install.sh --preset full --target "$HOME/.claude" --yes
```

```powershell
.\install.ps1 -Preset full -Target "$HOME\.claude" -Yes
```

先預覽再正式安裝：

```bash
./install.sh --preset ops --target "$HOME/.claude" --dry-run
```

```powershell
.\install.ps1 -Preset ops -Target "$HOME\.claude" -DryRun
```

## 更新方式

v1 先用最簡單的更新策略：

1. 重新取得新版本 repo
2. 再次執行 `install.sh`

如果未來需要更細的升級流程，再補：

- version metadata
- migration guide
- overwrite policy

## 驗證清單

安裝完成後至少確認：

1. Claude 目錄下已有 `TEAMAGENT.md`
2. `commands/` 內出現所選 pack 對應檔案
3. `.teamagent-version` 與 `.teamagent-install.json` 已存在
4. 使用者知道從哪份文件開始看

## 建議後續強化

- 增加版本資訊檔
- 增加 uninstall script
- 增加 pack 相依規則
- 增加部門標準 preset 設定檔
