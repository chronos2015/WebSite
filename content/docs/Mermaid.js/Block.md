---
slug: Block
title: ブロック図
---

(Block Diagram)

## サンプル

```mermaid
block-beta
columns 2
  block:A
    A1
    A2
  end
  block:B
    B1
    B2
  end
  A --> B
```

## 基本構文

`block-beta` キーワードで開始します。

### カラムの設定
`columns` で横一列に並べる要素数を指定します。

```
columns 3
```

### ブロックの定義
`block` ～ `end` で要素をグルーピングします。

```
block:ID
  要素1
  要素2
end
```

## 接続と装飾

要素間の接続は `-->` を使用し、`style` で色や枠線をカスタマイズできます。

```
A --> B
style A fill:#f9f,stroke:#333
```
