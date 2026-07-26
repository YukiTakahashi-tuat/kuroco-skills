---
title: EC機能 API設定とSwagger UIを利用した動作確認の方法
category: EC
weight: 1
---

本チュートリアルでは、ECサイト構築の際、必要になるAPIの設定とSwagger UIを使った注文手順の確認方法を記載します。  
本手順では[EC機能 店舗情報の設定と商品登録の方法](/ja/docs/tutorials/ec-management/)のチュートリアルの設定が既に行われている前提となります。

## APIの作成
まずはEC用のAPIを作成します。  
APIのページから[新しいAPIを作成する]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e065a41adaca8667b3c4da0adc6b0d58.png?witdh=600)
Title, Version, Descriptionを入力して[ADD]をクリックします。
今回は下記のように設定しました。

| 設定項目 | 設定           |  
| :------- | :------------- | 
| Title | EC API | 
| Version | 1 |
| Description | EC |

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/8512ce0dc495ae5f44a8136c00ce804b.png?witdh=600)
次にセキュリティの設定します。  
先ほど作成したAPIのページから[セキュリティ]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/b93b4383041ef8ead2dd91ee38bf97cc.png?witdh=600)
セキュリティをDynamic TokenもしくはCookieに設定します。  
今回はCookieに設定して進めて行くので、Cookieを選択し[Save]をクリックします。  
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/fd7b127d056d80b5ead4a98823ea9f52.png?witdh=600)
参考：セキュリティ設定については[API Security](/ja/docs/management/api-security/)を参照ください。



次にCORSの設定します。 
先ほど作成したAPIのページから[CORSを設定する]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/2f099b06209178f56c780379beb04775.png?witdh=600)
下記のように設定し、[Save]をクリックします。

|設定項目 |設定 |
| :--- | :---- |
|CORS_ALLOW_ORIGINS|<li>管理画面URL</li><li>フロントエンド ドメイン</li><li>ローカルドメイン(例：http://localhost:3000)</li>|
|CORS_ALLOW_METHODS|<li>GET</li><li>POST</li>|

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/887cfcda7645b14882b3ef0b691196d0.png?witdh=600)
## エンドポイントの作成
次にエンドポイントを作成します。
APIのページから[Configure Endpoint]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/a70c4b90a07e9a0bfdf7d5b269339f2c.png?witdh=600)
注文に必要なエンドポイントは下記になりますのでそれぞれ作成してください。

**ログイン用エンドポイント**  

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| パス | login |             |
|  | 有効/無効 | 有効 |
| モデル | カテゴリー | 認証 |
|  | モデル | Login |
|  | オペレーション | Login_challenge |

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/56405d93e2a5199164b547d36eb9009c.png?witdh=600)
**プロフィール情報取得用エンドポイント**  

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| パス | user/profile |             |
|  | 有効/無効 | 有効 |
| モデル | カテゴリー | 認証 |
|  | モデル | Login |
|  | オペレーション | profile |

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/6c5b0a76f3e9534a0a1a02dddb98f551.png?witdh=600)
**カートへの商品追加用エンドポイント**  

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| パス | ec/cart/add |             |
|  | 有効/無効 | 有効 |
| モデル | カテゴリー | EC |
|  | モデル | ECCart |
|  | オペレーション | add |

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/224597823d1ad675121c6eef140d14ca.png?witdh=600)
**商品処理用エンドポイント**  

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| パス | ec/order/purchase |             |
|  | 有効/無効 | 有効 |
| モデル | カテゴリー | EC |
|  | モデル | ECOrder |
|  | オペレーション | purchase |

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/89f8cc81101109929e41a9b69f16b814.png?witdh=600)
以上でエンドポイントの作成完了です。今回は下記４つのエンドポイントを作成しました。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/da7ad5e21950c19ac00cf08f0a4eceb6.png?witdh=600)
## APIの動作確認
エンドポイントの設定ができたら、対象のエンドポイントをSwaggerUIで動作させ、商品の購入ができることを確認していきます。  

### ログイン
今回のケースでは会員として登録済みのメンバーにログインをさせた状態での購入を想定していますので、SwaggerUI画面からログイン処理を行う必要があります。

:::info
注文時に利用する為、[メンバー編集](/ja/docs/management/member/#メンバーの編集)の[プロフィール情報]ページでログインに使用するメンバーの住所登録は事前に行っておいてください。  
:::

APIのページから[Swagger UI]をクリックしてSwagger UIのページに遷移します。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/45f20eeae4a5be402fadd2d9c432c2e7.png?witdh=600)
`login`のエンドポイントをクリックします。  
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/4dd71a57c6b306edba4519fd8c367d7e.png?witdh=600)
[Try it out]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e0a9516a0cded35ec92621846dfd7901.png)
Request bodyフィールドが表示されますので、下記のようにログイン情報を記載して、[Execute]をクリックします。
```json title="Request body"
{
  "email": "YOUR_MAIL_ADDRESS@example.com",
  "password": "PASSWORD",
  "login_save": 0
}
```

:::caution
`YOUR_MAIL_ADDRESS@example.com` と `PASSWORD` にはご自身のメールアドレスとパスワードを入力ください。
:::

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/1933be946296c9907ec0edd502612bf5.png?witdh=600)
ログインに成功すると、レスポンスコード:200でデータがレスポンスされます。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/3f30f3640a1786036fb7d3961a739da0.png)
補足)APIのセキュリティ設定をDynamic Tokenで利用する場合  
リクエストヘッダにトークンを付与する必要があるので、[Swagger UIを利用して、APIのセキュリティを確認する](/ja/docs/tutorials/how-to-use-swagger-ui/)で説明しているログインの方法を参照してください。

### カートIDの取得
ログイン処理が完了したらカートIDを取得します。  
カートIDはログインユーザーの情報に紐づけされているため、profileのエンドポントから取得します。  
`user/profile`のエンドポイントをクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/501b5bce1639f66e729ca61fc21379f7.png?witdh=600)
[Try it out]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/50033fae47251e04d824a78a491c901a.png?witdh=600)
[Execute]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/d9fe6a7b62cff772bd04f01ff61fb92f.png?witdh=600)
レスポンスコード:200でデータがレスポンスされますので、`ec_cart_id`の値をメモしておきます。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e294dcbab9e9df6d007a8186d3f1ac23.png?witdh=600)
このケースでは`1306`がカートIDとなります。

### カートに商品を追加する
購入したい商品の商品IDを確認し、そのIDを指定して商品をカートに追加します。  
まずは[商品設定](/ja/docs/management/ec-product-edit/)のページを参考に購入したい商品のIDを確認します。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/84f52803418c5b38182c8dbc51fddc67.png?witdh=600)
このケースでは`41211`が商品IDとなります。

Swagger UIのページに戻り、`/ec/cart/add`のエンドポイントをクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e837ec77b5c9042038eb6bb9f96c3662.png?witdh=600)
[Try it out]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/03d58c403ff909ca6ff7981f443821c4.png?witdh=600)
Request bodyフィールドが表示されますので、下記のようにカートIDと、商品の情報を記載して、[Execute]をクリックします。

設定が必要なパラメータは下記の通りです。

- ec_cart_id: 事前に確認したカートID
- product_id: 購入する商品ID
- quantity: 購入個数

今回は下記のように設定しました。

| 設定項目 | 設定           |  
| :------- | :------------- | 
| ec_cart_id | 1306 | 
| product_id | 41211 |
| quantity | 1 |

```json title="Request body"
{
  "ec_cart_id": 1306,
  "item": {
    "product_id": 41211,
    "quantity": 1
  }
}
```

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/2b9281dbdd95d495506cb53e0a18fa11.png?witdh=600)
商品の追加が完了すると、レスポンスコード:200でデータがレスポンスされ、`messages`に`"新規追加しました。"`の表示がされます。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/a1dc94f8fd675429a0b986dc6e162a02.png?witdh=600)
### カートの商品を購入する
商品の購入時、支払方法を指定する必要があるので、[支払方法設定](/ja/docs/management/ec-paymenttype-list/)のページで、支払い方法のIDを確認します。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/9780524c1949625a55477bf66d37b3f9.png?witdh=600)今回は銀行振込のID`58`で購入します。

Swagger UIのページに戻り、`/ec/order/purchase`のエンドポイントをクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/cde401f6ecfe3d6872ea6c5730808ab1.png?witdh=600)
[Try it out]をクリックします。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/71ede3dba7b6c1866cf9ed31a983fa3f.png?witdh=600)
Request bodyフィールドが表示されますので、下記のようにカートIDと支払方法のIDを記載して、[Execute]をクリックします。

設定が必要なパラメータは下記の通りです。

:::caution
今回は必須パラメータのみで進めます。他のパラメータは状況に応じて変更をしてください。  
ec_cart_id: 事前に確認したカートID  
ec_payment_id: 決済する支払い方法のID  
:::

今回は下記のように設定しました。

| 設定項目 | 設定           |  
| :------- | :------------- | 
| ec_cart_id | 1306 | 
| ec_payment_id | 58 |

```json title="Request body"
{
  "ec_cart_id": 1306,
  "ec_payment_id": 58
}
```
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e68931e1a2f4d83de242ce0a1f2956c4.png?witdh=600)
商品の購入が完了すると、レスポンスコード:200でデータがレスポンスされ、`messages`に`"注文が完了しました。"`、`ids`に注文IDが返却されます。  
また、購入者のメールアドレス宛に「ご購入完了のお知らせ」のメールが届きます。  
注文はカートの状態により配送単位で複数に分かれることもあります。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/ccd634ca3331d41476fd6cb6ca805819.png?witdh=600)
## 注文情報の確認
先ほどSwagger UIを利用して購入した注文は[注文一覧](/ja/docs/management/ec-order-list/)から確認できます。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/fba6f8eeba5c77c0d11f855365ef2ce6.png?witdh=600)
以上でECサイト構築の際、必要になるAPIの設定とSwagger UIを使った注文手順の確認方法の説明を終了します。

## 関連ドキュメント
- [管理画面よりECの設定を行う](/ja/docs/tutorials/ec-management/)
- [ECサイト構築に必要なAPIの設定を行う](/ja/docs/tutorials/ec-api/)
- [ECサイトを作成する フロントエンドを作成する](/ja/docs/tutorials/ec-front-end/)
- [Swagger UIを利用して、APIのセキュリティを確認する](/ja/docs/tutorials/how-to-use-swagger-ui/)
- [API セキュリティ](/ja/docs/management/api-security/)
- [ECのAPIでカード決済を行うには？](/ja/docs/faq/how-can-i-get-card-token/)
