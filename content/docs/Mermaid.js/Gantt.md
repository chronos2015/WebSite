---
slug: Gantt
title: ガントチャート
---

(Gantt Chart)

## サンプル

```mermaid
gantt
    title プロジェクトのタイムライン
    dateFormat  YYYY-MM-DD
    section 開発
    要件定義      :done,    des1, 2024-01-01, 2024-01-10
    設計          :active,  des2, 2024-01-11, 2024-01-20
    実装          :         des3, 2024-01-21, 2024-02-15
```

## 基本構文

`gantt` キーワードで開始し、日付形式やタスクを定義します。

### 日付設定
`dateFormat` で入力する日付の形式を指定します。

```
dateFormat  YYYY-MM-DD
```

## タスクの定義

`section` でタスクをグループ化し、タスクを定義します。

```
section グループ名
  タスク名 : 状態, ID, 開始日, 終了日
```

### 状態オプション
- `done`: 完了
- `active`: 進行中
- `crit`: クリティカルタスク
- (空欄): 未着手

## タイムラインの調整

`axisFormat` で日付表示のフォーマットを指定できます。

```
axisFormat %m/%d
```
