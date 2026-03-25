# TeamAgent

TeamAgent 是給內部 IT `dev + ops` 團隊使用的 Claude 輔助套件整合 repo。

這個 repo 的目標不是把外部熱門套件全部硬合併，而是整理出一套適合團隊導入、可離線安裝、容易維護的 Claude 工作流與內容包。

## v1 原則

- 單一 repo 維護
- 單一安裝入口
- 離線可安裝，不依賴外部下載
- 預設只支援 Claude
- 文件與導入體驗優先
- 模組化選配，避免全家桶

## v1 範圍

v1 先聚焦在三件事：

1. 提供統一的安裝方式
2. 提供適合 `dev` 與 `ops` 的基礎內容包
3. 提供足夠完整的文件，讓團隊知道怎麼開始、怎麼用、怎麼擴充

## 建議內容包

- `core`: 共用規範、基本工作流、文件模板
- `dev`: 開發常用 command/agent/prompt
- `ops`: 維運與 incident/debug 常用 command/agent/prompt
- `docs`: 文件與知識整理模板

## Repo 結構

```text
.
├── VERSION
├── install.sh
├── uninstall.sh
├── manifests/
├── packages/
│   ├── core/
│   ├── dev/
│   ├── ops/
│   └── docs/
└── docs/
```

## 快速開始

從公司內部來源 clone 這個 repo 後，直接執行。

macOS / Linux:

```bash
./install.sh
```

Windows PowerShell:

```powershell
.\install.ps1
```

列出可用 pack 與 preset：

```bash
./install.sh --list-packs
```

```powershell
.\install.ps1 -ListPacks
```

查看版本：

```bash
./install.sh --version
```

```powershell
.\install.ps1 -Version
```

建議給一般開發者的預設安裝：

```bash
./install.sh --preset developer
```

```powershell
.\install.ps1 -Preset developer
```

給 dev + ops 團隊的完整安裝：

```bash
./install.sh --preset full --target "$HOME/.claude"
```

```powershell
.\install.ps1 -Preset full -Target "$HOME\.claude"
```

變更前先看安裝計畫：

```bash
./install.sh --preset ops --target "$HOME/.claude" --dry-run
```

```powershell
.\install.ps1 -Preset ops -Target "$HOME\.claude" -DryRun
```

## 文件

- [Quick Start](/Users/wmwangf/Documents/repo/TeamAgent/docs/quickstart.md)
- [藍圖與架構](/Users/wmwangf/Documents/repo/TeamAgent/docs/blueprint.md)
- [Deep Dive Overview](/Users/wmwangf/Documents/repo/TeamAgent/docs/deep-dive-overview.md)
- [Packs Deep Dive](/Users/wmwangf/Documents/repo/TeamAgent/docs/packs-deep-dive.md)
- [Commands Deep Dive](/Users/wmwangf/Documents/repo/TeamAgent/docs/commands-deep-dive.md)
- [Installer Deep Dive](/Users/wmwangf/Documents/repo/TeamAgent/docs/installer-deep-dive.md)
- [安裝說明](/Users/wmwangf/Documents/repo/TeamAgent/docs/installation.md)
- [更新與解除安裝](/Users/wmwangf/Documents/repo/TeamAgent/docs/update-and-uninstall.md)
- [Windows 說明](/Users/wmwangf/Documents/repo/TeamAgent/docs/windows-notes.md)
- [導入計畫](/Users/wmwangf/Documents/repo/TeamAgent/docs/adoption-playbook.md)
- [內容維護模型](/Users/wmwangf/Documents/repo/TeamAgent/docs/content-model.md)
- [部門 rollout 指南](/Users/wmwangf/Documents/repo/TeamAgent/docs/team-rollout.md)
- [Demo cases](/Users/wmwangf/Documents/repo/TeamAgent/docs/demo-cases.md)
- [功能來源與取捨](/Users/wmwangf/Documents/repo/TeamAgent/docs/origins-and-rationale.md)
- [內部發佈說明](/Users/wmwangf/Documents/repo/TeamAgent/docs/internal-release-notes.md)

## v1 不做的事

- 不同 AI runtime 的相容層
- 需要連網下載的安裝流程
- 過多 persona 式 agent 大全
- 難維護或高耦合的進階自動化

## 目前版本

目前可視為 `v1.0.0` 內部試行版，已具備：

- 離線安裝
- pack 與 preset 管理
- commands 與 templates
- rollout 與 training 文件
- 更新與解除安裝說明
- 功能來源對照
