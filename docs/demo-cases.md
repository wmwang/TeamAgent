# Demo Cases

## 目的

這份文件提供部門內 training 或分享時可直接示範的情境，避免導入時只講抽象概念。

## Demo 1: 一般開發任務

情境：
新增某個 API 欄位，會影響 controller、service、validation、文件與測試。

示範順序：

1. 用 `/plan` 產出實作步驟與風險
2. 用 `/build` 執行
3. 用 `/review` 檢查 regression 與測試缺口

觀察重點：

- 是否能拆出合理步驟
- 是否有提到 schema 或 API 相容性風險
- review 是否能指出缺測
- 是否知道要補 API change 文件

## Demo 2: 開發除錯

情境：
CI 某個 test suite 突然開始不穩定，錯誤訊息不固定。

示範順序：

1. 用 `/debug` 收斂 root cause
2. 要求輸出最可能原因與驗證方式
3. 再決定是否做修復

觀察重點：

- 是否能聚焦而不是發散亂猜
- 是否真的用 evidence 支持結論

## Demo 3: Incident Triage

情境：
某服務 latency 突增，錯誤率升高，前一小時剛部署過。

示範順序：

1. 用 `/ops-debug` 整理症狀與時間線
2. 用 `/deploy-check` 反推 rollback 標準
3. 補一份 runbook 更新需求

觀察重點：

- 是否先處理營運風險
- 是否把 mitigation 與 follow-up 分開
- 是否能轉成可重用知識

## Demo 4: 文件同步

情境：
值班同仁靠口耳相傳處理某個例行故障，缺乏正式 runbook。

示範順序：

1. 用 `/doc-sync` 判斷該補哪些文件
2. 套用 runbook template
3. 要求輸出最小可用版本

觀察重點：

- 是否能指出文件缺口
- 是否能產出可交接內容

## Demo 5: Release Readiness

情境：
某個服務要在非上班時段做部署，變更包含 schema 調整與 feature flag。

示範順序：

1. 用 `/plan` 先確認 rollout 方式
2. 用 `/deploy-check` 產出 deployment checklist
3. 套用 release checklist template

觀察重點：

- 是否有把 smoke test 與 rollback 分開
- 是否有提醒時段與 owner handoff
