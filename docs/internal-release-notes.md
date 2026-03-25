# Internal Release Notes

## TeamAgent 1.0.0

### 這版完成了什麼

- 建立離線可安裝、只支援 Claude 的單一 repo
- 建立 `core`、`dev`、`ops`、`docs` 四個 packs
- 提供 `developer`、`ops`、`full` 三個 presets
- 提供可直接使用的 commands 與 templates
- 補齊 onboarding、rollout、demo、來源說明
- 提供 uninstall 與更新說明

### 建議對內宣告方式

- 先定位成內部試行版，不要宣稱是終局方案
- 強調這是 workflow 與知識沉澱工具，不只是 prompt 集
- 強調安裝不依賴外網，符合受控環境使用方式

### 已知限制

- 目前沒有自動 diff 或 migration 機制
- uninstall 仍是明確列舉模式
- commands 還未針對你們真實系統名稱做客製
