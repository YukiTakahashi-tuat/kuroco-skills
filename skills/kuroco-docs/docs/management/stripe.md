---
title: Stripe
description: Stripeの連携機能のための設定をします。
---

Stripeの連携機能のための設定をします。

## Stripeの確認方法
[外部システム連携] -> [Stripe]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/93bc8babb996b73c3a10c211cb888877.png)

## Stripeの項目説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/832561fb798ce9054dfa1a5e53125e19.png)

|項目   |説明  |
| :--- | :--- |
|ステータス|Stripe連携を有効にする場合はチェックを入れます。|
|公開可能キー|Stripeで確認した公開可能キーを入力します。|
|シークレットキー|Stripeで確認したシークレットキーを入力します。|
|ウェブフックシークレット|Stripeで作成した署名シークレットを入力します。|
|更新する|[更新する]をクリックすると設定を反映します。|

:::caution
Kuroco での Stripe連携を無効にすると ([有効にする] ボックスのチェックを外すと)、新しいサブスクリプションの追加のみが無効になります。既存のサブスクリプションは引き続き課金されますのでご注意下さい。　　
既存のサブスクリプションも無効にするには、Stripeのダッシュボードから作業してください。
:::

## 関連ドキュメント
- [Stripeと連携して有料会員の機能を実装する。](/ja/docs/tutorials/subscription-billing-with-stripe/)