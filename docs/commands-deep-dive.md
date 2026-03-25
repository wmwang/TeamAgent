# Commands Deep Dive

## 先看一個核心觀念

TeamAgent 的 command 不是要模擬很多厲害角色，而是要縮短使用者從「我現在遇到什麼事」到「我該怎麼用 AI」之間的距離。

因此每個 command 的命名都盡量直接，讓人一看到就知道：

- 這是做什麼的
- 什麼時候該用
- 預期會得到什麼

## `/plan`

### 它真正解決什麼問題

很多 AI 使用失敗，不是模型不夠強，而是使用者太早跳進實作。  
`/plan` 的作用，就是逼整個互動先完成三件事：

- 對齊任務邊界
- 說出假設
- 定義驗證方式

### 什麼時候一定要用

- 任務跨多個檔案或多個系統
- 需求描述不完整
- 變更涉及 rollout、schema、相容性或維運風險

### 常見誤用

- 把很小的改字串任務也先 plan，造成流程太重
- 產出很多步驟，但沒有風險與驗證

## `/build`

### 它真正解決什麼問題

AI 實作最常見的問題不是「寫不出來」，而是：

- scope 漫出去
- 偷改太多東西
- 不尊重 repo 既有習慣

`/build` 的價值，是把實作行為收斂成「依計畫做最小可行改動」。

### 它和 `/plan` 的關係

`/build` 不是獨立存在的，它最好是吃已經明確的 plan。  
如果沒有 plan，它就很容易開始自行補完需求。

## `/review`

### 它真正解決什麼問題

很多 AI review 會變成：

- 語氣很客氣
- 建議很多
- 真正重要的 bug 反而沒排前面

所以 TeamAgent 的 `/review` 刻意要求：

- findings first
- severity ordered
- bugs / regressions / tests / ops risk 優先

### 它為什麼重要

這個 command 是團隊品質收斂的關鍵。  
如果 `/review` 的習慣建立起來，團隊就比較不容易把 AI 當成只會幫忙寫 code 的工具。

## `/debug`

### 它真正解決什麼問題

很多 AI 在 debug 情境下會列一大堆可能原因，但這對工程現場幫助不大。  
`/debug` 的目標是逼輸出收斂到：

- 最可能的 root cause
- 支持這個判斷的 evidence
- 最快的安全修法

### 為什麼它要和 `/ops-debug` 分開

因為開發除錯與營運除錯的關注點不同。  
前者重點在修正，後者重點常常先是止血與風險判斷。

## `/ops-debug`

### 它真正解決什麼問題

incident 情境下，最怕的是資訊很多，但沒有人先整理：

- 影響範圍
- 時間線
- 可能原因
- 當下要不要 rollback

`/ops-debug` 的角色不是做深度架構設計，而是幫忙把混亂現場變成可以決策的狀態。

### 它適合怎麼用

- 搭配 alert、logs、metrics、deploy history
- 先求症狀與時間線清楚
- 再求 root cause

## `/deploy-check`

### 它真正解決什麼問題

很多 release 問題不是因為 code 爛，而是因為上線前沒把風險與 rollback 條件講清楚。  
`/deploy-check` 的作用是把 deployment thinking 結構化。

### 它特別適合哪種團隊

- 有值班制度
- 有夜間部署
- 有 feature flag 或 schema change
- 多服務相依明顯

## `/doc-sync`

### 它真正解決什麼問題

很多團隊並不是不知道文件重要，而是變更完成後很難回頭補。  
`/doc-sync` 的價值，是把「該補什麼文件」這件事本身變成可被指令化的工作。

### 它最有價值的地方

不是幫你寫出漂亮文件，而是幫你發現知識缺口。

### 什麼情況應該強制使用

- 影響 onboarding
- 影響 deploy 或 incident handling
- 改了 setup、config、SOP、API contract

## 為什麼命令數量要少

很多外部套件會提供很多命令，短期看起來很強。  
但在團隊導入時，命令越多，通常代表：

- 學習門檻越高
- 重疊越多
- support 成本越高

因此 TeamAgent v1 刻意只保留少數高頻 command。  
這不是保守，而是為了讓團隊真的能記住並形成習慣。
