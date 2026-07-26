---
title: Swagger UIを利用して、APIのセキュリティを確認する
category: API
weight: 1
---

Kurocoでは、作成したAPIごとに動作や仕様を確認する用途として、Swagger UIを利用できます。  

このチュートリアルでは、下記パターンのセキュリティ設定で、実際に記事データをSwagger UI上で確認する方法を紹介します。

- [セキュリティ設定：なし で記事データを表示する](#セキュリティ設定なし-で記事データを表示する)
- [セキュリティ設定：Cookie で記事データを表示する](#セキュリティ設定cookie-で記事データを表示する)
- [セキュリティ設定：静的アクセストークン で記事データを表示する](#セキュリティ設定静的アクセストークン-で記事データを表示する)
- [セキュリティ設定：動的アクセストークン で記事データを表示する](#セキュリティ設定動的アクセストークン-で記事データを表示する)
- [セキュリティ設定：特権付き静的トークン で記事データを表示する](#セキュリティ設定特権付き静的トークン-で記事データを表示する)

参考) APIのセキュリティ設定については、[API Security](/ja/docs/management/api-security/)を参照してください。


## Swagger UIについて
Swagger UIは、APIの標準仕様であるOpenAPIをWEB上で可視化するオープンソースのプレイグラウンドです。  
Swagger UIの詳細な使い方はこのチュートリアルでは省略しますので、詳しくは[Swagger公式サイト](https://swagger.io/tools/swagger-ui/)をご確認ください。


## Swagger UI画面の表示方法
サイドメニューより[API]を選択し、API画面より[Swagger UI]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/194e0a1cd896a95dec3ea906e3da8492.png)

Swagger UI画面が表示されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b060e05308da8218767ede8d58c88817.png)

## 前提条件
今回はすでに基本的なAPIが作成済みであることを前提としています。  
まだAPIを作成していない場合は、[「KurocoとNuxt.jsで、コンテンツ一覧ページを作成する」](/ja/docs/tutorials/integrate-kuroco-with-nuxt/)を参考に、APIの設定をお願いいたします。

それではSwagger UI上で記事データを確認していきます。

## セキュリティ設定：なし で記事データを表示する

ここではAPIのセキュリティ設定：なしの状態で、下記２点をSwagger UI上で確認します。
- エンドポイントのAPIリクエスト制限が`制限無し`のときは正常にリクエスト/レスポンスする
- エンドポイントのAPIリクエスト制限が`制限無し`**以外**のときはリクエストが拒否される

#### エンドポイントのAPIリクエスト制限が`制限無し`のときは正常にリクエスト/レスポンスする
まずはエンドポイントのAPIリクエスト制限が`制限無し`のときの確認をします。

**1. セキュリティ設定を変更する**  
まずAPIのセキュリティ設定を変更します。  
API画面より、セキュリティの[設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f9e7bd7f7f498e57304e69c1de410d7.png)

セキュリティより、APIのセキュリティ設定を[無し]に変更し、[更新する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/73e9ddb6873c98c06909646f8f4579a9.png)

:::tip
エンドポイントにAPIリクエスト制限をかけている場合はセキュリティの変更前に外してください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1f2f4ab6d080e42735f1a011b3d6dfe6.png)
:::

**2. Swagger UI画面にて表示を確認する**  
[Swagger UI]をクリックしてSwagger UI画面に移動します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2bdd61536ffc429a5fd487252ca4523.png)  

`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

レスポンスコード:200でデータがレスポンスされることを確認できました。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1f9c043aefa99a564e3a613e3c4ed923.png)

#### APIリクエスト制限がかかっているときはリクエストが拒否される
次に、`news`が認証を要求する設定である場合、Swagger UI上でアクセス拒否されることを確認します。

**1. コンテンツ定義のAPIリクエスト制限を変更する**  
エンドポイントが参照するコンテンツ定義の設定を変更します。  
対象のコンテンツ一覧画面より、[コンテンツ定義]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/cf26a3493429dedb92e6ad6e2e5f00a7.png)

権限設定タブでAPIリクエスト制限を`制限無し`**以外**にします。ここでは「GroupAuth:Administrator」を指定します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c6d360c066c5221621116b5dc58615d4.png)

**2. Swagger UI画面にて表示を確認する**  
[Swagger UI]をクリックしてSwagger UI画面に移動します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2bdd61536ffc429a5fd487252ca4523.png)

`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

すると、レスポンスコード:401でデータがレスポンスされないことを確認できました。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0d1d0f74358f2e922a98b2cd1fa9a08d.png)

以上でセキュリティ設定：なし の場合の確認が完了です。

## セキュリティ設定：Cookie で記事データを表示する
次に、APIのセキュリティ設定：Cookie で、Swagger UI上で記事データを確認します。

**1. セキュリティ設定を変更する**  
APIのセキュリティ設定を[Cookie]に変更します。  
API画面より、セキュリティの[設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f9e7bd7f7f498e57304e69c1de410d7.png)

セキュリティより、APIのセキュリティ設定を[Cookie]に変更し、[更新する]をクリックします。 
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b02513e0bd31eca33367c707d6275421.png)

**2. エンドポイントのAPIリクエスト制限を変更する**  
次に作成済みのエンドポイントnewsの設定を変更します。 API一覧画面より、対象エンドポイントの[編集]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e0ac1ba241275a035ce371e27bda56e9.png)

`news`の認証を`制限無し`**以外**にします。ここでは「GroupAuth:Administrator」を指定します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ba2ca1ecd203a50bf8e9a76426a55cab.png)

**3. Swagger UI画面にてコンテンツ表示を確認する**  
[Swagger UI]をクリックしてSwagger UI画面に移動します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2bdd61536ffc429a5fd487252ca4523.png)

`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

すると、レスポンスコード:401でデータがレスポンスされないことを確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0d1d0f74358f2e922a98b2cd1fa9a08d.png)

これはGroupAuth:Administratorの権限を有するユーザーがアクセスしないと`news`はアクセス拒否するためです。  
このためまずログイン用のエンドポイントを追加作成し、自分自身がGroupAuth:Administratorの権限を有するユーザーであることをKurocoサーバーに伝える必要があります。  
その際の認証方法は設定した通り、Cookie認証でセッションの維持をします。  

そのため、次にログイン用のエンドポイントを追加作成し、ログイン後に再度[Execute]をして、データが正常にレスポンスされることを確認します。

**4. 管理者の権限グループを持っていることを確認する**  
自分のアカウントが管理者の権限を持っていることを確認します。  
メニューより[メンバー]をクリックし、ご自身のアカウントを選択します。  
次に、「所属グループ」の項目で「Administrator」が設定されていることを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/cfb6da13b0223656afdc618ae55ff626.png)

参考) グループ設定についての詳細は、管理画面マニュアル[グループを作成する](/ja/docs/tutorials/how-to-make-new-group/)をご確認ください。

**5. Swagger UI画面にてログインを確認する**  
Swagger UI画面にてログインを確認します。  
[Swagger UI]をクリックしてSwagger UI画面に移動します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2bdd61536ffc429a5fd487252ca4523.png)

`login`エンドポイントをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/994ec49425bbc43c2dc0034d73c4d9d1.png)

[Try it out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4395805416b9e1bed89b6cad16475bfc.png)

すると、Request bodyフィールドが記述できるようになります。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3d125f58ff6f5bd53ed65ccbd6f59049.png)

こちらに下記のようにログイン情報を記載します。  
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

Request bodyに記入したら[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e8876ccf1d9780ebbedad7b987a28766.png)

レスポンスコード:200でデータがレスポンスされることを確認できました。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/60c501493922c7b6fada37e1d8dde2cf.png)

:::tip
デベロッパーツールを開いて対象のリクエストを確認すると、レスポンスヘッダーの`Set-Cookie`に`rcms_api_access_token`が返されていることが分かります。  
これにより、ブラウザのCookieにトークンが保存されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1166bbcc628fda693b24591fd93bdee3.png)
:::

**6. 再度Swagger UI画面にてコンテンツ表示を確認する**  
この状態で、再度Swagger UI画面にて `news`エンドポイントを確認します。  
`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

すると、先ほどはレスポンスコード:401でしたが、今回はレスポンスコード:200でデータがレスポンスされることを確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e2b9dce6c707bd24d0e7f5b92b6c75cb.png)

:::tip
デベロッパーツールを開いて対象のリクエストを確認すると、リクエストヘッダーに`rcms_api_access_token`が含まれていることが分かります。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d566b21451162123a0819c73e5480746.png)
:::

**セキュリティ設定：Cookie の場合の注意点**  
セキュリティ設定：Cookie の場合は、サードパーティCookieの規制を回避するため、フロントとKurocoのドメインを合わせる必要があります。  
(ドメインを一致させファーストパーティCookieにさせる必要があります)  
そのため、例えばローカル上のフロントエンド(Nuxt.js)から`login`->`news`とアクセスしても、
ドメイン(URL)が`http://localhost:3000`からのアクセスということになるため、リクエストは拒否されます。

## セキュリティ設定：静的アクセストークン で記事データを表示する
次に、APIのセキュリティ設定：静的アクセストークン で、Swagger UI上で記事データを確認します。

**1. エンドポイントのAPIリクエスト制限を変更する**  
まず作成済みのエンドポイント`news`の設定を変更します。  
API一覧画面より、`news` エンドポイントの[編集]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/dc602cae4419497d2e50ab06380542a7.png)

APIリクエスト制限で `制限無し`を選択し、[更新]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6e42d058bf81b16a8ed42eeac4cf1bf1.png)

**2. セキュリティ設定を変更する**  
API画面より、セキュリティの[設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f9e7bd7f7f498e57304e69c1de410d7.png)

セキュリティより、APIのセキュリティ設定を[静的アクセストークン]に変更し、[更新する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c484a3b344cd808bca62b616253b1966.png)


**3. Swagger UI画面にて表示を確認する**  
[Swagger UI]をクリックしてSwagger UI画面に移動します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2bdd61536ffc429a5fd487252ca4523.png)

`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

すると、レスポンスコード:401でデータがレスポンスされないことを確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6bcdd03eecc7c5625d7f40de5f4e7540.png)

これはトークンがリクエストに含まれていないものは、アクセス拒否するためです。

静的アクセストークンにおいては、ユーザーの認証にトークンを使用します。  
ユーザーがリクエストするときには、リクエストヘッダにカスタムリクエストヘッダ(`x-rcms-api-access-token`)を付与し、その値を照合することで認証をします。  
Kurocoでは、Swagger UIをカスタマイズして、このトークンを動的に生成し、Kurocoサーバー上に保持できます。  
また、リクエストの際のカスタムリクエストヘッダの自動付与も、画面上で設定が可能です。

**4. 静的アクセストークンを生成する**  
次に静的アクセストークンを生成します。  
API情報画面の[静的アクセストークン]の[生成する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/919690f93d436e541c3dccea07139c0a.png)
表示された「アクセストークンの生成」で有効期限を指定して、[生成する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2942b55544cdf1769ce3b818823cd848.png)

するとTokenが発行されるので、値をコピーしておきます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7106a941056411a5ebc6d48a21b0c6a1.png)

**5. 生成した静的アクセストークンの設定をする**  
次に、生成した静的アクセストークンをリクエストヘッダに自動付与するように設定します。  
API情報画面より、[Authorize]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1fc07ae4f7b9754bfb597b69a5e7b62d.png)

Valueに先ほどコピーした値を入力し、[Authorize]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/faaa5792c46f75e9f05bfa6dfeeeef85.png)

「Available authorizations」と表示されるので、[close]で画面を閉じます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4661c04d4733da515d131e8bd9f4d977.png)

**6. 再度Swagger UI画面にてコンテンツ表示を確認する**  
この状態で、再度Swagger UI画面にて `news`エンドポイントを確認します。  

`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

すると、先ほどはレスポンスコード:401でしたが、今回はレスポンスコード:200でデータがレスポンスされることを確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/91e3ec087b5f53c84b0c202baf848ad9.png)

「Curl」を確認すると、このリクエストには、`X-RCMS-API-ACCESS-TOKEN`が生成した静的アクセストークンとともにリクエストされていることが確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f169ce2c9b6eca0afad0720233258973.png)


**セキュリティ設定：静的アクセストークン の場合の注意点**  
静的アクセストークンによるリクエストはCookieとは異なり、ドメインを一致させる必要がありません。  
このため、ヘッダーに適切にトークンが設定されている場合、ローカルからアクセスが可能です。  

Swagger UI上に表示したサンプルリクエスト(Curl)をローカル上で実行すると、以下のようにレスポンスが正常であることを確認できます。  
```bash title="bash"
curl -X 'GET' \
  'https://sample-support-kuroco.a.kuroco.app/rcms-api/1/news' \
  -H 'accept: */*' \
  -H 'X-RCMS-API-ACCESS-TOKEN: 静的アクセストークンの値'

# レスポンスが表示されます。
# {"errors":[],"messages":[],"list":[{"topics_id": ...
```

また、フロントエンド(Nuxt)からもアクセスが可能です。  
下記の用に`pages/news/index.vue`のコードを変更し、静的アクセストークンをリクエストヘッダで送信するように変更します。  

```diff title="/pages/news/index.vue"
 export default {
   async asyncData({ $axios }) {
     return {
-      response: await $axios.$get('/rcms-api/4/news'),
+      response: await $axios.$get('/rcms-api/4/news', {
+        headers: { 'x-rcms-api-access-token': 'value of Static Access Token' }
+        }
+      )
     };
   },
 };
```

:::caution
エンドポイントはご自身のサイトのものに書き換えてください。
:::

## セキュリティ設定：動的アクセストークン で記事データを表示する
次に、APIのセキュリティ設定：動的アクセストークン で、Swagger UI上で記事データを確認します。

**1. セキュリティ設定を変更する**  
API画面より、セキュリティの[設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f9e7bd7f7f498e57304e69c1de410d7.png)

セキュリティより、APIのセキュリティ設定を[動的アクセストークン]に変更し、[更新する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a4c0e4390ae6171d0a5dbf5bf87e4afe.png)

**2. エンドポイントのAPIリクエスト制限を変更する**  
次に作成済みのエンドポイント`news`の設定を変更します。  
API一覧画面より、対象エンドポイントの[更新]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e0ac1ba241275a035ce371e27bda56e9.png)

APIリクエスト制限を`制限無し`**以外**にします。ここでは「GroupAuth:Administrator」を指定します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ba2ca1ecd203a50bf8e9a76426a55cab.png)

**3. Swagger UI画面にて表示を確認する**  
[Swagger UI]をクリックしてSwagger UI画面に移動します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2bdd61536ffc429a5fd487252ca4523.png)

`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

すると、レスポンスコード:401でデータがレスポンスされないことを確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d93c86bad850b41c35f156c232633a67.png)

これはトークンがリクエストに含まれていない、トークンが含まれていた場合でも、GroupAuth:Administratorの権限を有するユーザーが生成したトークンの値ではない場合、アクセス拒否するためです。

動的アクセストークンにおいては、ユーザーの認証にトークンを使用します。  
ユーザーがリクエストするときには、リクエストヘッダにカスタムリクエストヘッダ(`x-rcms-api-access-token`)を付与し、その値を照合することで認証をします。  
動的アクセストークンでは、静的アクセストークンとは異なり、固定のトークンの生成/設定はできません。  
このため、ログイン用のエンドポイントと、トークン生成用のエンドポイントを追加作成し、ログイン->トークン生成によりトークンを動的生成します。  
セキュアなエンドポイントにアクセスするには、静的アクセストークン同様に、リクエストヘッダにカスタムリクエストヘッダ(`x-rcms-api-access-token`)を付与し、動的生成したトークンの値を送信します。  
Kurocoサーバーはこの値を照合することで認証をします。
また、リクエストの際のカスタムリクエストヘッダの自動付与も、画面上で設定が可能です。

**4. 管理者の権限グループを持っていることを確認する**  
自分のアカウントが管理者の権限を持っていることを確認します。  
メニューより[メンバー]をクリックし、ご自身のアカウントを選択します。  
次に、「所属グループ」の項目で「Administrator」が設定されていることを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/cfb6da13b0223656afdc618ae55ff626.png)

参考) グループ設定についての詳細は、管理画面マニュアル[グループを作成する](/ja/docs/tutorials/how-to-make-new-group/)をご確認ください。


**5. Swagger UI画面にてログインを確認する**  
Swagger UI画面にてログインを確認します。  
[Swagger UI]をクリックしてSwagger UI画面に移動します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2bdd61536ffc429a5fd487252ca4523.png)

`login`をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/994ec49425bbc43c2dc0034d73c4d9d1.png)


[Try it out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4395805416b9e1bed89b6cad16475bfc.png)

すると、Request bodyフィールドが記述できるようになります。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3d125f58ff6f5bd53ed65ccbd6f59049.png)

こちらに下記のようにログイン情報を記載します。  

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

Request bodyに記入したら[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e8876ccf1d9780ebbedad7b987a28766.png)

リクエストが成功した場合、`grant_token`を含んだレスポンスが返却されますので、値をコピーしておきます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ab12710f28cf8558f6ea48bbe2b4d0a8.png)

:::tip
`grant_token`は、実際に必要なトークン(`access_token`)を取得するためのワンタイムトークンです。
:::

次にSwagger UI画面より、tokenをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c35172556c316eca172642352bab665b.png)

[Try it out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/34c44be61061e801d867f7b404ad8efb.png)

Request bodyフィールドが記述できるようになります。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e5ba1e7ca52f46d83f818c1a14f5aefa.png)

Request bodyフィールドに下記のように記述します。

```json title="Request body"
{
  "grant_token": "GRANT_TOKEN"
}
```

:::caution
`GRANT_TOKEN`には、先ほど取得した値を入力してください。
:::

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/950d08da9ea2382466b9594d14ca3af9.png)

リクエストが成功した場合、`value`を含んだ`access_token`のレスポンスが返却されます。  
`value`の値をコピーしておいてください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f9f94b2f45008af24084dc38838a94f9.png)

**6. 生成した動的アクセストークンの設定をする**  
次に、生成した動的アクセストークンをリクエストヘッダに自動付与するように設定します。  
API情報画面より、[Authorize]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f666c3cefb0056b8133086d9e8659b0d.png)

Valueに先ほどコピーした値を入力し、[Authorize]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/faaa5792c46f75e9f05bfa6dfeeeef85.png)

「Available authorizations」と表示されるので、[close]で画面を閉じます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4661c04d4733da515d131e8bd9f4d977.png)

**7. 再度Swagger UI画面にてコンテンツ表示を確認する**  
この状態で、再度Swagger UI画面にて newsエンドポイントを確認します。  
`news`エンドポイントを選択します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/695ccda34c9d7f5475700da37f5de00f.png)

[Try It Out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ad6788ca5cb785548d4bbc28914cb2d.png)

画面下部に移動し、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/174b18d88d84bfc1256f5db76343bdf3.png)

すると、先ほどはレスポンスコード:401でしたが、今回はレスポンスコード:200でデータがレスポンスされることを確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/91e3ec087b5f53c84b0c202baf848ad9.png)

また、Curlを確認すると、このリクエストには、`x-rcms-api-access-token`が生成した動的アクセストークンとともにリクエストされていることが確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f169ce2c9b6eca0afad0720233258973.png)

**セキュリティ設定：動的アクセストークン の場合の注意点**  
動的アクセストークンによるリクエストはCookieとは異なり、ドメインを一致させる必要がありません。  
このため、ヘッダーに適切にトークンが設定されている場合、ローカルからアクセスが可能です。  

静的アクセストークンのときと同様に、Swagger UI上に表示したサンプルリクエスト(Curl)をローカル上で実行して、レスポンス表示も可能です。  
この場合は前述の通り、`login`->`token`->`news`と順番に実行する必要があります。

また、フロントエンド(Nuxt)からもアクセスが可能です。
下記の用に`pages/news/index.vue`のコードを変更し、`login`->`token`->`news`と順番に実行、生成したトークンをリクエストヘッダで送信するように変更します。

```diff title="/pages/news/index.vue"
 <script>
 export default {
   async asyncData({ $axios }) {
+    const loginResponse = await $axios.$post('/rcms-api/9/login',  {
+      'email': 'YOUR_MAIL_ADDRESS@example.com',
+      'password': 'PASSWORD',
+      'login_save': 0
+    });
+    const grantToken = loginResponse.grant_token;
+
+    const tokenResponse = await $axios.$post('/rcms-api/9/token',  {
+      'grant_token': grantToken,
+    });
+    const accessToken = tokenResponse.access_token.value;
     return {
-      response: await $axios.$get('/rcms-api/4/news'),
+      response: await $axios.$get('/rcms-api/4/news', {
+        headers: { 'x-rcms-api-access-token': accessToken }
+        }
+      )
     };
   },
 };
```

:::caution
エンドポイントはご自身のサイトのものに書き換えてください。<br/>
`YOUR_MAIL_ADDRESS@example.com` と `PASSWORD` にはご自身のメールアドレスとパスワードを入力ください。
:::

## セキュリティ設定：特権付き静的トークン で記事データを表示する
次に、APIのセキュリティ設定：特権付き静的トークン で、Swagger UI上で記事データを確認します。

特権付き静的トークンは、静的アクセストークンと同様のトークン認証ですが、トークン生成時にメンバーIDを指定します。  
指定したメンバーの権限でリクエストが実行されるため、APIリクエスト制限がかかっているエンドポイントにもアクセスできます。

基本的な操作は静的アクセストークンと同じです。以下の点が異なります。

**1. セキュリティ設定を変更する**  
API画面より、セキュリティの[設定]をクリックし、セキュリティを[特権付き静的トークン]に変更して[更新する]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/994681867a09d0c4e40b3d9cc07ea1c7.png)

**2. 特権付き静的トークンを生成する**  
API情報画面の[特権付き静的トークン]の[生成する]をクリックします。  
表示されたダイアログで、以下の項目を指定します。
- **有効期限**: トークンの有効期限を指定します。
- **メモ**: 任意のメモを入力できます。
- **メンバーID**: トークンに紐付けるメンバーのIDを指定します。このメンバーの権限でAPIリクエストが実行されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c4bab79743ba750a3dbe2006283426fd.png)

値を入力したら[生成する]をクリックします。Tokenが発行されるので、値をコピーしておきます。

**3. 生成したトークンの設定をする**  
静的アクセストークンと同様に、Swagger UI画面の[Authorize]をクリックし、Valueにコピーしたトークンを入力して[Authorize]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/57b99ff9f4bea46b338c5f269549670e.png)

**4. Swagger UI画面にてコンテンツ表示を確認する**  
エンドポイントを選択し、[Try It Out] -> [Execute]をクリックすると、レスポンスコード:200でデータがレスポンスされることを確認できます。  
メンバーIDで指定したメンバーの権限でリクエストが実行されるため、APIリクエスト制限がかかっているエンドポイントにもアクセスできます。
 
![Image from Gyazo](https://t.gyazo.com/teams/diverta/91e3ec087b5f53c84b0c202baf848ad9.png)

**セキュリティ設定：特権付き静的トークン の場合の注意点**  
特権付き静的トークンによるリクエストはCookieとは異なり、ドメインを一致させる必要がありません。  
静的アクセストークンと同様に、ヘッダーに適切にトークンが設定されている場合、ローカルからアクセスが可能です。

## 関連ドキュメント
- [API セキュリティ](/ja/docs/management/api-security/)
- [API](/ja/docs/management/api-list/)
- [Swagger UIを利用して、コンテンツのデータ構造を確認する](/ja/docs/tutorials/using-swagger-to-check-the-structure-of-data/)
- [静的アクセストークンによるAPIアクセス制限の方法](/ja/docs/tutorials/restricting-api-access-with-statictoken/)
- [コンテンツ一覧/詳細ページを作成する](/ja/docs/tutorials/integrate-kuroco-with-nuxt/)
- [SwaggerUIで確認できないリクエストがあります。確認する方法はありますか？](/ja/docs/faq/how-do-i-verify-requests-that-cannot-be-verified-with-swagger-ui/)
