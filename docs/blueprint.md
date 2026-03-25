# TeamAgent v1 Blueprint

## Product goal

建立一套給內部 `dev + ops` 團隊使用的 Claude 輔助套件平台，重點放在：

- 讓團隊容易開始
- 讓安裝與更新可控
- 讓內容能逐步演進
- 讓使用方式可文件化與標準化

## 定位

這個 repo 應該是「整合平台」，不是「外部專案鏡像倉庫」。

因此 v1 的策略是：

- 吸收外部專案的好想法
- 重新收斂成內部一致的命名與結構
- 只保留團隊真的會用到的能力
- 用文件與模組邊界降低長期維護成本

## 設計原則

- `offline-first`: clone 後即可在離線環境安裝
- `claude-only`: 不做多 runtime 相容層
- `single-entry`: 統一安裝入口
- `modular`: 以 pack 為單位安裝
- `docs-first`: 每個 pack 都要有對應文件
- `curated`: 只保留高價值、低維護成本能力

## 建議模組

### Core

包含所有人都會用到的共用能力：

- 共用操作原則
- planning/review 等基礎 command
- 團隊標準模板

### Dev

給開發團隊常用：

- build/debug 類 command
- 變更驗證與交付習慣
- 常見開發工作流模板

### Ops

給維運團隊常用：

- incident/debug 類 command
- deploy/checklist 模板
- runbook 產出習慣

### Docs

把文件當成產品的一部分：

- 文件更新 command
- runbook/template
- onboarding 與操作說明骨架

## v1 建議命令集

- `/plan`
- `/build`
- `/review`
- `/debug`
- `/ops-debug`
- `/deploy-check`
- `/doc-sync`

這組已足夠覆蓋多數 `dev + ops` 工作流，不需要一開始就引入大量 persona agents。

## 不建議 v1 直接整合的內容

- 大量重複的 agent 角色庫
- 強依賴外部服務的安裝器
- 高耦合 hooks/memory 自動化
- 難以驗證價值的裝飾型功能

## Repo 建議結構

```text
.
├── VERSION
├── install.sh
├── uninstall.sh
├── manifests/
│   ├── core.manifest
│   ├── dev.manifest
│   ├── ops.manifest
│   └── docs.manifest
├── packages/
│   ├── core/
│   ├── dev/
│   ├── ops/
│   └── docs/
└── docs/
```

## 維護模型

- `manifests/`: 定義每個 pack 會安裝哪些檔案
- `packages/`: 實際安裝內容
- `docs/`: 面向使用者與維護者的說明

這種結構有三個好處：

1. 安裝邏輯簡單
2. 內容邊界清楚
3. 後續容易做版本 diff 與 pack 擴充

## 未來擴充方向

等 v1 落地後，再考慮：

- `security` pack
- `qa` pack
- 更新檢查與 migration guide
- pack 相依規則
- 部門預設安裝 preset
