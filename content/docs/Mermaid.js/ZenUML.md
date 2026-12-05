---
slug: ZenUML
title: ZenUML図
---

(ZenUML)

## サンプル

```mermaid
zenuml
    Alice->Bob: Hello
```

## 基本構文

`zenuml` キーワードで開始します。シーケンス図をより直感的なDSLで記述します。

:::warning
Mermaid.jsでの実装において動作が不安定な場合があります。
:::

### メッセージ送信
参加者間でのメッセージのやり取りを記述します。

```
参加者1->参加者2: メッセージ内容
```
