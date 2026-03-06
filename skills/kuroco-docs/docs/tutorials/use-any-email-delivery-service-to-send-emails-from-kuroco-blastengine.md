---
title: Kurocoからのメール送信に任意のメール配信サービスを使用する(blastengine)
description: トリガ「デフォルトのメール送信方法（SendGrid）を代替」を利用すると、SendGridの代わりに、blastengine、Mailchimp、Amazon SESなどの任意のメール配信サービスを利用して、通知や招待のメールを送信できます。本チュートリアルではその例として、SendGridによるメール送信をblastengineに代替する手順を紹介します。 
---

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