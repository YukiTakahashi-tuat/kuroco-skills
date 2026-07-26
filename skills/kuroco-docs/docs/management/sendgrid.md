---
title: SendGrid
category: アカウント設定
weight: 1
---

SendGridでは管理者メールの設定と、SendGridとの接続ができます。

## SendGridの確認方法
[チャネル] -> [メール] -> [SendGrid]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3a9b92facaa18e63dfc55d7a529dcc8e.png)

## SendGridの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/8cbad23000e74ff72b664ea125f1681b.png)

|項目   |説明  |
| :--- | :--- |
|管理者メール|管理者メールとして利用するメールアドレスを設定できます。<br/>メールアドレスは送信許可ドメイン・メールアドレスに登録されている必要があります。|
|SendGrid|[更新する]にチェックを入れると、SendGrid API Keyの入力と、送信許可ドメイン・メールアドレスの設定ができます。|
| Webhook URL|SendGridのEvent Webhookに設定するURLが表示されます。|
|更新する|[更新する]をクリックすると設定を反映します。|

:::caution
SendGridと契約・接続していてもKurocoのメール送信の料金は引き続き発生します。
:::

## 関連ドキュメント
- [SendGrid連携方法](/ja/docs/tutorials/how-to-link-sendgrid/)