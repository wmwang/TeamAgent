# Installer Deep Dive

## 為什麼 installer 不是小事

很多工程團隊會把 installer 視為附屬品，覺得只要能跑就好。  
但在內部工具推廣時，installer 其實直接決定了三件事：

1. 是否有人願意開始裝
2. 是否容易被資安接受
3. 是否方便後續支援與更新

所以 TeamAgent 把 installer 當成產品的一部分設計，而不是最後才補的腳本。

## 為什麼是單一入口

如果安裝方式很多，對維護者來說是彈性，對使用者來說通常是混亂。

單一入口的好處是：

- 文件只要教一條主路徑
- support 問題更容易重現
- 新人比較不會從第一步就選錯

因此 TeamAgent 以 `install.sh` / `install.ps1` 作為統一入口，而不是讓使用者自己去找要複製哪些檔案。

## 為什麼需要 preset

`preset` 的價值不是省幾個字，而是把組織治理放進安裝流程。

例如：

- `developer` 代表一般開發預設
- `ops` 代表涉及 production 的人
- `full` 代表同時負責交付與知識沉澱的角色

這樣管理者在 rollout 時就不是說「自己看著裝」，而是可以指定標準配置。

## 為什麼保留 packs

只用 preset 不夠，因為 preset 解決的是常見組合，pack 解決的是可維護性。

當未來內容增加時：

- pack 是內容歸屬單位
- manifest 是安裝清單單位
- preset 是對使用者公開的建議組合

這三層分開，才不會未來一擴充就全部混在一起。

## 為什麼需要 dry-run

在內部環境，很多使用者不是不想裝，而是不想先動到自己的環境。  
`dry-run` 可以先回答兩個問題：

- 到底會複製哪些檔案
- 會寫到哪裡

這對受控環境尤其重要，因為它能降低心理與制度阻力。

## 為什麼要寫 metadata

`.teamagent-version` 與 `.teamagent-install.json` 看起來很小，但對後續治理很有用。

它們讓你知道：

- 目前裝的是哪個版本
- 裝了哪些 packs
- 目標目錄是什麼

如果沒有這些資訊，未來要支援更新、回報問題、或做環境盤點都會很痛苦。

## 為什麼 Windows 不是只靠 Git Bash

技術上 Git Bash 可以讓 `install.sh` 在很多 Windows 電腦上跑起來。  
但從 rollout 的角度，這不夠好，因為：

- 一般使用者不一定熟 Git Bash
- IT 文件更難標準化
- 路徑與執行環境說明會比較混亂

所以 TeamAgent 補了 PowerShell 版 installer，目的是讓 Windows 成為正式受支持平台，而不是只是「理論上可用」。
