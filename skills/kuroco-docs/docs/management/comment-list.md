---
title: アクティビティ
category: Activity
weight: 1
---

アクティビティでは、作成したアクティビティの確認・追加・更新ができます。

アクティビティは、下記3種類に分類され、
「モジュール」で選択した値により表示が変わります。

- [Firestore以外](#firestore以外)
- [Firestore](#firestore)
- [お気に入り](#お気に入り)

それぞれ説明します。

## Firestore以外
### アクティビティ一覧
#### 確認方法

[アクティビティ定義]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3d03eca17e83f0ff27222735f1510d98.png)

アクティビティ定義ページから、確認をしたいアクティビティのアクティビティ数をクリックします。
（モジュール「Firestore」以外を選択してください。）

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2b6a3957ebe011296a85c8fa58d16cb3.png)

#### コメント一覧
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6efccfc2cb466d38c3b73acec6611e1b.png)

|項目   |説明  |
| :--- | :--- |
|検索する|登録済みのタグを検索できます。[詳細検索]をクリックすると、カテゴリ・公開状況・表示件数の選択欄が表示されます。条件を入力し、[検索する]をクリックすると、タグの絞り込みが可能です。|
|ダウンロードする|登録されているアクティビティ情報をダウンロードします。|
|公開状況|公開状態を表示します。|
|投稿日時|投稿日時を表示します。|
|コメント|コメントを表示します。クリックすると[アクティビティ詳細画面](#アクティビティ詳細firestore以外)に遷移します。|
|タイトル|アクティビティした該当のモジュールのタイトルを表示します。|
|投稿者|アクティビティ実行ユーザーの名前とユーザーIDを表示します。|
|IPアドレス|ユーザーのIPアドレスを表示します。|
|更新日時|最後に更新した日時を表示します。|

#### 申請一覧
「申請一覧」のタブをクリックすると、公開状況が申請中になっているアクティビティのみが表示されます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/07ee332aeb0b9007688bcbda8b15a665.png)

#### 一括処理
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e5169f2e293031f44fa7ddab24359169.png)

一覧の左端のチェックボックスにチェックを入れて、下記いずれかをクリックすると、選択したアクティビティに対して一括で処理を行います。

|項目   |説明  |
| :--- | :--- |
|公開にする|アクティビティを公開します。|
|非公開にする|アクティビティを非公開します。|
|削除する|アクティビティを削除します。|

### アクティビティ詳細
#### 確認方法
アクティビティ一覧画面より[コメント]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/095971d1129b215d129df597f204a5c8.png)

#### 項目説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/5d70b7f976efbc6b54d605c4efa1e4e3.png)

|項目   |説明  |
| :--- | :--- |
|名前|ユーザーの名前を表示します。|
|メールアドレス|ユーザーのメールアドレスを表示します。|
|投稿日時|投稿日時を表示します。|
|コメント|コメントを表示します。|
|モジュール名|アクティビティした該当のモジュール名を表示します。|
|拡張データ| JSON形式の拡張データを表示します。|
|IPアドレス|ユーザーのIPアドレスを表示します。|
|公開・非公開|公開ステータスを選択します。|

## Firestore

:::caution
調整中のため、本機能はご利用いただけません。更新までしばらくお待ちください。
:::

### アクティビティ一覧
#### 確認方法

[アクティビティ定義]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3d03eca17e83f0ff27222735f1510d98.png)

アクティビティ定義ページから、モジュール「Firestore」のアクティビティをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/90c2c7b3db00d9084725a1b300f193e1.png)

Firestoreのアクティビティ一覧ページが表示されます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/1673c429f3bdca527c39e0e8962847ed.png)
#### 項目説明

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/ec25c7943ddc111a34096fc877965978.png)
Firestoreと連携した内容が表示されます。

上記画像の赤枠内はFirstoreコレクションの名前で、緑枠内はアクティビティ設定で設定できるFirestoreフィールドです。

Firestoreを確認すると、下記のように表示されます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/1f823a14a32b31500f3a484a7069ef27.png)

## お気に入り
### お気に入り一覧

#### 確認方法

[アクティビティ] -> [お気に入り]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7399060a870cdd79dd068ddbaf513698.png)

#### 項目一覧

![Image from Gyazo](https://t.gyazo.com/teams/diverta/361abcf238eed417a84d440f09ff6404.png)

|項目   |説明  |
| :--- | :--- |
|検索する|お気に入りの絞り込み検索を行えます。|
|ダウンロードする|登録されているお気に入り情報をダウンロードします。|
|お気に入りID|お気に入りのIDを表示します。|
|アクション|お気に入りのアクション種別を表示します。<br/>アクション種別にSlugが指定されている場合はSlugで表示されます。|
|お気に入り日時|お気に入りに登録された日時を表示します。|
|タイトル|ユーザーがお気に入りにしたモジュールのタイトルを表示します。|
|モジュールタイプ|ユーザーがお気に入りにしたオブジェクトのモジュールタイプを表示します。|
|お気に入りしたメンバー|お気に入りに登録したユーザーの名前とメンバーIDを表示します。|

#### 一括処理

![Image from Gyazo](https://t.gyazo.com/teams/diverta/61c34b06963aeb4d26747e8253418377.png)

一覧の左端のチェックボックスにチェックを入れて、「削除する」をクリックすると、選択したお気に入りを削除します。

#### ダウンロード
ダウンロードするボタンを押すとダウンロード設定モーダルが開きます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0578372b63bc44601f63b78b5d5a82d6.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/644779126c16720ee728629d6a8eb8df.png)

| 項目 | 説明 |
| :--- | :--- |
| 生成されるCSVの行数 |ダウンロードされるデータの件数が表示されます。|
| 文字コード | ダウンロードする文字コードを指定します。 |
| キャンセル | モーダルを閉じます。 |
| CSVをダウンロードする | 設定した内容でダウンロードします。 |

### アクション種別一覧

#### 確認方法

[アクティビティ] -> [お気に入り]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7399060a870cdd79dd068ddbaf513698.png)

ページタイトル「お気に入り一覧」の上の[アクティビティ]をクリックし、表示されたプルダウンメニューから、[アクション種別設定]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/fe14d55a5f35bc976f516be06f01337a.png)

#### 項目一覧

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1d4c864195fa54422ec5ac514cfb559a.png)

| 項目 | 説明 |
| :--- | :--- |
|アクション種別|対象のアクション種別を表示します。|
|Slug|アクション種別に設定されたSlugを表示します。|
|更新日時|最後に更新した日時を表示します。|

#### 一括処理

![Image from Gyazo](https://t.gyazo.com/teams/diverta/159c6a614d6adac4864fefee84435247.png)

一覧の左端のチェックボックスにチェックを入れて、「削除する」をクリックすると、選択したお気に入りを削除します。

#### アクション種別編集

[追加]ボタン、もしくは編集したいアクション種別のSlugをクリックするとアクション種別編集画面に遷移します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/226ee19a270633ab6ebb75caa6229d85.png)

アクション種別編集でアクション種別とそのSlugを設定できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d4f5996c92c0ed21e1a24e7492107cdf.png)

## 関連ドキュメント
- [コンテンツにコメント機能を追加する](/ja/docs/tutorials/integrate-activity-comment/)
- [コメント機能に階層構造を追加する](/ja/docs/tutorials/add-depth-to-the-comment-function/)
- [アクティビティ機能で、特定ユーザーにしか見れないコメントを残す](/ja/docs/tutorials/how-to-only-display-comments-that-are-addressed-to-a-specific-user/)
