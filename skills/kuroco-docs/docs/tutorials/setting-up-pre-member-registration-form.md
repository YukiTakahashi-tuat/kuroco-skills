---
title: 会員登録画面に仮登録機能を実装する
description: 新規会員登録時、登録メールアドレスあてに認証用のメールを送付する仮登録機能を実装します。仮登録メールのリンクから本登録画面にアクセスし、パスワードを設定して登録完了とする流れを想定します。
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

## 概要
新規会員登録時、登録メールアドレスあてに認証用のメールを送付する仮登録機能を実装します。
仮登録メールのリンクから本登録画面にアクセスし、パスワードを設定して登録完了とする流れを想定します。

### 学べること
仮登録機能は以下の手順で実装します。

- [APIの設定](#apiの設定)
- [Swagger UIで仮登録機能の動作を確認する](#swagger-uiで仮登録機能の動作を確認する)  
- [メッセージひな形を調整する](#メッセージひな形を調整する)  
- [フロントエンドの実装をする](#フロントエンドの実装をする)

### 前提条件
このページは、KurocoとNuxt.jsでのプロジェクトが構築済みであることを前提としています。  
まだ構築していない場合は、下記のチュートリアルを参照してください。  

:::info
[Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)  
[KurocoとNuxt.jsで、新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)
:::

:::info
本チュートリアルでは以下のバージョンでコードを書いています。  
Nuxt2: v2.15.8  
Nuxt3: v3.8.0  
:::

## APIの設定
まずは仮登録機能で使用するAPIを登録します。  

### API基本設定を行う
まずはAPIの登録をします。  
Kurocoの管理画面から[API]->[Default]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d5a0c3aacbb47a0e6c9fb95819d14622.png)

[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/aa425815fa52294d9cac473ad30f8128.png)

タイトル、版、ディスクリプションを入力して[追加する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/21f8d14592fbff6633975e6fd606c654.png)

追加したAPIに遷移しますので、続いて、セキュリティの設定をします。  
[セキュリティ]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e275e5521228b8a03413c147921479ee.png)

[Cookie]を選択して[保存する]をクリックします。  
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/6dcf2c3d012ebf03155f8926f0695379.png)
注意)  
- セキュリティについては何らかの設定を適用してください。本チュートリアルでは、Cookieを利用します。
- Cookieをセキュリティ用のトークンとして利用する場合、APIドメインとフロントエンドのドメインが違うとサードパティクッキーの問題があり、Safari等で認証が効きません。<br/>フロントエンドとAPIドメインをサブドメイン違いで設定をする必要があるので、[独自ドメイン/TLS証明書](/ja/docs/management/custom-domain-tls-certificate/)でAPIドメインを設定し、[アカウント設定](/ja/docs/management/account/)からAPIドメインを変更ください。<br/>（Chromeでは正常に動作しますので、開発やテストの段階ではまずChromeで構築していただくことをお勧めします。）


### CORS設定を行う
[CORSを設定する] をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a340aa95db4871c92680d9e989a23c79.png)

CORS_ALLOW_ORIGINSの [Add Origin] をクリックし、下記を追加します。
- `http://localhost:3000/`
- フロントエンドドメイン
- 管理画面URL

CORS_ALLOW_METHODSの [Add Method] をクリックし、下記を追加します。
- GET  
- POST
- OPTIONS

CORS_ALLOW_CREDENTIALSの[Allow Credentials]にチェックが入っていることを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/22cf288dd0ba8dcf174e4f18ba4ab320.png)

問題なければ [保存する] をクリックします。

### エンドポイントを設定する
次にエンドポイントを作成します。今回は下記エンドポイントを作成します。  

- メンバー登録のエンドポイント
- 仮メンバー登録のエンドポイント

#### メンバー登録のエンドポイント
メンバー登録のエンドポイントを下記設定にて作成します。

|項目|設定内容|
| :--- | :--- |
|パス|member/regist|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|insert|
|default_group_id|適用するメンバーグループのIDを入力してください。<br/>グループIDは[グループ](/ja/docs/management/group/)より確認できます。|
|login_ok_flg|チェックを入れる|


![Image from Gyazo](https://t.gyazo.com/teams/diverta/1616a83c30db1b615eaddf7b2c6796e4.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3c3c5531788d2c7f9b42c5a25ec011c9.png)

設定完了後、「追加する」をクリックします。

#### 仮メンバー登録のエンドポイント
仮メンバー登録のエンドポイントを下記設定にて作成します。

|項目|設定内容|
| :--- | :--- |
|パス|member/invite|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|invite|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/96414963ec58a04a1f022ca84269d3ac.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/84fde2ba57367028949bedfbe6ca5e97.png)

設定完了後、「追加する」をクリックします。

## Swagger UIで仮登録機能の動作を確認する
APIの設定ができたらまずはSwagger UIで動作の確認をします。

### Member::inviteのエンドポイントで招待メールを送る
[Swagger UI]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/19673279fafff52541ff9eb33398f77c.png)

[/rcms-api/13/member/invite]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a04b9da39163633dfc1df837f7cacd8a.jpg)

[Try it out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/622b531b111238a400c35643ef29207e.png)

Request bodyに以下のJSONデータを入力して[Execute]をクリックします。  
```json
{
  "email": "your_mail_address@example.com",
  "ext_info": {
    "name1": "Diverta",
    "name2": "Taro"
  }
}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/470996856879963017772a63e6b5dc3b.png)

200のレスポンスと、メールの受信を確認します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b3e2519d955e13c8cf3c1bcbab6486ab.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c6ac57aad2ff7efd5fdacdbb708148c7.jpg)

メールの本文は後ほど修正するので、今はデフォルトのままで問題ありません。  
URL末尾のkeyの部分が必要になるのでメモしておきます。  

### keyを利用して、仮メンバーの情報を取得する
先ほどメンバー情報をpostしたMember::inviteのエンドポイントに、今度は発行されたkey情報をpostします。  

Member::inviteのRequest bodyに以下のJSONデータを入力して[Execute]をクリックします。

```json
{
  "email_hash": "26576b6b123c88d891c76af61d9b57ae"
}
```
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b87b26b60de455a3e0b6c0a0be3b6e11.png)

`email_hash`の値はご自身のサイトで発行したkeyを利用してください。  

すると、仮登録状態のメンバー情報がレスポンスされます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/95ed0cd19e0e32e6ce17b2796d7fc3f5.png)

こちらの情報を利用して会員登録をします。

### Member::insertのエンドポイントで会員登録をする
最後に、取得した仮メンバーの情報で会員登録のエンドポイントにリクエストして完了です。  

Swagger UIで[/rcms-api/13/member/regist]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2e2b5c7882f5be1b5d14eb004e20b3fd.jpg)

[Try it out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2e3e713fd9703abeea2e7c124c7ae699.png)

Request bodyに以下のJSONデータを入力して[Execute]をクリックします。  
login_pwdはAPIからではなく、本登録の画面で入力させる想定です。  

```json
{
  "email": "your_mail_address@example.com",
  "name1": "Diverta",
  "name2": "Taro",
  "login_pwd": "PASSWORD"
}
```
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d196dcee32ef72ba291fd258e0807b6e.png)

メンバーの新規追加ができました。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/270bcea30076ecb368d81cd535cbf979.png)

以上が仮登録機能の動作の流れになります。  
この一覧の流れをフロントエンドで実装します。  

## メッセージひな形を調整する
フロントエンドの実装の前に、Member::inviteのエンドポイントを叩いた際に送付されるメールの内容を調整しておきます。  

[オペレーション]->[メッセージひな形]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2234c8651dfa74abe9d7230dd2fb37c3.png)

識別子が`member/pre_regist_thanks`のテンプレートを探して、テンプレート名をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7165302c7eede81cfb5747886862d7fc.png)

メッセージひな形編集画面が開くので、以下のように修正して、[更新する]をクリックします。  
```smarty
RCMS-X-SUBJECT:{$smarty.const.SITE_TITLE}登録のご案内
{$ext_info.name1} {$ext_info.name2}様

弊社サイト{$smarty.const.SITE_TITLE} にご登録いただきありがとうございます。

以下のURLをクリックして登録を完了してください。  

■本登録用ページ
{$smarty.const.ROOT_URL}/login/signup_pre_regist/done/?key={$preregist_key}

よろしくお願い申し上げます。
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/05862712b8d4170ec573e25ab607053f.png)

## フロントエンドの実装をする
最後に、以上の動作をするフロントエンドを作成します。

### 仮登録用のページ作成
/login/signup_pre_regist/のディレクトリで表示できるようにファイルを作成します。  

<Tabs>
<TabItem value="Nuxt2" label="Nuxt2" default>

```markup reference title="/pages/login/signup_pre_regist/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/signup_pre_regist.vue
```

</TabItem>
<TabItem value="Nuxt3" label="Nuxt3" default>

```markup reference title="/pages/login/signup_pre_regist/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/signup_pre_regist.vue
```

</TabItem>
</Tabs>

:::caution
`/rcms-api/33/member_invite`の部分はご自身のエンドポイントのURLに変更してください。  
以下同様に、ソースコード内のエンドポイントURLはご自身のエンドポイントURLに変更をお願いします。
:::

### 本登録用のページ作成
/login/signup_pre_regist/done/ のディレクトリで表示できるようにファイルを作成します。  

- keyがない場合や、keyの桁数が想定と異なる場合に404のページを表示します。
- keyをMember::inviteのエンドポイントにPOSTして、仮メンバーの情報を取得します。
- 取得した仮メンバーの情報とlogin_pwdを合わせてMember::insertのエンドポイントへ送付します。

<Tabs>
<TabItem value="Nuxt2" label="Nuxt2" default>

```markup reference title="/pages/login/signup_pre_regist/done/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxtjs/signup_pre_registdone_done.vue
```

</TabItem>
<TabItem value="Nuxt3" label="Nuxt3" default>

```markup reference title="/pages/login/signup_pre_regist/done/index.vue"
https://github.com/diverta/kuroco-documents/blob/main/sample_code/front-end/nuxt3/signup_pre_registdone_done.vue
```

</TabItem>
</Tabs>

### 動作確認
動作の確認をして、想定通りの動作でメンバーが登録できていることを確認します。  

#### 仮登録メール送信
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2c07311e5e322a4804ead5c0231a38f0.gif)

#### 仮登録メールの内容確認
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a1975e30d4117e797211d9414e4d9a25.png)

#### 本登録
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3eafa7384b9802eeffd87e48280f3040.gif)

以上で、仮登録機能の実装が完了です。

## 関連ドキュメント
- [KurocoとNuxt.jsで、新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)
- [メッセージひな形](/ja/docs/management/email-template/)
- [お礼メールをカスタマイズできますか？](/ja/docs/faq/can-i-customize-my-thank-you-e-mail/)