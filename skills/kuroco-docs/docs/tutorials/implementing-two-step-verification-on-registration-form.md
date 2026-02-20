---
title: 会員登録画面に2段階認証を実装する
description: 新規会員登録時に、ランダム6桁のワンタイムパスワード(OTP)を発行して認証させる2段階認証を実装します。
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

## 概要
新規会員登録時に、ランダム6桁のワンタイムパスワード(OTP)を発行して認証させる2段階認証を実装します。

:::tip
本チュートリアルではメールを使用した2段階認証を紹介しますが、twillioと連携することでSMSによる2要素認証も同様の手順で実装できます。
:::

### 学べること
新規会員登録時の2段階認証は、それぞれの以下の手順で実装します。

- [会員登録時の2段階認証](#会員登録時の2段階認証)
  - [エンドポイントの作成](#エンドポイントの作成)
  - [内部利用のエンドポイントの作成](#内部利用のエンドポイントの作成)
  - [カスタム処理の作成](#カスタム処理の作成)
  - [SwaggerUIで動作を確認する](#swaggeruiで動作を確認する)
  - [フロントエンドの実装をする](#フロントエンドの実装をする)


### 前提条件
このページは、KurocoとNuxt.jsでのプロジェクトが構築済みであることを前提としています。  
まだ構築していない場合は、下記のチュートリアルを参照してください。  

:::info
- [Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)  
- [KurocoとNuxt.jsで、新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)  
- [会員登録画面に仮登録機能を実装する](/ja/docs/tutorials/setting-up-pre-member-registration-form/)
:::

:::tip
SMSによる2要素認証を実装する場合は以下のチュートリアルも実施が必要です。  
- [Twilioと連携してSMSを送信する](/ja/docs/tutorials/how-to-connect-to-twillio/)
:::

:::info
本チュートリアルでは以下のバージョンでコードを書いています。  
Nuxt2: v2.15.8  
Nuxt3: v3.8.0  
:::

## 事前準備
### APIの作成
DefaultのAPIと、内部処理用のInternalのAPIを利用します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e2075e3eb4d10bf62b381c1874125c00.png)

#### 内部処理用のAPI作成
Kuroco内部でのみ利用するエンドポイントはAPIを分けておくことをお勧めします。  
そこで、まずは内部利用のためのAPIを新規で作成します。  
既に追加済みの場合は次のステップに進んで構いません。  

#### APIの作成
Kuroco管理画面のAPIより「追加」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/22c37e75a8244f384deb5b706d4979da.png)

API作成画面が表示されるので、下記入力し「追加する」をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/44c341acced8d685e67ec1da1e85abac.png)

|項目|設定内容|
| :--- | :--- |
|タイトル|Internal|
|版|1.0|
|ディスクリプション|内部処理用のAPI|

APIが作成されました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3c04c600fc74102913e9e668ae5cca0e.png)

#### セキュリティの設定
次にセキュリティの設定をします。[セキュリティ] をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6bc5cb1beb28c74ede6aeca89715a647.png)

セキュリティを[動的アクセストークン]に設定して、[保存する]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/62aaa225db5d12ee84ccc6d5a52411fe.png)

セキュリティを[動的アクセストークン]に設定後、`Login::token`のエンドポイントが無い場合、利用をお勧めされますが、内部利用のみの場合は無視して構いません。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0bb1efe099bdae8f1c0481037416a5d9.png)

#### CORSの設定
次にCORSの設定をします。[CORSを設定する] をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/74cd7a36fd926dbc20b04812553072c7.png)

CORS_ALLOW_ORIGINSの [Add Origin] をクリックし、下記を追加します。

- 管理画面URL

CORS_ALLOW_METHODSの [Add Method] をクリックし、下記を追加します。

- GET  
- POST
- OPTIONS

CORS_ALLOW_REDENTIALSの[Allow Credentials]にチェックが入っていることを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f2bc3744fe6a2ab042456fa8c635195c.png)

問題なければ [保存する] をクリックします。  


## 会員登録時の2段階認証
それでは、会員登録時の2段階認証を実装してみます。  
フロントエンドからの操作は以下の3ステップを想定します。

|ステップ|フロント(ユーザー)の操作|Kurocoの処理|利用するAPI|
|:--|:--|:--|:--|
|1|メンバー登録のための基本情報を送付する|仮メンバーを作成する|Member::invite|
|2|招待メールのURLにアクセスし、ワンタイムパスワード送付のボタンをクリックする|emai_hashを利用して、仮メンバー情報にアクセス、ワンタイムパスワードを追加し、メールを送信する|Api::request_api<br/>Member::invite<br/>MemberProvisional::update|
|3|ワンタイムパスワードを入力して送付|emai_hashを利用して、仮メンバー情報にアクセス、ワンタイムパスワードが一致した場合に会員登録をする|Api::request_api<br/>Member::invite<br/>Member::insert|


### エンドポイントの作成
DefaultのAPIから[新しいエンドポイントの追加]をクリックしてエンドポイントを追加します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/21831b02823d8ec43ef328ba8c998ad7.png)

今回は下記エンドポイントを作成します。  

- 仮メンバー登録のエンドポイント
- ワンタイムパスワードを作成・送付するカスタム処理を呼ぶエンドポイント
- ワンタイムパスワードの確認と本登録をするエンドポイント

#### 仮メンバー登録のエンドポイント

|項目|設定内容|
| :--- | :--- |
|パス|2step_member_invite|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|invite|

#### ワンタイムパスワードを作成・送付するカスタム処理を呼ぶエンドポイント

|項目|設定内容|
| :--- | :--- |
|パス|set_and_send_otp|
|カテゴリー|API|
|モデル|Api|
|オペレーション|request_api_post|
|name|set_and_send_otp|

#### ワンタイムパスワードの確認と本登録をするエンドポイント

|項目|設定内容|
| :--- | :--- |
|パス|check_otp_and_regist|
|カテゴリー|API|
|モデル|Api|
|オペレーション|request_api_post|
|name|check_otp_and_regist|

### 内部利用のエンドポイントの作成
InternalのAPIから[新しいエンドポイントの追加]をクリックしてエンドポイントを追加します。 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2a2d1f79189bb2a14bb0ef9583acac2c.png)

今回は下記エンドポイントを作成します。  

- 仮メンバー更新のエンドポイント
- メンバー登録のエンドポイント

#### メンバー登録のエンドポイント
メンバー登録のエンドポイントを下記設定にて作成します。

|項目|設定内容|
| :--- | :--- |
|パス|pre_member_update |
|カテゴリー|メンバー|
|モデル|MemberProvisional|
|オペレーション|update |

#### メンバー登録のエンドポイント
メンバー登録のエンドポイントを下記設定にて作成します。

|項目|設定内容|
| :--- | :--- |
|パス|2step_member_regist |
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|insert|
|default_group_id|適用するメンバーグループのIDを入力してください。<br/>グループIDは[グループ](/ja/docs/management/group/)より確認できます。|
|login_ok_flg|チェックを入れる|

### カスタム処理の作成
#### ワンタイムパスワードを発行・送信するカスタム処理
ワンタイムパスワードとその有効期限を作成し、仮メンバー情報を更新、ワンタイムパスワードをユーザー宛に送付するカスタム処理を作成します。  

[オペレーション] -> [カスタム処理]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/629aadd18b2e71dc1d5dca3784fe6252.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3cf05595e31dd0f905466ec2a09bb835.png)

以下のように入力します。

|項目|設定|
|:--|:--|
|タイトル|set_and_send_otp|
|識別子|set_and_send_otp|
|処理|以下のコード|

```smarty reference title="set_and_send_otp"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/custom_function/request_api_post/set_and_send_otp.txt
```

:::tip
ワンタイムパスワードをSMSで送付する場合は`sendmail`の`to=$pre_member_info.data.email`の部分を
<code>to="`$pre_member_info.data.ext_info.tel`@twilio.r-cms.jp"</code>
のように変更します。
:::

#### ワンタイムパスワードの一致判定をするカスタム処理
ワンタイムパスワードが一致した場合にMember::insertで会員登録をするカスタム処理を作成します。

[オペレーション] -> [カスタム処理]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/629aadd18b2e71dc1d5dca3784fe6252.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3cf05595e31dd0f905466ec2a09bb835.png)

以下のように入力します。

|項目|設定|
|:--|:--|
|タイトル|check_otp_and_regist|
|識別子|check_otp_and_regist|
|処理|以下のコード|

```smarty reference title="check_otp_and_regist"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/custom_function/request_api_post/check_otp_and_regist.txt
```

### SwaggerUIで動作を確認する
KurocoのAPIとカスタム処理の準備ができたらSwaggerUIを利用して動作の確認をします。

#### 会員登録のリクエストを送る
Default エンドポイントのSwaggurUIから`/rcms-api/1/2step_member_invite `をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/88c2bf8b3086d5a25e0f8abf49c4f709.png)

[try it out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d9c4ea6845ea131908b4101046c6a755.png)

Request bodyに以下を入力して[Execute]をクリックします。

```json
{
  "email": "example@dexample.com",
  "ext_info": {
    "name": "MyName",
    "login_pwd": "********",
    "tel": "00011112222"
  }
}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/35f5d17cd9cdc4599af995358508f699.png)

200のレスポンスを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c23636c724661b11de897301c844cd1c.png)

招待メールが届くのでkeyの部分をコピーします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1efd798cf4b084d9ec86d50ccc6b7a88.png)

:::tip
招待メールの内容は[メッセージひな形](/ja/docs/management/email-template/#メッセージひな形編集)の`member/pre_regist_thanks`のテンプレートで編集が可能です。
リンク部分を`{$smarty.const.ROOT_URL}/login/2step_regist?key={$preregist_key}`のように修正して、
メールから直接遷移できるように調整してください。
:::

#### ワンタイムパスワードの送付リクエストを送る

`/rcms-api/1/set_and_send_otp `をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9f9f1f8feb44c5bd6f670c25bbbdd90d.png)

[try it out]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e450330f9b8640e815b81abf1f26f77d.png)

Request bodyに以下を入力して[Execute]をクリックします。

```json
{
  "email_hash": "KEY"
}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c6d724bf1a076a471d64d1aa86bb457d.png)

:::caution
`"KEY"`の部分は先ほどコピーした招待メールのkeyにしてください。
:::

200のレスポンスを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c4ed0846c4410a3584e3bb7b5ae4b8f4.png)

ワンタイムパスワードがメールで届くので確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/34977a8e6019d19f1a42d68bc28fd073.png)

#### ワンタイムパスワードを送る

`/rcms-api/1/check_otp_and_regist `をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/aeb64b1626789bb76a2765dacf1531c6.png)

[try it out]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/07027b8c6952ea046d198cb5c896d981.png)

Request bodyに以下を入力して[Execute]をクリックします。

```json
{
  "email_hash": "KEY",
  "otp":"OTP"
}
```

:::caution
`"OTP"`と`"KEY"`の部分は先ほどコピーした招待メールのkeyにしてください。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/bb8f2bf6e1f183d7233decdcac068f8f.png)

200のレスポンスを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/94cc0712de46fa0447309cacd8edbd14.png)

メンバー情報一覧に遷移すると、ユーザー登録されていることが確認できます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4c8c3112ab88b7dad2b384602a38e6ce.png)

以上でKuroco側の設定は完了です。  
SwaggerUIで確認した動作をフロントエンドで実装ください。

### フロントエンドの実装をする
#### 仮登録用のページ作成
`/login/2step_pre_regist/`のディレクトリで表示できるよう以下のファイルを作成します。

<Tabs>
<TabItem value="Nuxt2" label="Nuxt2" default>

```markup reference title="/pages/login/2step_pre_regist/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/2step_pre_regist.vue
```

</TabItem>
<TabItem value="Nuxt3" label="Nuxt3" default>

```markup reference title="/pages/login/2step_pre_regist/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/2step_pre_regist.vue
```

</TabItem>
</Tabs>

:::caution
上記サンプルのサンプルは参考のため最低限のコードになっています。  
実際に利用する際には、フォームのバリデーション処理も追加ください。
:::

#### 本登録用のページ作成
`/login/2step_regist/` のディレクトリで表示できるよう以下のファイルを作成します。

<Tabs>
<TabItem value="Nuxt2" label="Nuxt2" default>

```markup reference title="/pages/login/2step_regist/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/2step_regist.vue
```

</TabItem>
<TabItem value="Nuxt3" label="Nuxt3" default>

```markup reference title="/pages/login/2step_regist/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/2step_regist.vue
```

</TabItem>
</Tabs>

:::info
email_hashはクエリで受け取るようにしました。  
:::

#### 動作確認
自身の環境に合わせて調整し、動作確認ができたら、新規会員登録時の2段階認証の実装は完了です。  

##### 仮登録
![Image from Gyazo](https://t.gyazo.com/teams/diverta/78e46e933ea3717e8669146b1b50ad84.gif)

##### 追加のワンタイムパスワード登録
![Image from Gyazo](https://t.gyazo.com/teams/diverta/de3034fa8e973e7cbac0479bfccf8595.gif)

## 関連ドキュメント
- [Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)  
- [KurocoとNuxt.jsで、新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)  
- [会員登録画面に仮登録機能を実装する](/ja/docs/tutorials/setting-up-pre-member-registration-form/) 
- [メッセージひな形](/ja/docs/management/email-template/)
- [Smaratyプラグイン](/ja/docs/reference/smarty-plugin/)
- [カスタム処理と紐づいたAPIエンドポイントを作成する](/ja/docs/tutorials/creating-a-custom-function-endpoint/)
- [カスタム処理を利用して、APIに独自のバリデーションを実装する](/ja/docs/tutorials/how-to-implement-original-validation-in-api-by-using-function/)
- [ログイン画面に2段階認証を実装する](/ja/docs/tutorials/implementing-two-step-verification-on-login-form/)