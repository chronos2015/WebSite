---
slug: Gantt
title: ガントチャート
---

(Gantt Chart)

## サンプル

```
gantt
    title プロジェクトのタイムライン
    dateFormat  YYYY-MM-DD
    section 開発
    要件定義      :done,    des1, 2024-01-01, 2024-01-10
    設計          :active,  des2, 2024-01-11, 2024-01-20
    実装          :         des3, 2024-01-21, 2024-02-15
```

```mermaid
gantt
    title プロジェクトのタイムライン
    dateFormat  YYYY-MM-DD
    section 開発
    要件定義      :done,    des1, 2024-01-01, 2024-01-10
    設計          :active,  des2, 2024-01-11, 2024-01-20
    実装          :         des3, 2024-01-21, 2024-02-15
```

## 全体の設定

### タイトル

```
title プロジェクトスケジュール
```

```mermaid
gantt
    title プロジェクトスケジュール
    dateFormat  YYYY-MM-DD
    section タスク
    A : 2024-01-01, 2024-01-05
```

## セクション

タスクをグループ化します。

```
section グループ名
```

```mermaid
gantt
    dateFormat  YYYY-MM-DD
    section グループA
    A : 2024-01-01, 2024-01-02
    section グループB
    B : 2024-01-03, 2024-01-04
```

## タスクの状態

### 完了

```
:done
```

### アクティブ

```
:active
```

### 未着手

デフォルトは未着手です。

```
:crit
```

## 行コメント

`%% `から始まる行は行コメントとして扱われます。


## ブロックコメント

`%%{ `から`%%}`まではブロックコメントとして扱われます。
