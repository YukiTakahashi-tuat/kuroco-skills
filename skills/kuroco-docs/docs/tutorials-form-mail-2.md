# Kurocoドキュメント: チュートリアル / フォーム・メール通知（2/2）

収録ページ一覧。目的のページは Grep でタイトルまたは slug を検索し、該当行から Read してください。

## 収録ページ

- フォーム画面(確認ページ付)を構築する（`setting-up-inquiry-forms-with-confirmation-page`）
- アカウント情報の表示・更新・削除画面を構築する（`setting-up-the-display-update-delete-screen-for-account-information`）
- Kurocoからのメール送信に任意のメール配信サービスを使用する(blastengine)（`use-any-email-delivery-service-to-send-emails-from-kuroco-blastengine`）
- Kurocoからのメール送信に任意のメール配信サービスを使用する(Mailchimp)（`use-any-email-delivery-service-to-send-emails-from-kuroco-mailchimp`）
- reCAPTCHAを利用したフォームを作成する（`using-recaptcha`）
- Webサイトのパフォーマンス改善について（`website-performance-tuning-with-kuroco`）


---

# フォーム画面(確認ページ付)を構築する

> 元ページ: `tutorials/setting-up-inquiry-forms-with-confirmation-page` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/setting-up-inquiry-forms-with-confirmation-page/
> 概要: Kurocoを利用したプロジェクトで、入力内容の確認ページを含んだフォームの作成方法を紹介します。本チュートリアルでは、デフォルトの項目(名前、メールアドレス、問い合わせ内容)のみのシンプルなフォームを作成します。

## 概要
Kurocoを利用したプロジェクトで、入力内容の確認ページを含んだフォームの作成方法を紹介します。  
フォームは、デフォルトの項目(名前、メールアドレス、問い合わせ内容)のみのシンプルなフォームを作成し、  
フロントエンドのコードとして、Nuxt.jsを紹介します。

追加項目の実装方法は[KurocoとNuxt.jsで、フォーム画面を構築する](/ja/docs/tutorials/setting-up-inquiry-forms/#カスタム項目を追加する)を参照してください。

### 学べること
以下の手順で確認ページ付きのフォームを作成します。
- [フォームを作成する](#フォームを作成する)
- [エンドポイントを作成する](#エンドポイントを作成する)
- [フロントエンドの実装をする](#フロントエンドの実装をする)

### 前提条件
:::info
このページはKurocoとNuxt.jsでのプロジェクトが構築済みであることを前提としています。  
まだ構築していない場合は、下記のチュートリアルを参照してください。  
[Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)
:::

:::info
本チュートリアルでは以下のバージョンでコードを書いています。  
Nuxt2: v2.15.8  
Nuxt3: v3.8.0  
:::

## フォームを作成する
まずは、回答を受け付けるフォームを作成します。  
[チャネル] -> [WEB] -> [フォーム]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/75a19c3ed4da661b3cf6cc5d46cee513.png)

フォーム一覧から[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/19b2303d90338e3d3cea6b87e149712e.png)

デフォルトの設定のまま[追加する]をクリックしてフォームを追加します。  
追加したフォームIDは後ほど使うのでメモしてください。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/829c31307bf96193a55d38c3ffe4873b.png)

## エンドポイントを作成する
APIページから、[新しいエンドポイントの追加]をクリックして、フォームのバリデーションを行うエンドポイントとフォームの送信をするエンドポイントの2つを作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4968a6df7132b965957098116b1daefd.png)

### バリデーションを行うエンドポイント

以下の設定でエンドポイントを作成します。  

|項目|設定内容|
| :--- | :--- |
|パス|form_validate|
|カテゴリー|フォーム|
|モデル|InquiryMessage|
|オペレーション|send|
|id|利用するフォームのID(16)|
|validation_only|チェックを入れる|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c62f32eb18b48eb727d1ecbee992f89b.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/86d20c0bb3cde41d964fbf1590a0dc5c.png)

入力ができたら[追加する]をクリックしてエンドポイントを作成します。  

### フォームの送信を行うエンドポイント

以下の設定でエンドポイントを作成します。  

|項目|設定内容|
| :--- | :--- |
|パス|form_send|
|カテゴリー|フォーム|
|モデル|InquiryMessage|
|オペレーション|send|
|id|利用するフォームのID(16)|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/fe96d2287a98a615b0052c8dfba94a8f.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a78adeffe9f3b5dfe61f569864466a36.png)

入力ができたら[追加する]をクリックしてエンドポイントを作成します。  

### SwaggerUIで確認する
SwaggerUIで、フォームのバリデーションを行うエンドポイントが動作するかを確認します。
APIページより、[Swagger UI]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/229b94677de655efe05b3a5a5c466a8b.png)

先ほど作成した`/form_validate`を選択し、[Try it out]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1da5922ff21e7947ecfcaa5060daf6fc.png)

Request bodyに以下を入力して、[Execute]をクリックします。

```json
{
  "email": "test"
}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1c7ac31d451b318cfe75841243392286.png)


レスポンスコード422が返ってくることと、`errors`にエラー内容が表示されていることを確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/23d45df7aa9e1939a4772fd37f032f69.png)

次に、Request bodyに以下を入力し、[Execute]をクリックします。

```json
{
    "name":"Diverta Taro",
    "email":"example@example.com",
    "body":"this is test message"
}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0a2bcda0ee3e6c585d9671b523774af6.png)

レスポンスコード200が返って来ますが、`id`が`null`になっており、フォームの回答は追加されていないことを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c4e6aef498f750f3f9ff7db9dd37d9a8.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/86601a0ace21d732437913798dec1585.png)

こちらを利用して、バリデーション用のエンドポイントにリクエストを送り、200のレスポンスコードが返ってきた場合に確認画面を表示するようフロントエンドを実装します。

## フロントエンドの実装をする
### ファイルを追加する
フォームのページを以下のコードで追加します。

**Nuxt2:**

```markup reference title="/pages/form_with_confirmation_page/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/form_with_confirmation_page.vue
```

**Nuxt3:**

```markup reference title="/pages/form_with_confirmation_page/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/form_with_confirmation_page.vue
```


### ブラウザで確認する
次に、先ほど作成したページをブラウザで確認します。
ローカルサーバーが停止している場合は`npm run dev`を実行し、`http://localhost:3000/form_with_confirmation_page`にアクセスします。  

入力画面で必須項目を空白にして[入力内容の確認]をクリックすると、エラーが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3df406d93e01fc00f650a36918167132.gif)

必要項目を入力して[入力内容の確認]をクリックすると、確認画面が表示されます。デザインは任意のものをあててください。  
この画面で[送信]をクリックすると、問い合わせが送信されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/14b3e75919049fabcd50321e07319926.gif)

以上で確認ページ付の問い合わせフォームの作成が完了しました。

## 関連ドキュメント
- [チュートリアル：KurocoとNuxt.jsで、フォーム画面を構築する](/ja/docs/tutorials/setting-up-inquiry-forms/)


---

# アカウント情報の表示・更新・削除画面を構築する

> 元ページ: `tutorials/setting-up-the-display-update-delete-screen-for-account-information` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/setting-up-the-display-update-delete-screen-for-account-information/
> 概要: Kurocoを利用したNuxt.jsプロジェクトで、アカウント情報の表示・更新・削除画面の作成方法を紹介します。

## 概要
Kurocoを利用したNuxt.jsプロジェクトで、アカウント情報の表示・更新・削除画面の作成方法を紹介します。

### 学べること
以下の手順でアカウント情報の表示・更新・削除画面を作成します。
- [エンドポイントを設定する](#エンドポイントを設定する)
- [フロントエンドを実装する](#フロントエンドを実装する)
  - [自身のメンバー情報の表示](#自身のメンバー情報の表示)
  - [自身のメンバー情報の更新](#自身のメンバー情報の更新)
  - [自身のメンバー情報の削除](#自身のメンバー情報の削除)

### 前提条件
:::info
このページはKurocoとNuxt.jsでのプロジェクトが構築済みであり、ログイン画面の実装がされていることを前提としています。  
まだ構築していない場合は、下記のチュートリアルを参照してください。  
[Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)  
[KurocoとNuxt.jsで、ログイン画面を構築する](/ja/docs/tutorials/integrate-login/)
:::

:::info
本チュートリアルでは以下のバージョンでコードを書いています。  
Nuxt2: v2.15.8  
Nuxt3: v3.8.0  
:::

## エンドポイントを設定する
エンドポイントは Login::login_challenge のエンドポイントが設定されたAPI設定に追加します。  
そうすることでログインした認証情報を利用してエンドポイントへのリクエストが行われます。
異なるAPI間で認証情報は共有できませんので注意してください。

今回はメンバー情報を表示するエンドポイントと、メンバー情報を更新するエンドポイント、そしてメンバー情報を削除するエンドポイントの3つを設定します。 
いずれも`self_only`のパラメータを有効にすることで、自身のメンバー情報のみにアクセスできるよう制限します。  

[新しいエンドポイントの追加]をクリックして、それぞれ作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1e20df3e56291487f859a3cbd905b261.png)

**メンバー情報を表示するエンドポイント**

|項目|設定内容|
| :--- | :--- |
|パス|member/details|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|details|
|self_only|チェックを入れる|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d3e6adf9a7578add039563bf16a2411d.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/64cb3bfbe1738ea841babbcf49cd98d7.png)

:::caution
self_onlyのパラメータを有効にしない場合、エンドポイントのURLが分かれば誰でも任意のメンバー情報を取得できます。  
その場合は、エンドポイントにAPIリクエスト制限をかけてリクエストを送付できるユーザーを制限してください。`custom_search_id`や`group_id`のパラメータを設定して、エンドポイントから取得できるメンバーを制限したり、後処理の[出力許可リスト](/ja/docs/reference/post-processing/#出力許可リスト)を使用して、レスポンスされる項目を絞る方法も有効です。  
:::

**メンバー情報を更新するエンドポイント**

|項目|設定内容|
| :--- | :--- |
|パス|member/update|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|update|
|self_only|チェックを入れる|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2a87acd800d2f0e766b0c2e6e88cae9c.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0e862ce849e1c5bc56562573d2a80466.png)

:::caution
self_onlyのパラメータを有効にしない場合、APIリクエストが許可されたユーザーであれば他人のメンバー情報を更新できます。
APIリクエストを許可するユーザーを注意して設定するとともに、以下のパラメータ設定も併用してください。
- `allowed_group_ids`：所属グループを変更するリクエストを送る場合、このパラメータに設定されたグループIDのみ変更できるよう制限します。
- `use_columns`：このパラメータに設定されたkeyの項目のみ更新できるよう制限します。
- `unuse_columns`：このパラメータに設定されたkeyの項目は更新できないよう制限します。
:::

**メンバー情報を削除するエンドポイント**

|項目|設定内容|
| :--- | :--- |
|パス|member/delete|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|delete|
|self_only|チェックを入れる|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/5b1bd94ae2131d1e92e669e14540582a.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/b0272f79240c4fa210ab5b32b952b641.png)

:::caution
self_onlyのパラメータを有効にしない場合、APIリクエストが許可されたユーザーであれば他人のメンバー情報を削除できます。  
APIリクエスト制限の設定でAPIリクエストを送付できるユーザーを制限し、`allowed_group_ids`のパラメータ設定で削除できるユーザーをグループで制限してください。
:::

## フロントエンドを実装する
### 自身のメンバー情報の表示
まずは自信のメンバー情報を取得し、表示する画面を作成します。

以下のファイルを作成します。

**Nuxt2:**

```markup reference title="/pages/mypage/details/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/member_detail.vue
```

**Nuxt3:**

```markup reference title="/pages/mypage/details/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/member_detail.vue
```


ログイン後に対象のディレクトリにアクセスすると、メンバー情報の表示が確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8c748080eee7923fe52c4e4f5b1284dd.png)

### 自身のメンバー情報の更新

以下のファイルを作成します。

**Nuxt2:**

```markup reference title="/pages/mypage/update/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/member_update.vue
```

**Nuxt3:**

```markup reference title="/pages/mypage/update/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/member_update.vue
```


ログイン後に対象のディレクトリにアクセスすると、メンバー情報の入力ができ、[Update]ボタンをクリックすることで更新できることが確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a17a2a53667018250bcd8ada73794d66.gif)

### 自身のメンバー情報の削除

以下のファイルを作成します。

**Nuxt2:**

```markup reference title="/pages/mypage/delete/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/member_delete.vue
```

**Nuxt3:**

```markup reference title="/pages/mypage/delete/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/member_delete.vue
```


ログイン後に対象のディレクトリにアクセスすると、削除直前の警告文章が表示され、[Proceed]ボタンをクリックすると自身の情報を削除できることが確認できます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7a103565a00aba2e1098b4490a5bbbee.gif)

以上でアカウント情報の表示・更新・削除の動作が実装できました。  
チュートリアルでは最低限の項目の表示・更新としていますので、必要な要件に合わせて表示する項目も調整してください。  

## 関連ドキュメント
- [メンバー詳細設定で利用できる拡張項目一覧](/ja/docs/reference/list-of-extra-column-available-on-member-field-settings/)


---

# Kurocoからのメール送信に任意のメール配信サービスを使用する(blastengine)

> 元ページ: `tutorials/use-any-email-delivery-service-to-send-emails-from-kuroco-blastengine` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/use-any-email-delivery-service-to-send-emails-from-kuroco-blastengine/
> 概要: トリガ「デフォルトのメール送信方法（SendGrid）を代替」を利用すると、SendGridの代わりに、blastengine、Mailchimp、Amazon SESなどの任意のメール配信サービスを利用して、通知や招待のメールを送信できます。本チュートリアルではその例として、SendGridによるメール送信をblastengineに代替する手順を紹介します。

## 概要
トリガ「デフォルトのメール送信方法（SendGrid）を代替」を利用すると、SendGridの代わりに、blastengine、Mailchimp、Amazon SESなどの任意のメール配信サービスを利用して、通知や招待のメールを送信できます。  

本チュートリアルではその例として、SendGridによるメール送信をblastengineに代替する手順を紹介します。

### 学べること
以下の手順で任意のメール配信サービスを使用したメール送信を実装します。
- [blastengineの設定](#blastengineの設定)
- [Kurocoの設定](#kurocoの設定)
- [動作の確認](#動作の確認)
- [メールの到達率を上げる](#メールの到達率を上げる)

### 前提条件
:::info
本チュートリアルではメールの送信にblastengine（ブラストエンジン）を使用します。  
サービスの詳細は[blastengine](https://blastengine.jp/)とその[APIドキュメント](https://blastengine.jp/documents/)を確認してください。  

また、SPF/DKIMの設定をするのでfromのメールに使用するドメインは自身が所有しているものを利用することとします。
:::

:::caution
SendGridを利用しない場合、配信の[トラッキング機能](/ja/docs/management/notification-tracking/)(配信、メールバウンス、開封率、クリック数)はご利用できませんのでご注意ください。
:::

:::caution
SendGridを利用しない場合、メール送信リクエストの記録は[メールログ](/ja/docs/management/mail-log-list/)ではなく、[APIリクエストログ](/ja/docs/management/api-request-log-list/)に保存されます。ログの詳細は、SendGridを利用した場合と同様に、ご利用のメール配信サービス側のログをご確認ください。
:::

## blastengineの設定
まずは[blastengine](https://blastengine.jp/)にアクセスして、無料トライアルに登録します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e342dee64d1605373031dbcc3e0602f0.png)

トライアルアカウントにログインしたら[API連携で試す]タブの[アドレス登録]をクリックして、blastengineからの配信を許可するアドレスを入力します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/24730e7df6d12a0f28cc719581c3a0c1.png)

続いて、APIキーの取得をします。  
[設定ページ]をクリックしてblastengineの設定ページに遷移します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3152f3a91b517ab3853739f4815f27a1.png)

APIキーの[確認・再発行]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/924c4a21ee53270cdab9b9374f4aae6b.png)

APIキーが表示されるのでメモします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3150681ecd00867e78e1db73956812e9.png)

また、[アカウント管理](https://app.engn.jp/be/admin/account)のページにアクセスし、IDをメモします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6e7ec78852bf9b7eb06c055ecf07586a.png)

## Kurocoの設定
### シークレットを登録する
Kurocoの管理画面にアクセスし、[環境設定] -> [シークレット]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/25b831fd4835ad993f02298629b9e8cf.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c51de1ecc8ead6fa837c6492757a7276.png)

以下のblastengineの管理画面で確認したAPIキーと、IDを登録します。

|項目|値|
|:--|:--|
|名前|BLASTENGINE_API_KEY|
|値|blastengineのAPIキー|

|項目|値|
|:--|:--|
|名前|BLASTENGINE_ID|
|値|blastengineのID|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e74f1f77c4739eb2ce2ebab7d404ac63.png)

以上でblastengineを利用する準備が整いました。

### カスタム処理を登録する
blastengineを利用する準備ができたら、SendGridによるメール送信をblastengineに代替するカスタム処理を書きます。

[オペレーション] -> [カスタム処理]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/45a3b82e8fec3d1ad46a72c0bf8d394b.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/471bc146570ff60efb362ece59b7fbe1.png)

以下のように設定します。

|項目|値|
|:--|:--|
|タイトル|sending_email_with_blastengine|
|識別子|sending_email_with_blastengine|
|トリガ|デフォルトのメール送信方法（SendGrid）を代替|
|処理|以下の内容|

```smarty title="sending_email_with_blastengine"
{* Create BearerToken *}
{secret var='apiKey' key='BLASTENGINE_API_KEY'}
{secret var='id' key='BLASTENGINE_ID'}
{rcms_hash var='token' data="`$id``$apiKey`" algo="sha256"}
{assign var='BearerToken' value=$token|strtolower|base64_encode}

{* Set Request Headers *}
{append var=headers value="Authorization: Bearer `$BearerToken`"}
{append var=headers value="Content-Type: application/json"}
{append var=headers value="Accept-Language: ja-JP"}

{* Set Body *}
{assign var='body' value=$payload|@json_decode}
{assign var='body.from.email' value="noreply@kuroco-mail.app"}

{* Send Request *}
{api
    endpoint="https://app.engn.jp/api/v1/deliveries/transaction"
    method='POST'
    headers=$headers
    body=$body
    var=response
    status_var=status
}

{logger msg1="blastengine_mail_log" msg2=$body msg3=$response}
{assign var='is_mail_sent' value=true}
```

:::caution
`noreply@kuroco-mail.app`の部分は自身のメールアドレスに変更してください。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/28478906d91560352ad8a09951298cef.png)

入力ができたら[追加する]をクリックしてカスタム処理を追加します。

## 動作の確認
実際にKurocoからのメールを送信してみます。  
動作の確認のため、パスワードリマインダーを使用してみます。

Kurocoのログイン画面にアクセスし、[パスワードを忘れた場合はこちら]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f585084835c88fda19163c26eabdf5f.png)

blastengineからの配信を許可したメールアドレスを入力して、[送信する]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/71089ec62b43826f3812de3f23ef7194.png)

届いたメールを確認すると、fromがカスタム処理内のメールアドレスになっており、`besender-s.jp 経由`の表示が確認できます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e3da9e6d15f41149ec177a463419b6f0.png)

また、blastengineの[配信ログ](https://app.engn.jp/be/admin/logs)を確認すると、該当のメールがblastengineから送られたことが分かります。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6c89ebbece9c5035d88769182c3e5349.png)

## メールの到達率を上げる
ここまでで、blastengineを利用したメールの送信はできていますが、
送信したメールが迷惑メールと判断されるのを防ぐために、SPFレコードとDKIMの設定をしてメール認証を実施します。  

メール認証を実施することで、メールのなりすましを防ぎ、実際にメールを送信したのがドメイン所有者であると判断できます。  

SPF/DKIMの設定がされていないメールに対する処理が年々厳しくなっていますので必ず実施するようにしてください。

:::info
- [メール送信者のガイドライン](https://support.google.com/mail/answer/81126)
- [SPF認証が必要な理由と設定方法](https://blastengine.jp/blog_content/spf_basic/)
- [【図解】初めてでも腹落ち！DKIMの仕組みと設定方法](https://blastengine.jp/blog_content/dkim_basic/)
:::

### SPFレコードを設定する

ドメイン管理サービスで以下のTXTレコードを設定します。


|ホスト名|TYPE|VALUE|
|:--|:--|:--|
|空欄|TXT|v=spf1 include:spf.besender.jp ~all|

設定ができたら[MxToolboxのSPF Record Check](https://mxtoolbox.com/spf.aspx)で、正しく設定されているか確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/84c9f0f754fcddd12ff14b38369d25d4.png)

### DKIMを設定する
次にDKIMの設定をします。  
まず、公開鍵・秘密鍵のペアを準備し、blastengineに秘密鍵を設定します。  

#### 秘密鍵・公開鍵の生成
秘密鍵はローカル環境でOpenSSLのコマンドラインツールを使用して、生成します。  
まず、ターミナル開いて以下のコマンドでOpenSSLが利用可能か確認します。  

```bash
openssl version
```

:::info
Windowsの場合などでOpenSSLがインストールされていない場合は別途インストールしてください。
:::

次に以下のコマンドで秘密鍵を作成します。  

```bash
openssl genpkey -algorithm RSA -out private_key.pem
```

公開鍵は、OpenSSLを使用して、秘密鍵から抽出します。  
以下がそのコマンドです。

```bash
openssl rsa -pubout -in private_key.pem -out public_key.pem
```

#### blastengineに登録
作成した秘密鍵をblastengineに登録します。    

blastengineの[設定ページ](https://app.engn.jp/be/admin/settings)にアクセスしてDKIM作成者署名の設定の[確認・変更]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/792b66373c8baaa13115e040809cd4f4.png)

DKIM作成者署名の設定が表示されるので、新規登録をクリックし、以下を設定します。

|項目|値|
|:--|:--|
|セレクタ|kuroco|
|ドメイン|fromメールで利用するドメイン|
|秘密鍵|先ほど作成した`-----BEGIN PRIVATE KEY-----`から始まる秘密鍵|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ae34738520eca91c1f75de8e78e785d2.png)

入力が完了したら[確認]をクリックして登録します。  

#### DNSを設定
ドメイン管理サービスで以下のTXTレコードを設定します。

|ホスト名|TYPE|VALUE|
|:--|:--|:--|
|kuroco._domainkey|TXT|v=DKIM1; k=rsa; p=`公開鍵の-----BEGIN PUBLIC KEY-----と-----END PUBLIC KEY-----を抜いた部分`|

:::caution
VALUEの長さが設定できる文字数を超える場合はTXTレコードを分割して登録する必要があります。  
対応が必要な場合はドメイン管理サービスに問い合わせて設定してください。
:::

設定ができたら[MxToolboxのDKIM Record Lookup](https://mxtoolbox.com/dkim.aspx)で、正しく設定されているか確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/38fcf2313f9de8c460af71b5773b6f97.png)

再度Kurocoからのメールを送信して確認すると、fromがカスタム処理内のメールアドレスになっており、今度は`besender-s.jp 経由`の表示が無いことを確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/caed71f08b416c58117d17a481fbef70.png)

以上で、任意のメール配信サービスを利用する設定は完了です。

## 関連ドキュメント
- [カスタム処理に利用できるトリガと変数の一覧](/ja/docs/reference/trigger-variables/)
- [Smartyプラグイン](/ja/docs/reference/smarty-plugin/)
- [KurocoのSmartyで利用可能なPHP関数](/ja/docs/reference/smarty-php-function/)


---

# Kurocoからのメール送信に任意のメール配信サービスを使用する(Mailchimp)

> 元ページ: `tutorials/use-any-email-delivery-service-to-send-emails-from-kuroco-mailchimp` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/use-any-email-delivery-service-to-send-emails-from-kuroco-mailchimp/
> 概要: トリガ「デフォルトのメール送信方法（SendGrid）を代替」を利用すると、SendGridの代わりに、blastengine、Mailchimp、Amazon SESなどの任意のメール配信サービスを利用して、通知や招待のメールを送信できます。本チュートリアルではその例として、SendGridによるメール送信をMailchimpに代替する手順を紹介します。

## 概要
トリガ「デフォルトのメール送信方法（SendGrid）を代替」を利用すると、SendGridの代わりに、blastengine、Mailchimp、Amazon SESなどの任意のメール配信サービスを利用して、通知や招待のメールを送信できます。  

本チュートリアルではその例として、SendGridによるメール送信をMailchimpに代替する手順を紹介します。

### 学べること
以下の手順で任意のメール配信サービスを使用したメール送信を実装します。
- [Mailchimpの設定](#mailchimpの設定)
- [Kurocoの設定](#kurocoの設定)
- [動作の確認](#動作の確認)

### 前提条件

:::info
本チュートリアルではメールの送信にMailchimpのTransactional APIを使用します。  
サービスの詳細は[Mailchimp](https://mailchimp.com/)とその[APIドキュメント](https://mailchimp.com/developer/transactional/guides/quick-start/)を確認してください。  

また、SPF/DKIMの設定をするのでfromのメールに使用するドメインは自身が所有しているものを利用することとします。
:::

:::caution
SendGridを利用しない場合、配信の[トラッキング機能](/ja/docs/management/notification-tracking/)(配信、メールバウンス、開封率、クリック数)はご利用できませんのでご注意ください。
:::

:::caution
SendGridを利用しない場合、メール送信リクエストの記録は[メールログ](/ja/docs/management/mail-log-list/)ではなく、[APIリクエストログ](/ja/docs/management/api-request-log-list/)に保存されます。ログの詳細は、SendGridを利用した場合と同様に、ご利用のメール配信サービス側のログをご確認ください。
:::

## Mailchimpの設定
### アカウント登録
まずは[Mailchimp](https://mailchimp.com/)にアクセスして、アカウント登録します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2b7787c15b5474cd4ed90d3638ef73b0.png)

### APIキーの取得
アクティベートが完了し、アカウントにログインしたら[Automations]->[Transactional email]から[Launch App]をクリックしてダッシュボードにアクセスします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c17c3dad09a0d1b4f11dff832296cde1.png)

[Settings]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0d9951a65d9d65562f0b07c16454d114.png)

[Add API key]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/153a1af87b99a757ad698b1529e21d9d.png)

APIキーが表示されるのでメモします。

### 送信ドメインの追加
次に、メールの送信元となるドメインを追加し、認証及び、SPF/DKIMを設定する必要があります。 

[Domains]タブをクリックし、送信元となるドメインを入力して[Add]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1cbca3444652efa8de024963d1be1ac5.png)

追加したドメインと、ドメインの使用に必要な設定が表示されるので、[View details][View DKIM settings][View SPF settings]をクリックして、必要なDNSを設定します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a64145f256be9c5a4fb6765962b673b4.png)

#### Verified Domain
ドメインの認証はドメインのTXTレコードに指定された値を設定します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6d0e0dfc56f5834613c7d906a8c48947.png)

#### DKIM Settings
DKIMは`指定されたセレクタ._domainkey.ドメイン名`のTXTレコードに指定された値を設定します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c7591b77d2beb005a6703a420251af80.png)

:::caution
VALUEの長さが設定できる文字数を超える場合はTXTレコードを分割して登録する必要があります。  
対応が必要な場合はドメイン管理サービスに問い合わせて設定してください。
:::

#### SPF Settings
SPFレコードはドメインのTXTレコードに指定された値を設定します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c6ccbc32cd030af7f351cf890ff7e826.png)

それぞれ設定すると以下のようになります。  
※キャプチャはお名前ドットコムの場合の例です。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4350f835c20b96e96b45749b3ad54ebb.png)

[Test DNS Settings]をクリックして、全ての認証が確認できたら設定は完了です。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2b0274241048bf2f3ffa75efaf35661a.png)

:::caution
MailChimpのFreeプランでは、送信ドメインに登録されて、全ての認証が完了したドメインに対してのみメールの送受信が可能です。  
全てのメールアドレス宛への送信を許可する場合は有料プランを契約してください。
:::

## Kurocoの設定
### シークレットを登録する
Kurocoの管理画面にアクセスし、[環境設定] -> [シークレット]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/25b831fd4835ad993f02298629b9e8cf.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c51de1ecc8ead6fa837c6492757a7276.png)

Mailchimpのダッシュボードで確認したAPIキーとを登録します。

|項目|値|
|:--|:--|
|名前|MAILCHIMP_API_KEY|
|値|MailchimpのAPIキー|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/5b43eb434d0214f5aee70351148303ae.png)

以上でMailchimpを利用する準備が整いました。

### カスタム処理を登録する
Mailchimpを利用する準備ができたら、SendGridによるメール送信をMailchimpに代替するカスタム処理を書きます。

[オペレーション] -> [カスタム処理]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/45a3b82e8fec3d1ad46a72c0bf8d394b.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/471bc146570ff60efb362ece59b7fbe1.png)

以下のように設定します。

|項目|値|
|:--|:--|
|タイトル|sending_email_with_mailchimp|
|識別子|sending_email_with_mailchimp|
|トリガ|デフォルトのメール送信方法（SendGrid）を代替|
|処理|以下の内容|

```smarty title="sending_email_with_mailchimp"
{* Set Request Headers *}
{append var=headers value="Content-Type: application/json"}

{* Set Body *}
{assign var='payload' value=$payload|@json_decode}
{assign_array var='body' values=""}
{secret var='body.key' key='MAILCHIMP_API_KEY'}
{assign var='body.message.from_email' value="noreply@kuroco-mail.app"}
{assign var='body.message.subject' value=$payload.subject}
{assign var='body.message.text' value=$payload.text_part}
{assign_array var='to' values=""}
{assign var='to.email' value=$payload.to}
{assign var='to.type' value="to"}
{append var='body.message.to' value=$to}

{* Send Request *}
{api
    endpoint="https://mandrillapp.com/api/1.0/messages/send"
    method='POST'
    headers=$headers
    body=$body
    var=response
    status_var=status
}

{logger msg1="mailchimp_mail_log" msg2=$body msg3=$response}
{assign var="is_mail_sent" value=true}
```

:::caution
`noreply@kuroco-mail.app`の部分は自身のメールアドレスに変更してください。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2b006151abcc3ab3d1b41f0a13d17ef.png)

入力ができたら[追加する]をクリックしてカスタム処理を追加します。

## 動作の確認
実際にKurocoからのメールを送信してみます。  
動作の確認のため、パスワードリマインダーを使用してみます。

Kurocoのログイン画面にアクセスし、[パスワードを忘れた場合はこちら]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f585084835c88fda19163c26eabdf5f.png)

メールアドレスを入力して、[送信する]をクリックします。 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/71089ec62b43826f3812de3f23ef7194.png)

:::caution
Freeプランを利用している場合、宛先のメールアドレスはMailchimpの送信ドメインで認証したドメインである必要があります。
:::

Mailchimpの[Activity](https://mandrillapp.com/activity)を確認すると、Mailchimpからメールが送信されたことが分かります。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d2336e11f7dfe8bb36f80e0d814e3dc0.png)

以上で、任意のメール配信サービスを利用する設定は完了です。

## 関連ドキュメント
- [カスタム処理に利用できるトリガと変数の一覧](/ja/docs/reference/trigger-variables/)
- [Smartyプラグイン](/ja/docs/reference/smarty-plugin/)
- [KurocoのSmartyで利用可能なPHP関数](/ja/docs/reference/smarty-php-function/)


---

# reCAPTCHAを利用したフォームを作成する

> 元ページ: `tutorials/using-recaptcha` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/using-recaptcha/

reCAPTCHAとは、Googleが無償で提供している機能です。  
Webサイトのお問い合わせフォーム等で情報を登録する際、悪質なスパム投稿からWebサイトを守ることができます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/84df007499e3c142559bebbc8dab35fa.png)
今回は、お問合せフォームにreCAPTCHA v2を導入する手順を説明します。

## 前提
- [KurocoとNuxt.jsで、フォーム画面を構築する](/ja/docs/tutorials/setting-up-inquiry-forms/)のチュートリアルを実施し、基本的なフォーム実装について理解できていることを前提とします。
- [reCAPTCHA v2](https://developers.google.com/recaptcha/docs/display)を利用します。

## APIキーの取得方法

KurocoでreCAPTCHAを利用する場合は、先にGoogle reCAPTCHAにてAPIキーの取得が必要になります。

:::info
※ 前提として、reCAPTCHAを利用するにはGoogleアカウントが必要になります。アカウントをお持ちでない場合は、[Googleのアカウント作成ページ](https://www.google.com/intl/ja/account/about/)よりアカウント作成をお願いします。
:::

### Google reCAPTCHAへアクセスする  
[Google reCAPTCHA](https://www.google.com/recaptcha/about/)へアクセスし、[使ってみ見る]をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/b2b06c5045b04894d12524f916c3093c.png)

### サイト登録を行う 
サイト登録画面が表示されるので、必要事項を記入します。
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/9b60f86a19a75fc5281f8461bf2beaed.png)

|項目   |説明  |
| :--- | :--- |
|ラベル|サイト名等、わかりやすい名前を入力します。|
|reCAPTCHA タイプ|reCAPTCHA v2を選択します。<br/>また、「私はロボットではありません」チェックボックスを選択します。|
|ドメイン|「`https://`」を省略したフロントエンドドメインを入力します。<br/>例：`sitekey.g.kuroco-front.app`|

:::tip
ローカル環境でテストをする場合はドメインに`localhost`を追加します。
:::

利用規約を読み、問題なければ「reCAPTCHA 利用条件に同意する」にチェックを入れ[送信]をクリックしてください。

### サイトキー、シークレットキーを確認する 
送信されると、「サイトキー」と「シークレットキー」が表示されます。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e95a587d8bfebe5ab8d46bb510e04138.png)
こちらのキーはKurocoの設定で利用しますので、コピーをしておいてください。

以上でGoogle reCAPTCHA画面での設定が完了です。

## KurocoでreCAPTCHAの設定を行う
次に、Kuroco管理画面での設定となります。ご自身のKuroco管理画面へログインしてください。

### reCAPTCHA設定画面へ遷移する
[外部システム連携] -> [reCAPTCHA]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/a070adc9bddf613b1fdede5ad8a05131.png)

### reCAPTCHAサイトキー、シークレットキーを入力する
サイト管理画面内にサイトキーとシークレットキーを入力する箇所がありますので、それぞれ入力します。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/3e2a49ac5dc4bc377b52dbb79d866a26.png)

|項目   |説明  |
| :--- | :--- |
|reCaptcha Site Key|取得したサイトキーの値を入力します。|
|reCaptcha Secret Key|取得したシークレットキーの値を入力します。|

設定完了したら、画面下部の[更新する]をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/d2a00321b6d1c3f8618573aa1f877020.png)

## Kuroco エンドポイントの設定
### エンドポイントでreCAPTCHAを利用するように修正する
次にエンドポイントを設定します。
エンドポイント一覧画面へ移動し、reCAPTCHAを利用する `InquiryMessage::send` を設定したエンドポイントの「更新」ボタンをクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/0a28d3ff6252831564814c8e6d45769d.png)

エンドポイント修正画面より「use_recaptcha」にチェックを入れ、「更新」ボタンをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f9f6afdd3bf50ad6ba97a374df0100f2.jpg)

### Swaggerにて確認する
先程の設定でエンドポイントの設定が完了しました。  
次に、問題なくエンドポイントが設定できているか、Swagger UIを利用して確認します。

エンドポイント一覧画面より、「Swagegr UI」をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/3440c0eb1469632f6be52f7153e348aa.png)

先ほど設定したエンドポイントをクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/a3c68894d97a7ce0421e682548ee5309.png)

Request bodyより、「Schema」をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/69c972d553228f5088351a76f0dcfaa8.png)
「recaptcha_response」というプロパティが記載されていることを確認します。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/a4150ae0f23012541846beae305d6065.png)

以上でKuroco管理画面での設定は完了です。

## reCAPTCHA認証の実装
reCAPTCHA認証処理の実装方法例を記載します。

### reCAPTCHAモジュールのインストール
まずはNuxtのreCAPTCHAモジュールをインストールします。

ターミナルで下記実行します。

```
npm i @nuxtjs/recaptcha
```

### nuxt.config.jsの修正
次に、nuxt.config.jsにreCAPTCHAを追加します。
nuxt.config.jsの`modules:` に下記追記します。

```js
  modules: [
    '@nuxtjs/recaptcha',
  ],
```

また、モジュールに下記を追記します。

```js
 recaptcha: {
    hideBadge: true,
    language: 'ja',
    siteKey: 'reCAPTCHA_SITE_KEY',
    version: 2,
    size: 'normal'
  },
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/cddf543ed94c580313533e3904533bac.png)

:::caution
reCAPTCHA_SITE_KEYには、先程取得したreCAPTCHAのサイトキーを記入してください。
:::

## フロントエンド実装
次にフロントエンド実装します。
問い合わせフォームにreCAPTCHA認証を実装します。

### 認証コンポーネントを実装する
まずは認証コンポーネントを作成します。
今回は、`/components/inquiry`配下に`inquiry-recaptcha.vue`というファイルを作成します。

```markup title="/components/inquiry/inquiry-recaptcha.vue"
<template>
  <recaptcha @error="onError" @success="onSuccess" @expired="isExpired" />
</template>
<script>
export default {
  methods: {
    onError() {
      this.$emit('update:is-succeeded', false);
    },
    onSuccess() {
      this.$emit('update:is-succeeded', true);
    },
    isExpired() {
      this.$emit('update:is-succeeded', false);
    },
    async fetchResponse() {
      let response;
      try {
        response = await this.$recaptcha.getResponse();
      } catch (error) {
        response = '';
      }
      this.$emit('update:is-succeeded', !!response);
      return response;
    }
  }
}
</script>
```

### フォーム画面に認証コンポーネントを配置する
次に、reCAPTCHAを導入したいフォーム画面で、上記認証コンポーネントを使用します。
今回は `/pages/form/index.vue` を下記のように作りました。  

`await this.$refs.recaptcha.fetchResponse()`で`recaptcha_response`を取得し、フォームの内容と合わせてKurocoにPOSTしています。  
送信後は `await this.$recaptcha.reset()` を呼び出す必要があります。 

```markup reference title="/pages/form/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/recaptcha_for_form.vue
```

:::info
デフォルトの項目設定`name`,`email`,`message`のみのフォームをreCAPTCHAの動作確認用に追加し、利用しています。
フォームIDとエンドポイントURLはご自身のものに調整してください。
:::

:::caution
上記のコードは最低限の簡易的なものになっています。
:::

フォーム画面を確認すると、下記のようにreCAPTCHAが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1a2b76c115a08d740d440f096aee006c.png)

### レスポンスの確認
「私はロボットではありません」にチェックを入れると、Submitボタンがクリックできるようになります。  
Submitボタンをクリックすると、フォームの内容に加えて、recaptcha_responseをKurocoにPostし、渡されたトークンが自動的に検証されます。  
正当な値が渡された場合、フォーム送信が完了します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/371fba6b7d03cccb63f33c24d73763bf.png)

不正な値が渡された場合は、下記のようなエラーが返ります。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/d7dc8e0b69fabba990a208e7729d7ee8.png)

以上でreCAPTHAの設定が完了です。

今回は基本的な説明のため、簡単な設定方法を例に説明しました。
reCAPTCHAの詳しい設定方法は下記Googleのドキュメントをご参照ください。  
[Google Developers reCAPTCHA v2](https://developers.google.com/recaptcha/docs/display)

:::caution
トークンの正当性確認は非ログインユーザーの場合のみ動作します。ログインユーザーの場合は検証処理をスキップします。
:::

## 関連ドキュメント
- [フォーム画面を構築する](/ja/docs/tutorials/setting-up-inquiry-forms/)
- [reCAPTCHA](/ja/docs/management/recaptcha/)
- [reCAPTCHAを利用したパスワードリマインダーを作成する](/ja/docs/tutorials/using-recaptcha-for-password-reminders/)
- [問い合わせフォームに大量のスパムメールが届きます。対策はありませんか？](/ja/docs/faq/how-do-i-reduce-spam-inquiries/)


---

# Webサイトのパフォーマンス改善について

> 元ページ: `tutorials/website-performance-tuning-with-kuroco` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/website-performance-tuning-with-kuroco/

## Webサイトのパフォーマンス改善について

### `<img>` や `<video>` 要素にwidthとheightを指定する
画像や動画に幅と高さを指定することで、ブラウザは事前にそのスペースを確保できます。これにより、ページの再描画やレイアウトのシフトが発生しにくくなり、ユーザー体験が向上します。
:::info
レイアウトシフトについては、以下のドキュメントを参照ください。  
[CLSスコアについて](/ja/docs/tutorials/core-web-vitals-with-kuroco/#clsスコア)  
:::

### ファーストビューの範囲外にある `<img>` や `<iframe>` 要素のloading属性にlazyを追加する
ページのロード時間を短縮するために、'loading="lazy"'を使用してファーストビューの範囲外の画像の遅延読み込みが行えるようになります。これにより、ユーザーがスクロールして初めて見る部分の画像の読み込みが行われます。

### Webフォントの読み込みを最適化する
Webフォントを利用する場合、ロード時間が長くなる可能性があります。これを防ぐために、'rel="preload"'を使用してフォントの読み込みを最適化し、必要なテキストだけを表示するためにフォントのサブセット化を行うと良いでしょう。

### JavaScriptはbodyの末尾で読み込む
JavaScriptをbodyの末尾で読み込むことで、HTMLとCSSが先に読み込まれ、ユーザーに早くコンテンツを表示できます。

### HTML、CSS、JSをminify化する
Minify化することで、不要な空白やコメントを削除し、ファイルサイズを削減することができます。これにより、読み込み速度が向上し、パフォーマンスが改善されます。

### 画像はwebpなどの次世代画像フォーマットを使う
WebPなどの次世代画像形式は、JPEGやPNGに比べてファイルサイズが小さいため、パフォーマンスが向上します。
:::info
KurocoでWebpを利用する方法については、以下のドキュメントを参照ください。  
[画像の動的変換について](/ja/docs/reference/api-convert-image/)  
:::

### 画像・SVGのサイズを圧縮する
画像やSVGのサイズを圧縮することで、ファイルサイズが削減され、ロード時間が短縮されます。

### SSGでページを生成する際、payloadを利用した処理を行う
静的サイトジェネレーター（SSG）を用いてページを生成すると、ページがプリレンダリングされるため、クライアント側のレンダリング負荷が減ります。Payloadを利用した処理を行うことで、必要なデータだけロードし、パフォーマンスを改善できます。
:::info
payloadを利用してAPIリクエストを削減する処理については、以下のドキュメントを参照ください。  
[Nuxt.jsのSSGで、ページの生成時にAPIリクエストを減らす方法はありますか？](/ja/docs/faq/can-i-use-nuxt-js-ssg-to-reduce-api-calls/)  
:::

### CDNキャッシュを利用する
CDNを使用すると、リソースをユーザーに近いサーバーから提供することができ、ロード時間を短縮します。また、CDNのキャッシュ機能を利用することで、更にパフォーマンスの向上が期待できます。
:::info
CDNを利用したLCPのスコア改善については、以下のドキュメントを参照ください。  
[Kurocoで簡単にできるLCPのスコア改善](/ja/docs/tutorials/core-web-vitals-with-kuroco/#lcpスコア)  
:::

### 広告、SNSボタンといったサードパーティのJavaScriptを削減・非同期で読み込む
サードパーティのJavaScriptは、ロード時間の増加やパフォーマンスの低下を引き起こす可能性があります。これを削減し、非同期で読み込むことで、パフォーマンスを改善します。

### 広告、`<iframe>`、動的なコンテンツの表示改善
これらの要素のサイズを指定することで、ブラウザは事前にスペースを確保でき、CLSを防ぐことができます。
:::info
CLSのスコア改善については、以下のドキュメントを参照ください。  
[CLSスコアについて](/ja/docs/tutorials/core-web-vitals-with-kuroco/#clsスコア)  
:::

### リクエスト数を減らす
リクエスト数を減らすことで、サーバーへの負荷を減らし、ページのロード時間を短縮します。
CSSやJavaScriptファイルの結合、スプライト画像の使用などにより実現可能です。

## 関連ドキュメント
- [KurocoでできるCore Web Vitalsへの対応の進め方](/ja/docs/tutorials/core-web-vitals-with-kuroco/)
- [画像の動的変換について](/ja/docs/reference/api-convert-image/)
- [APIのキャッシュについて](/ja/docs/reference/api-cache/)
- [Nuxt.jsのSSGを使用してAPIコール回数を削減できますか？](/ja/docs/faq/can-i-use-nuxt-js-ssg-to-reduce-api-calls/)
