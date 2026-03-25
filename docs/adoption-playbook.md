# Adoption Playbook

## 推動重點

你前面判斷是對的，真正影響成效的通常不是工具數量，而是：

- 團隊是否知道什麼時候該用
- 團隊是否知道怎麼開始
- 團隊是否能在日常工作裡自然使用

所以導入策略不該是「先塞滿功能」，而是「先建立共同習慣」。

新手入口可直接搭配 [Quick Start](/Users/wmwangf/Documents/repo/TeamAgent/docs/quickstart.md)。

## 建議導入節奏

### Phase 1: 基線導入

目標是先讓大家都能裝好、會開始用。

- 預設安裝 `developer` preset
- 提供 15 到 30 分鐘 onboarding
- 只教三個命令：`/plan`、`/build`、`/review`

### Phase 2: Ops 加入

當開發團隊已經穩定使用後，再導入維運工作流。

- 對需要的人改安裝 `ops` preset
- 教 `ops-debug`、`deploy-check`
- 搭配真實 incident 或 deploy case 練習

### Phase 3: 文件內建化

讓 AI 輔助不只是生成程式，也能幫團隊沉澱知識。

- 對需要的人改安裝 `full` preset
- 教 `doc-sync`
- 把 runbook、onboarding、release note 納入變更流程

## 團隊教育內容

每個新使用者至少要知道：

1. 這套東西是幫助工作流，不是取代判斷
2. 先用少數高頻命令，不要一開始追求全功能
3. 每次使用都要看輸出是否合理
4. 跟文件一起用，效果比只有 prompt 好

## 管理者觀察指標

如果要判斷導入是否有效，可以追這些訊號：

- 是否真的有人固定使用 `/plan`
- review 品質是否變穩定
- incident 後是否更容易補 runbook
- onboarding 是否更快
- 常見問題是否逐步變成標準文件

## 建議配套

- 每個 pack 都有 demo case
- 每個 command 都有一個最短使用範例
- 每月回收一次使用回饋
- 只保留有實際價值的 command
