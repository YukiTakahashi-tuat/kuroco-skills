---
title: ログ管理
category: オペレーション
weight: 74
---

ログ管理ではKuroco管理画面へログインしたメンバーの一覧とログイン回数の確認ができます。  

##  ログ管理の確認方法

[オペレーション] -> [ログ管理]をクリックします。 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/bec37ecc842bbf4422d0bb77e4f6b3d2.png)

##  ログ管理の項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/14a580471390a1be47e3d4b9e766adb0.png)

### 絞り込み条件
ログ管理ではキーワードやログ日時による絞り込みと、詳細検索を用意しています。

#### キーワードによる絞り込み

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ffed4d8f0011a8f9e4ec122420489553.png)

[キーワード] テキストボックスに検索するキーワードを入力します。キーワードを含むログを絞り込みます。

#### ログ日時による絞り込み
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a840e71d5b177ee1caeae3b7be2779ee.png)

ログ日時の開始と終了で期間選択します。選択した期間のログを絞り込みます。  

### ログ一覧項目
表示されるデータの項目は次の通りです。

| 項目  | 説明  |
| :--- | :--- |
|名前|ログインしたメンバーの名前を表示します。|
|所属グループ|ログインしたメンバーの所属するグループを表示します。|
|メールアドレス|ログインしたメンバーのメールアドレスを表示します。|
|ログインID|ログインしたメンバーのログインIDを表示します。|
|最終ログイン日時|メンバーが最後にログインした日時を表示します。|
|ログイン回数|期間内にメンバーがログインした回数を表示します。|

### ログ一覧のダウンロード
[ダウンロードする]ボタンをクリックするとダウンロード設定が開きます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1a11f2aec03db98b06c45cd0637a28f7.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4e05456f5b32f3ae1c2056d2f40a4877.png)

| 項目 | 説明 |
| :--- | :--- |
| 生成されるCSVの行数 |ダウンロードされるデータの件数が表示されます。|
| 文字コード | ダウンロードする文字コードを指定します。 |
| キャンセル | モーダルを閉じます。 |

## 関連ドキュメント
- [ログインログ](/ja/docs/management/login-log-list/)
- [管理画面ログ](/ja/docs/management/admin-log-list/)
- [APIログ](/ja/docs/management/api-log-list/)
- [メールログ](/ja/docs/management/mail-log-list/)
- [ログイン履歴の記録ロジックに関して教えてください](/ja/docs/faq/what-is-the-logic-behind-the-login-history/)
