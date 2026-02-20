---
title: 独自ドメイン/TLS証明書
description: 独自ドメイン/TLS証明書では、サイトで使用する独自ドメインとTLS証明書の設定ができます。
---

独自ドメイン/TLS証明書では、サイトで使用する独自ドメインとTLS証明書の設定ができます。

## 独自ドメイン/TLS証明書の確認方法

[環境設定] -> [独自ドメイン/TLS証明書]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/62713cf2807b358cf67476802092de60.png)

## 独自ドメイン/TLS証明書の項目説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e18944ba3437e136f893c4aeca36a527.png)

|項目   |説明  |
| :--- | :--- |
|独自ドメイン|KurocoFrontで利用するドメインを入力します。|
|独自APIドメイン|APIドメインとして利用するドメインを入力します。|
|リダイレクトドメイン|フロントエンドドメインへリダイレクトするリダイレクト元のドメインを入力します。|
|追加する|追加するをクリックすると認証に必要なDNSレコードの値が表示されます。|

## ドメイン追加後の表示

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0b05a4f489a61f546308249b3944966d.png)

### 独自ドメイン

|項目   |説明  |
| :--- | :--- |
|独自ドメイン|追加した独自ドメインが表示されます。|
|ドメイン所有権の確認|ドメイン所有権確認のためのレコード種別と値が表示されます。|
|ドメインを利用する為のDNSレコード(推奨)|ドメインを利用するためのCNAMEの値が表示されます。|
|ドメインを利用する為のDNSレコード(CNAMEが利用できない場合)|ドメインを利用するためのAレコードの値が表示されます。|

### 独自APIドメイン

|項目   |説明  |
| :--- | :--- |
|独自APIドメイン|追加した独自APIドメインが表示されます。|
|ドメイン所有権の確認|ドメイン所有権確認のためのレコード種別と値が表示されます。|
|ドメインを利用する為のDNSレコード(推奨)|ドメインを利用するためのCNAMEの値が表示されます。|
|ドメインを利用する為のDNSレコード(CNAMEが利用できない場合)|ドメインを利用するためのAレコードの値が表示されます。|

### リダイレクトドメイン

|項目   |説明  |
| :--- | :--- |
|リダイレクトドメイン|追加したリダイレクトドメインが表示されます。|
|ドメイン所有権の確認|ドメイン所有権確認のためのレコード種別と値が表示されます。|
|ドメインを利用する為のDNSレコード|ドメインを利用するためのAレコードの値が表示されます。|

:::danger 要注意
独自ドメインは一度追加すると変更ができません。間違って入力してしまった場合は、サポート宛にご連絡をお願いいたします。    
[フォームより問い合わせをする](https://kuroco.zendesk.com/)
:::

## 関連ドキュメント
- [KurocoFrontで独自ドメインを利用する手順](/ja/docs/tutorials/using-a-custom-domain-name-on-kurocofront/)
- [KurocoFrontで独自APIドメインを利用する手順](/ja/docs/tutorials/using-your-own-api-domain-with-kurocofront/)
- [別サイトで使用しているドメインをKurocoに切り替える際の手順](/ja/docs/tutorials/transferring-your-domain-from-another-site-to-kuroco/)
- [独自ドメイン登録後、kuroco-front.appのドメインをフロントエンドのステージサイトとして利用する](/ja/docs/tutorials/kurocofront-app-domain-for-front-end-staging-site/)