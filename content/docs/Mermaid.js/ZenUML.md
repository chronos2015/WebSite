---
slug: ZenUML
title: ZenUML図
---

(ZenUML)

## サンプル

```mermaid
sequenceDiagram
    Alice->>Bob: Hello
```

## 基本構文

`zenuml` キーワードで開始しますが、現在のMermaid.jsでは `sequenceDiagram` の構文が最も安定して動作します。

:::warning
Mermaid.jsでは `zenuml` キーワードは現在サポートされていないため、`sequenceDiagram` 構文で代用してください。
:::

### メッセージ送信
参加者間でのメッセージのやり取りを記述します。

```
参加者1->参加者2: メッセージ内容
```
