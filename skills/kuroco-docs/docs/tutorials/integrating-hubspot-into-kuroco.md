---
title: Hubspot連携方法
description: KurocoではHubspotと連携することで、バッチ処理でHubSpotのデータと同期することができます。
---

:::caution
調整中のため、本機能はご利用いただけません。更新までしばらくお待ちください。
:::

KurocoではHubspotと連携することで、バッチ処理でHubSpotのデータと同期できます。

:::caution
Hubspot側の仕様の変更により、APIの取得方法が本チュートリアルと異なる箇所がある場合もございます。詳細は[Hubspot](https://www.hubspot.jp/)で最新情報をご確認ください。
:::

## Hubspotの設定
まずはHubspotを設定します。今回は無料アカウントで登録します。

### アカウントを作成する 

[Hubspot](https://www.hubspot.jp/)より、「無料で試す」をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/6181d8e11bab7907b118b87eccef44d9.jpg)
「無料版を使ってみる」をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/fa5dbde59541603ddb5056c169c083e5.png)
フォームよりアカウント登録します。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/98611315f1fa543a70b468767d1b918c.png)
登録したメールアドレスに確認メールが届くので、クリックしアカウント登録完了です。

### 非公開APIを作成する
次に、Kuroco連携用の非公開APIを作成します。

Hubspotにログインし、ナビゲーションバーより [設定アイコン]をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/b6edbc1468ad094727f0d8cef0fa093c.png)
左のサイドバーメニューで、［連携］->［非公開アプリ］をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/63f3388baf19c686f3939000141bf533.png)

[非公開アプリを作成]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2c9a19dec26c6f0b23e1d61c1cd551c1.png)


アプリ作成画面の「基本情報」タブより、アプリの基本情報を入力します。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/caf91affb1ccbacf428cf556b30439be.png)
「スコープ」タブよりスコープを選択します。
スコープを検索より、`crm.objects.contacts`の「読み取り」にチェックを入れ、「アプリを作成」をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/36e23c3fb20ffe9a46bd6872fdd95877.png)

ポップアップにてメッセージが表示されるので「作成を続行」をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/4206dc1403d1629dfed6c54ce94cf4be.png)

アプリが作成され、トークンが表示されます。後ほど利用するので、こちらのトークンをコピーしておいてください。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/8336f2e7a2561787a7aea554d2bf91c0.png)
## Kurocoの設定
ここからはKurocoの管理画面にて作業します。

### KurocoとHubSpotを連携する  
Kuroco管理画面にアクセスし、[外部システム連携] -> [HubSpot]をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e7dcec20ab41b0cae44ea23c08973385.png)
「Access token」に先ほど取得したトークンを入力して、[更新する]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4ab65dc4d49f9a15347c5deb07f7cbf7.png)

以上でKurocoとHubSpotの連携が完了しました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/db2d926b83f238445e6be6913d61b377.png)
