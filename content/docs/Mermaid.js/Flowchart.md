---
slug: Flowchart
title: フローチャート
---

(Flowchart)

## サンプル

```
graph TD
    A[開始] --> B{判断};
    B -- はい --> C[処理1];
    B -- いいえ --> D[処理2];
    C --> E[終了];
    D --> E;
```

```mermaid
graph TD
    A[開始] --> B{判断};
    B -- はい --> C[処理1];
    B -- いいえ --> D[処理2];
    C --> E[終了];
    D --> E;
```

## 全体の設定

### タイトル

```
title フローチャートサンプル
```

```mermaid
graph TD
    title フローチャートサンプル
    A[開始] --> B[終了]
```

## ノード形状

### 長方形

```
A[長方形]
```

```mermaid
graph TD
    A[長方形]
```

### 角丸長方形

```
A(角丸長方形)
```

```mermaid
graph TD
    A(角丸長方形)
```

### 競技場型

```
A([競技場型])
```

```mermaid
graph TD
    A([競技場型])
```

### サブプロセス型

```
A[[サブプロセス型]]
```

```mermaid
graph TD
    A[[サブプロセス型]]
```

### 円筒型

```
A[(円筒型)]
```

```mermaid
graph TD
    A[(円筒型)]
```

### 円形

```
A((円形))
```

```mermaid
graph TD
    A((円形))
```

### 非対称形

```
A>非対称形]
```

```mermaid
graph TD
    A>非対称形]
```

### ひし形

```
A{ひし形}
```

```mermaid
graph TD
    A{ひし形}
```

### 六角形

```
A{{六角形}}
```

```mermaid
graph TD
    A{{六角形}}
```

### 平行四辺形

```
A[/平行四辺形/]
```

```mermaid
graph TD
    A[/平行四辺形/]
```

### 台形

```
A[/台形\]
```

```mermaid
graph TD
    A[/台形\]
```

## リンク

### 実線

```
A --- B
```

```mermaid
graph TD
    A --- B
```

### 実線(矢印)

```
A --> B
```

```mermaid
graph TD
    A --> B
```

### 実線(ラベル付き)

```
A -- ラベル --> B
```

```mermaid
graph TD
    A -- ラベル --> B
```

### 点線

```
A -.-> B
```

```mermaid
graph TD
    A -.-> B
```

### 太線

```
A ==> B
```

```mermaid
graph TD
    A ==> B
```

## 行コメント

`%% `から始まる行は行コメントとして扱われます。


## ブロックコメント

`%%{ `から`%%}`まではブロックコメントとして扱われます。
