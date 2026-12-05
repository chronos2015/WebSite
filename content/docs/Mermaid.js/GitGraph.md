---
slug: GitGraph
title: gitグラフ
---

(Git Graph)

## サンプル

```mermaid
gitGraph
    commit
    branch develop
    checkout develop
    commit
    checkout main
    merge develop
    commit
```

## 基本構文

`gitGraph` キーワードで開始します。

### 基本コマンド
- `commit`: コミットを作成します。
- `branch <name>`: 新しいブランチを作成します。
- `checkout <name>`: 指定したブランチに切り替えます。
- `merge <name>`: 指定したブランチを現在のブランチにマージします。

## コミットのカスタマイズ
IDやメッセージを付与できます。

```
commit id: "a1" msg: "Initial commit"
```

## 設定

`%%{init: {'gitGraph': {'mainBranchName': 'master'}}}%%` のようにしてブランチ名等の初期設定が可能です。
