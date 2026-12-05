---
slug: Packet
title: パケット図
---

(Packet Diagram)

## サンプル

```mermaid
---
title: "簡単なパケット"
---
packet
0-15: "Source Port"
16-31: "Destination Port"
32-63: "Sequence Number"
```

## 基本構文

`packet` キーワードでネットワークパケットの構造を可視化します。

### ビット範囲の定義
`開始ビット-終了ビット` の形式でフィールドを定義します。

```
開始-終了: "フィールド名"
```

この記法により、ヘッダーの各ビットフィールドの配置を正確に表現できます。
