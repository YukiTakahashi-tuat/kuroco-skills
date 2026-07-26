---
title: テキスト メッセージ(SMS)
category: 外部システム連携
weight: 1
---

テキストメッセージ（SMS）設定ではTwilioとの接続を設定できます。  
 
## テキスト メッセージ(SMS)設定の確認方法
[チャネル] -> [メッセージング] -> [テキスト メッセージ(SMS)]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a045602f9263d0d3684fbe5138e7a6fd.png)

## テキスト メッセージ(SMS)設定の項目説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/115c9b46ddb20ed0917a3eedd20e1444.png)

|項目   |説明  |
| :--- | :--- |
|テキストメッセージ(SMS)|テキストメッセージ(SMS)機能を有効にするかどうかを指定します。|
|Account SID|Twilio のAccount SIDを入力します。|
|Account token|Twilio のAccount tokenを入力します。|
|Twilio で取得した電話番号|Twilioで取得した電話番号を入力します。|
|更新する|[更新する]をクリックすると設定を反映します。|

## テスト送信

テキストメッセージ(SMS)機能が有効で、かつAccount SIDとTwilioで取得した電話番号が設定されている場合、テスト送信フォームが表示されます。保存済みの設定を使って、実際にSMSを送信し、連携が正しく設定されているかを確認できます。

:::caution
テスト送信すると、指定した電話番号に実際にSMSが送信されます。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/945ca73313327739947bcda0b9fa104e.png)

| 項目 | 説明 |
| :--- | :--- |
| 電話番号 | 送信先の電話番号を入力します（例: `09012345678`）。 |
| メッセージ | 送信するテキストを入力します。 |
| テストする | [テストする]をクリックすると、入力したメッセージをSMSとして送信します。送信に成功すると「送信しました。」、失敗すると「メッセージの送信に失敗しました。」と表示されます。 |

## 利用サンプル

テキストメッセージ(SMS)設置後、バッチ処理やカスタム処理内で下記の様に記述するとSMSメッセージが送信されます。

```php
{sendmail var=result to="(電話番号)@twilio.r-cms.jp" subject="Test" contents="This is Test"}
```

メッセージテンプレートは[オペレーション] -> [メッセージひな形] の `Twilio(SMS)` です。 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f6f378252f23126caec69ba9992fbf81.png)

## 関連ドキュメント
- [Twilioと連携してSMSを送信する](/ja/docs/tutorials/how-to-connect-to-twillio/)