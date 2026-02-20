---
title: VAddy
category: アカウント設定
weight: 1
---

ここではVAddyの申込と、連携機能のための設定を実施できます。

## VAddyの確認方法
[外部システム連携] -> [VAddy]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d677b533cad527c1f106cc57e71be939.png)

## VAddyの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3bed664ca45798674eb7a6a95ad50c31.png)

|項目   |説明  |
| :--- | :--- |
|VAddyの申し込みはこちらから|クリックすると、VAddyの申込ページにサービスコードが適用された状態で遷移します。|
|Server FQDN|VAddyのプロジェクトに登録するServer FQDNが表示されます。|
|User ID (VADDY_USER)|VAddyに登録したUser IDを入力します。|
|API Auth Key (VADDY_TOKEN)|VAddyのWebAPI設定の画面から取得したAPI Auth Key (VADDY_TOKEN)を入力します。|
|プロジェクトID|VAddyで登録したプロジェクトのプロジェクトIDを入力します。|
|Project number|VAddyで登録したプロジェクトのnumberを入力します。|
|認証ファイル|VAddyで取得したサーバー所有者確認用の認証ファイルのファイル名を入力します。<br/>htmlの中身ではなく、`vaddy-`から始まり、`.html`で終わるファイル名となります。|
|Crawl ID|VAddyで登録したクロールのCrawl IDを入力します。|
|更新する|クリックすると入力した内容を反映します。|

## 関連ドキュメント
- [VAddyと連携してAPIエンドポイントに対する自動診断を設定する。](/ja/docs/tutorials/integrating-with-vaddy/)