---
slug: Requirement
title: 要件図
---

(Requirement Diagram)

## サンプル

```mermaid
requirementDiagram

    requirement req1 {
    id: 1
    text: ログイン機能
    risk: low
    verifymethod: inspection
    }

    element component {
    type: simulation
    }

    component - satisfies -> req1
```

## 基本構文

`requirementDiagram` キーワードで開始します。システム要件を定義します。

### 要件の定義
`requirement` で要件の内容、リスク、検証方法を指定します。

```
requirement 要件ID {
    id: 1
    text: 要件のテキスト
    risk: high | medium | low
    verifymethod: test | inspection | analysis
}
```

### 要素の定義
`element` でシステム構成要素を指定します。

```
element 要素名 {
    type: 種類
}
```

### 関係の定義
要件と要素の関係（`satisfies`, `derives` など）を矢印で結びます。
