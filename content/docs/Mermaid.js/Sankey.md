---
slug: Sankey
title: サンキー図
---

(Sankey Diagram)

## サンプル

```mermaid
---
config:
  sankey:
    showValues: true
---
sankey-beta

エネルギー源,電力,100
電力,工場,70
電力,家庭,30
```

## 基本構文

`sankey-beta` キーワードで開始します。フローの量を可視化します。

### データの定義
`ソースノード,ターゲットノード,値` の形式で流れを記述します。

```
source,target,value
```

## 設定
`config` セクションで値の表示有無（`showValues`）を制御できます。
