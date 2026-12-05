---
slug: Mindmap
title: マインドマップ
---

(Mindmap)

## サンプル

```mermaid
mindmap
  root((Root))
    Topic1
      SubTopic1
      SubTopic2
    Topic2
      SubTopic3
```

## 基本構文

`mindmap` キーワードで開始します。インデント（スペース）を使用して階層を表現します。

```
mindmap
  RootNode
    ChildNode1
    ChildNode2
      GrandChildNode1
```

## ノードの形状

ノードの形状は括弧の種類によって指定できます。

- `()` : 丸型
- `(())` : 楕円型
- `[]` : 四角型
- `()` : 雲型（※指定方法に注意）

```mermaid
mindmap
  root((丸型))
    square[四角型]
    cloud)雲型(
```
