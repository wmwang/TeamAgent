# Team Rollout Guide

## 目標

這份文件是給部門 owner 或小組 lead 用的 rollout 指南，目標不是一次推滿功能，而是把使用習慣穩定建立起來。

## 建議預設

對大多數開發同仁：

- 安裝 preset: `developer`
- 內容: `core + dev`

對需要碰 production 或值班的同仁：

- 安裝 preset: `ops`
- 內容: `core + dev + ops`

對需要一起維護知識庫與 runbook 的小組：

- 安裝 preset: `full`
- 內容: `core + dev + ops + docs`

## 推行方式

### Week 1

- 先由 3 到 5 位種子使用者試用
- 只要求他們固定用 `/plan` 與 `/review`
- 回收哪些輸出最有用，哪些太空泛

### Week 2

- 對整個小組開放 `developer` preset
- 用真實工作項目示範 `/build`
- 將一個成功案例寫成 team example

### Week 3

- 對 ops 或 on-call 同仁加裝 `ops`
- 用真實 deploy 或 incident 模擬 `ops-debug` 與 `deploy-check`
- 開始要求重要變更補 `doc-sync`

## 培訓重點

每次 onboarding 只講四件事：

1. 先 plan，再 build
2. review 要看 findings，不是看語氣
3. incident 要留下 runbook 累積
4. AI 輸出需要被驗證，不是直接採用

## 管理者最該追的事

- 有沒有人持續使用
- 哪些 command 最常被用
- 哪些輸出最常被嫌太虛
- 哪些真實案例值得轉成標準模板

## 建議內部配套

- 一頁式 quick start
- 一個開發案例 demo
- 一個 incident 案例 demo
- 一個 release 案例 demo
- 每月一次內容裁剪，清掉沒價值的 command
