---
slug: XYChart
title: 散布図
---

(XY Chart)

## サンプル

```mermaid
xychart-beta
    title "Sales Revenue"
    x-axis ["Jan", "Feb", "Mar"]
    y-axis "Revenue" 0 --> 100
    bar [10, 40, 70]
    line [10, 40, 70]
```

## 基本構文

`xychart-beta` キーワードで開始します。

### 軸の設定
`x-axis` には文字列配列を、`y-axis` には範囲を指定します。各ラベルは必ず引用符（`"`）で囲んでください。

```
x-axis ["Label1", "Label2", ...]
y-axis "Title" 最小値 --> 最大値
```

### グラフ種別の定義
以下のデータ系列が使用できます。

- `bar`: 棒グラフ
- `line`: 折れ線グラフ

:::note
現在のバージョンでは、日本語などの非ASCII文字が解析エラーになる場合があるため、アルファベットの使用を推奨します。
:::
