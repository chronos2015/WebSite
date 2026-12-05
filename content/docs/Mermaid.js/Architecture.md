---
slug: Architecture
title: アーキテクチャ図
---

(Architecture)

## サンプル

```mermaid
architecture-beta
    group api(cloud)[API]

    service db(database)[Database] in api
    service disk1(disk)[Storage] in api
    service server(server)[Server] in api

    db:L -- R:server
    disk1:T -- B:server
```

## 基本構文

`architecture-beta` キーワードで開始します。システム構成要素（サービス）をグループ化して配置します。

### グループの定義
`group` キーワードで親となる枠（クラウド、サーバーなど）を作成します。

```
group グループ名(型)[表示名]
```

### サービスの定義
`service` キーワードで各要素を配置します。

```
service サービス名(型)[表示名] in 親グループ名
```

## 接続の定義
`:` を使用して、要素間の接続線と方向を指定します。

- `L` (Left)
- `R` (Right)
- `T` (Top)
- `B` (Bottom)

```
サービスA:L -- R:サービスB
```
