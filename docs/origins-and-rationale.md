# Origins And Rationale

## 目的

這份文件用來交代 TeamAgent 的功能來源與取捨，方便對內說明這不是憑空拼裝，而是有意識地吸收外部熱門套件的強項。

## 來源 repo

- [everything-claude-code](https://github.com/affaan-m/everything-claude-code)
- [superpowers](https://github.com/obra/superpowers)
- [agency-agents](https://github.com/msitarzewski/agency-agents)
- [gstack](https://github.com/garrytan/gstack)
- [get-shit-done](https://github.com/gsd-build/get-shit-done)

## 功能來源對照

### 快速矩陣

| TeamAgent 功能 | 主要靈感來源 | 備註 |
| --- | --- | --- |
| 離線單一安裝入口 | `get-shit-done` | 改造成不需外網下載 |
| pack / preset 選配 | `everything-claude-code` + `get-shit-done` | 保留模組化，簡化成內部可維護版本 |
| `/plan` | `superpowers` | 吸收 workflow 先規劃的核心思路 |
| `/build` | `superpowers` | 對應 execute 階段，但收斂成一條主命令 |
| `/review` | `gstack` + `superpowers` | 兼顧 review workflow 與高價值工程檢查 |
| `/debug` | `gstack` | 偏實戰工程除錯 |
| `/ops-debug` | `gstack` | 偏 incident/ops triage |
| `/deploy-check` | `gstack` | 偏 release 與 rollback 風險控制 |
| `/doc-sync` | `everything-claude-code` | 強調文件也是交付物 |
| `dev`/`ops` 收斂方式 | `agency-agents` | 取其角色分工概念，不照搬大量 persona |
| runbook / incident / release templates | `everything-claude-code` + `gstack` | 文件模板加上 ops 實戰內容 |
| onboarding / rollout 文件 | `get-shit-done` + `superpowers` | 重視導入流程與學習路徑 |

### 單一安裝入口

- 主要來源：`get-shit-done`
- 吸收內容：單一 installer、互動式選擇、模組化安裝思路
- 在 TeamAgent 的落地：`install.sh`、preset、pack 選配、`--dry-run`

### 模組化 packs

- 主要來源：`everything-claude-code`
- 吸收內容：大集合但可選元件、以內容組織而不是全部強塞
- 在 TeamAgent 的落地：`core`、`dev`、`ops`、`docs`

### 工作流導向 commands

- 主要來源：`superpowers`
- 吸收內容：先規劃、再執行、再 review 的 workflow 化思路
- 在 TeamAgent 的落地：`/plan`、`/build`、`/review`

### 高價值工程指令

- 主要來源：`gstack`
- 吸收內容：實戰導向的 review、debug、release/checklist 類能力
- 在 TeamAgent 的落地：`/review`、`/debug`、`/deploy-check`

### dev/ops 角色收斂

- 主要來源：`agency-agents`
- 吸收內容：角色分工思路
- 在 TeamAgent 的落地：沒有直接照搬大量 persona，而是收斂成 `dev` 與 `ops` 兩組常用工作流

### 文件與操作知識沉澱

- 主要來源：`everything-claude-code` 和 `get-shit-done`
- 吸收內容：不只做 prompt，也把文件、模板、可操作內容一起管理
- 在 TeamAgent 的落地：`docs` pack、`/doc-sync`、runbook template

### Incident 與 deploy 實戰內容

- 主要來源：`gstack`
- 吸收內容：偏交付、偏風險控制、偏 release/ops 的命令價值
- 在 TeamAgent 的落地：`/ops-debug`、`/deploy-check`、release checklist template

## 刻意不整合的部分

### 過大的 persona agent 庫

- 原始靈感：`agency-agents`
- 不直接整合原因：對大多數內部團隊來說太重，學習成本高，維護成本也高

### 多 runtime 支援

- 原始靈感：部分外部專案會同時支援多工具
- 不直接整合原因：你們已明確指定只支援 Claude，這樣更符合離線與資安前提

### 高耦合 hooks/memory 自動化

- 原始靈感：`everything-claude-code`
- 不直接整合原因：初期價值不夠穩定，且通常更難被內部環境接受

### 需要外部下載的安裝流程

- 原始靈感：部分工具會用 `npm`、遠端腳本、或外部 bootstrap
- 不直接整合原因：不符合你們的離線安裝要求

## 目前版本的判斷

TeamAgent 不是這五套的鏡像集成，而是：

- 用 `get-shit-done` 的 installer 思路
- 用 `superpowers` 的 workflow 思路
- 用 `gstack` 的高價值實戰命令
- 用 `everything-claude-code` 的模組化與文件思路
- 用 `agency-agents` 的角色分工概念，但刻意大幅收斂
