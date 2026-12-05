---
slug: Sankey
title: サンキー図
---

(Sankey Diagram)

## サンプル

```mermaid
sankey-beta
"Energy Source","Electricity",100
"Electricity","Factory",70
"Electricity","Home",30
```

## 基本構文

`sankey-beta` キーワードで開始します。フローの量を可視化します。

### データの定義
`"ソースノード","ターゲットノード",値` の形式で流れを記述します。
ノード名は必ず引用符（`"`）で囲んで記述してください。また、現在のMermaid.jsの実装では日本語のノード名が解析エラーになる場合があるため、アルファベットでの記述を推奨します。

```
"Source","Target",Value
```

## 設定
`config` セクションで値の表示有無（`showValues`）を制御できます。
