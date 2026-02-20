---
title: テキスト メッセージ(SMS)
category: 外部システム連携
weight: 1
---

テキストメッセージ（SMS）設定ではTwilioとの接続を設定できます。  
 
## テキスト メッセージ(SMS)設定の確認方法
[外部システム連携] -> [テキスト メッセージ(SMS)]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/37846aa75f75e7f2db7d47f66e016bc9.png)

## テキスト メッセージ(SMS)設定の項目説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/115c9b46ddb20ed0917a3eedd20e1444.png)

|項目   |説明  |
| :--- | :--- |
|テキストメッセージ(SMS)|テキストメッセージ(SMS)機能を有効にするかどうかを指定します。|
|Account SID|Twilio のAccount SIDを入力します。|
|Account token|Twilio のAccount tokenを入力します。|
|Twilio で取得した電話番号|Twilioで取得した電話番号を入力します。|
|更新する|[更新する]をクリックすると設定を反映します。|

## 利用サンプル

テキストメッセージ(SMS)設置後、バッチ処理やカスタム処理内で下記の様に記述するとSMSメッセージが送信されます。

```php
{sendmail var=result to="(電話番号)@twilio.r-cms.jp" subject="Test" contents="This is Test"}
```

メッセージテンプレートは[オペレーション] -> [メッセージひな形] の `Twilio(SMS)` です。 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f6f378252f23126caec69ba9992fbf81.png)

## 関連ドキュメント
- [Twilioと連携してSMSを送信する](/ja/docs/tutorials/how-to-connect-to-twillio/)