---
slug: Radar
title: レーダーチャート
---

(Radar Chart)

## サンプル

```mermaid
---
title: "スキル評価"
---
radar-beta
  axis j["Java"], s["SQL"], p["Python"]
  curve user["エンジニアA"]{85, 90, 80}

  max 100
  min 0
```

## 基本構文

`radar-beta` キーワードで開始します。複数の項目を比較するのに適した図です。

### 軸の設定
`axis` キーワードで評価項目（軸）を定義します。

```
axis 軸ID["軸ラベル"], ...
```

### データのプロット
`curve` キーワードで各データセットの値を指定します。

```
curve ユーザーID["ユーザー名"]{値1, 値2, ...}
```

### 範囲の設定
`max` と `min` でグラフの最小・最大値を制御します。
