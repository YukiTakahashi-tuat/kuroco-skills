---
title: Slack
category: 外部システム連携
weight: 1
---

SlackではSlackアプリと連携するためのBot User OAuth Tokenの入力ができます。

## Slackの確認方法
[チャネル] -> [メッセージング] -> [Slack]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/568e5421e71f00b08fa282a6b021b695.png)

## Slackの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/177d6c1ce28f91f42f471bafa7341e58.png)

|項目  |説明  |
| :--- | :--- |
|Slack|「有効にする」にチェックを入れて更新すると、Slackとの連携が有効になります。|
|Bot User OAuth Token|SlackAPIで取得した「Bot User OAuth Token」を入力します。|
|更新する|クリックすると入力した内容を反映します。|

## テスト送信

Slack連携が有効で、かつBot User OAuth Tokenが設定されている場合、テスト送信フォームが表示されます。保存済みの設定を使って、実際にSlackへメッセージを送信し、連携が正しく設定されているかを確認できます。

:::caution
テスト送信すると、指定したチャンネルに実際にメッセージが送信されます。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/28df4c7f4cf0bae423d9cc1caad9ad21.png)

| 項目 | 説明 |
| :--- | :--- |
| チャネル | 送信先のチャンネルを入力します。チャンネルID、または「#チャンネル名」の形式で指定します（例: `#general`）。 |
| メッセージ | 送信するテキストを入力します。 |
| テストする | [テストする]をクリックすると、入力したメッセージをSlackに送信します。送信に成功すると「送信しました。」、失敗すると「メッセージの送信に失敗しました。」と表示されます。 |

## 関連ドキュメント
- [Slackで定期的に確認をサポートするbotアプリ「KurocoWorkflow」のインストールと利用方法](/ja/docs/tutorials/workflow-bot/)
- [お問い合わせの受信通知をSlackで送信する](/ja/docs/tutorials/send-slack-notification-after-a-form-has-been-submitted/)