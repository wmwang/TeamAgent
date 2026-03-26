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
3. 安裝器依照所選 pack，把 `packages/` 內的內容複製到指定 agent 目錄
4. 安裝後寫入版本與安裝 metadata，方便後續維護

## 支援 Agent

TeamAgent 目前支援以下 agent：

| Agent    | 預設目標目錄（macOS / Linux） | 預設目標目錄（Windows）       |
|----------|-------------------------------|-------------------------------|
| `claude` | `$HOME/.claude`               | `$HOME\.claude`               |
| `cline`  | `$HOME/.cline`                | `$HOME\.cline`                |

使用 `--agent` 旗標指定要安裝的 agent（預設為 `claude`）：

```bash
./install.sh --agent cline
```

```powershell
.\install.ps1 -Agent cline
```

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

預設 agent 為 `claude`，預設目標目錄為：

```bash
$HOME/.claude
```

若改用 `cline`，預設目標目錄為：

```bash
$HOME/.cline
```

如公司有標準路徑，可在 rollout 時統一指定：

```bash
./install.sh --agent cline --target /path/to/company-standard-cline-dir
```

```powershell
.\install.ps1 -Agent cline -Target "C:\path\to\company-standard-cline-dir"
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

Claude：

```bash
./install.sh --agent claude --preset full --target "$HOME/.claude" --yes
```

```powershell
.\install.ps1 -Agent claude -Preset full -Target "$HOME\.claude" -Yes
```

Cline：

```bash
./install.sh --agent cline --preset full --target "$HOME/.cline" --yes
```

```powershell
.\install.ps1 -Agent cline -Preset full -Target "$HOME\.cline" -Yes
```

先預覽再正式安裝：

```bash
./install.sh --agent cline --preset ops --dry-run
```

```powershell
.\install.ps1 -Agent cline -Preset ops -DryRun
```

## 更新方式

v1 先用最簡單的更新策略：

1. 重新取得新版本 repo
2. 再次執行 `install.sh`（搭配相同 `--agent` 旗標）

如果未來需要更細的升級流程，再補：

- version metadata
- migration guide
- overwrite policy

## 驗證清單

安裝完成後至少確認：

1. Agent 目錄下已有 `TEAMAGENT.md`
2. `commands/` 內出現所選 pack 對應檔案
3. `.teamagent-version` 與 `.teamagent-install.json` 已存在
4. 使用者知道從哪份文件開始看

## 建議後續強化

- 增加版本資訊檔
- 增加 uninstall script
- 增加 pack 相依規則
- 增加部門標準 preset 設定檔
