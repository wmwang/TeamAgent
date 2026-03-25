# Content Model

## 目標

這份文件定義後續如何往 repo 內新增內容，避免越做越亂。

## 基本原則

- 所有可安裝內容都必須放在 `packages/`
- 所有 pack 都必須有對應 `manifest`
- 所有 command 都要有文件化的預期輸出
- 所有新增內容都應先判斷是否與現有內容重疊

## 內容類型

### Command

適合高頻、明確、可重複的工作。

每個 command 至少要寫清楚：

- 這個 command 用在什麼情境
- 預期輸出是什麼
- 何時不該用

### Template

適合標準化文件或交付格式。

例如：

- runbook
- incident summary
- release checklist
- API change summary

### Shared guide

適合跨 pack 共用的原則與規範。

## 收斂規則

新增內容前先問三件事：

1. 這是不是現有 command 的變體
2. 這個能力是否值得長期維護
3. 這個能力是否真的適合 `dev + ops`

只要其中兩題答案偏弱，就不要急著加進 v1。

## 命名規範

- command 名稱用短、直接、任務導向
- 避免同義重複
- 優先動詞 + 工作類型

建議範例：

- `plan`
- `build`
- `review`
- `debug`
- `ops-debug`
- `deploy-check`
- `doc-sync`

## Pull Request 檢查點

每次新增 pack 或 command 時，至少確認：

1. 是否更新對應 manifest
2. 是否補上文件
3. 是否有明確使用情境
4. 是否與既有內容重疊
