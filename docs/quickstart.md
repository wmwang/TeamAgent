# Quick Start

## 三分鐘上手

1. 從內部來源 clone 這個 repo
2. 執行 `./install.sh --preset developer`（使用 Claude）或 `./install.sh --agent cline --preset developer`（使用 Cline）
3. 打開 agent 的安裝目錄，確認有 `TEAMAGENT.md`
4. 先從 `/plan`、`/build`、`/review` 三個 command 開始

## 建議第一週用法

- 任務開始前先跑一次 `/plan`
- 寫完或改完後跑一次 `/review`
- 如果改動會影響 setup、維運或交接，再跑 `/doc-sync`

## 不要一開始做的事

- 不要同時學太多 command
- 不要把輸出直接當正確答案
- 不要為了追求完整而加太多 pack
