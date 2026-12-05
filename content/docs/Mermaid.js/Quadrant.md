---
slug: Quadrant
title: クワドラントチャート
---

(Quadrant Chart)

## サンプル

```mermaid
quadrantChart
    title 戦略マトリクス
    x-axis 低 --> 高
    y-axis 低 --> 高
    quadrant-1 攻め
    quadrant-2 検討
    quadrant-3 撤退
    quadrant-4 改善
    アイテムA: [0.3, 0.6]
    アイテムB: [0.7, 0.8]
```

## 基本構文

`quadrantChart` キーワードで開始します。2つの軸でデータを4象限に分類します。

### 軸の設定
`x-axis` と `y-axis` で軸の範囲ラベルを指定します。

```
x-axis 最小ラベル --> 最大ラベル
```

### 象限のラベル
`quadrant-1` から `quadrant-4` で各象限の名前を定義します。

### アイテムの配置
`[x, y]` の座標（0.0〜1.0）で各アイテムを配置します。

```
アイテム名: [x, y]
```
