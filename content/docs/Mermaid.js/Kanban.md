---
slug: Kanban
title: かんばん図
---

(Kanban)

## サンプル

```mermaid
---
config:
  kanban:
    ticketBaseUrl: 'https://github.com/mermaid-js/mermaid/issues/#TICKET#'
---
kanban
  Todo
    [ドキュメント作成]
  [進行中]
    [開発]
  Done
    [リリース]
```

## 基本構文

`kanban` キーワードで開始します。タスク管理ボードを作成します。

### ステージ（カラム）の定義
ステージ名を書くことでカラムが作成されます。

```
StageName
```

### チケット（タスク）の定義
`[]` でタスクを定義します。

```
[タスク名]
```

## 設定
`config` セクションでチケットのURLリンクなどを設定可能です。
