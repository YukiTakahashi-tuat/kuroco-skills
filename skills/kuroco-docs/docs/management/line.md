---
title: LINE
description: LINEの連携機能のための設定をします。
---

LINEの連携機能のための設定をします。

## LINEの確認方法
[チャネル] -> [メッセージング] -> [LINE]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/de0f457c09e66c39aa82399486f31c7a.png)

## LINEの項目説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c2ebacc1cd9474acd38853bcc0e528b1.png)

|項目   |説明  |
| :--- | :--- |
|LINE|LINE連携を有効にする場合はチェックを入れます。|
|チャンネルID|LINEの管理画面で確認したチャンネルIDを入力します。|
|秘密鍵|ブラウザで生成した秘密鍵を入力します。|
|アサーション署名キー|LINEの管理画面で確認したアサーション署名キー(kid)を入力します。|
|更新する|[更新する]をクリックすると設定を反映します。|

## テスト送信

LINE連携が有効で、かつチャンネルIDとアサーション署名キー(kid)が設定されている場合、テスト送信フォームが表示されます。保存済みの設定を使って、実際にLINEユーザーへメッセージを送信し、連携が正しく設定されているかを確認できます。

:::caution
テスト送信すると、指定したLINEユーザーに実際にメッセージが送信されます。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8a0ad0b1e1b261e94356c95e63d24051.png)

| 項目 | 説明 |
| :--- | :--- |
| あて先 | 送信先のLINEユーザーIDを入力します。 |
| メッセージ | 送信するテキストを入力します。 |
| テストする | [テストする]をクリックすると、入力したメッセージをLINEに送信します。送信に成功すると「LINEメッセージを送信しました。」、失敗すると「LINEメッセージの送信に失敗しました。」と表示されます。 |

## 関連ドキュメント
- [LINEユーザーにメッセージを送付する](/ja/docs/tutorials/how-to-connect-to-line/)