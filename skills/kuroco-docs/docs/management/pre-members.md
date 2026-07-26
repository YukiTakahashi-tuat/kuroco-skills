---
title: 仮メンバー
category: メンバー管理
weight: 1
---

ここではサイトに登録された仮メンバーの一覧の確認・追加・更新ができます。

## 仮メンバー一覧
### 確認方法
[メンバー管理] -> [メンバー]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9f723805eaeba337a44d33e3dddf6b9b.png)

メンバー一覧ページから[メンバー]をクリックし、表示されたプルダウンから[仮メンバー一覧]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d10649491e3a189749f0fe88210c807c.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/71a5fff2b731d849c070884ef22af936.png)

|項目   |説明  |
| :--- | :--- |
|検索する|条件を設定して仮メンバーの検索ができます。|
|ダウンロードする|登録されている仮メンバー情報をダウンロードします。|
|ID|仮メンバーIDを表示します。仮メンバーIDは仮メンバー登録時に自動で採番されます。|
|メールアドレス|仮メンバーのメールアドレスを表示します。|
|Key|本登録ページで使用するKeyを表示します。Keyは仮メンバー登録時に自動で採番されます。|
|有効期限|仮メンバー登録が有効な期限を表示します。|
|登録日時|仮メンバーを登録した日時を表示します。|

### 一括処理
![Image from Gyazo](https://t.gyazo.com/teams/diverta/131b53107d84b7debbfb0d6c07e83d88.png)

一覧の左端のチェックボックスにチェックを入れて、下記いずれかをクリックすると、選択した仮メンバーに対して一括で処理を行います。

|項目   |説明  |
| :--- | :--- |
|削除する|仮メンバーを削除します。|

## 仮メンバーの編集
### 編集方法
[メンバー管理] -> [メンバー]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9f723805eaeba337a44d33e3dddf6b9b.png)

メンバー一覧ページから[メンバー]をクリックし、表示されたプルダウンから[仮メンバー一覧]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d10649491e3a189749f0fe88210c807c.png)

仮メンバー一覧のページから編集をしたい仮メンバーの[メールアドレス]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c392b79ff590bfdbbdcd00db3d53a9c1.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/edecb83842286ffc8251c9e7bde6d724.png)

|項目   |説明  |
| :--- | :--- |
|仮メンバーID|仮メンバーのIDを表示します。|
|メールアドレス|メールアドレスを入力します。ext_infoのemailのエイリアスです。|
|拡張情報|拡張情報を追加できます。本登録時にメンバー情報として復元するために使用します。下記の例のように記述します。<br/>例) `{"email":"example@example.com","provisional_name":"yamada taro","tel":"00-0000-0000","login_id":"example"}`
|key|本登録時に使用するKeyを表示します。|
|有効期限|仮メンバー登録が有効な期限を表示します。|
|登録日時|仮メンバーが仮登録した日時を表示します。|
|メンバーID|仮メンバーが本登録された時に採番されたメンバーIDを表示します。|

### 各ボタン/更新コメント
|項目   |説明  |
| :--- | :--- |
|更新する|仮メンバーの変更を反映します。|
|削除する|表示している仮メンバーの仮登録を取消します。|
|更新コメント|仮メンバーを更新する際にコメントを残すことができます。|

## 関連ドキュメント
- [仮メンバーアップロード](/ja/docs/management/pre-members-upload/)
- [メンバー](/ja/docs/management/member/)
- [会員登録画面に仮登録機能を実装する](/ja/docs/tutorials/setting-up-pre-member-registration-form/)
- [新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)
