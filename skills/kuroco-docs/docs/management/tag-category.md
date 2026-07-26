---
title: タグカテゴリ
category: コンテンツ
weight: 58
---

タグカテゴリは、作成したタグカテゴリの一覧の確認・追加・更新ができます。

## タグカテゴリ一覧
### 確認方法
[コンテンツ] -> [タグ]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b6f66c1cc9d73f7ec8cb3b5ba8d3b94a.png)

タイトル「タグ一覧」上のドロップダウンメニューから[カテゴリ設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1d2f4af5d3b6640f56633f5a357780d2.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f4babe9db5ecdeed0ed2e73c2e4b009.png)

|項目  |説明  |
| :--- | :--- |
|ダウンロードする|登録されているタグカテゴリ情報をダウンロードします。|
|ID|タグカテゴリの作成時に自動採番されます。|
|カテゴリ名|タグのカテゴリ名です。クリックするとカテゴリの編集画面に遷移します。|
|更新日時|最後に更新された日時を表示します。|
|並び順|数の大きな順に並びます。一覧画面で入力して、画面下の[並び順を更新する]をクリックすると、一覧画面上で並び順だけ変更することができます。|

### 一括処理ボタン
![Image from Gyazo](https://t.gyazo.com/teams/diverta/999b8dd3833bec63a6ed3511049bf8dd.jpg)

一覧の左端のチェックボックスにチェックを入れて、下記いずれかをクリックすると、選択したタグカテゴリに対して一括で処理を行います。

|項目   |説明  |
| :--- | :--- |
|削除する|タグカテゴリを削除します。|
|並び順を更新する|並び順フィールドに記載された順に並び順を変更します。数字のみ利用可能で、数が大きい方が上位表示されます。|。

### ダウンロード
ダウンロードするボタンを押すとダウンロード設定モーダルが開きます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/37d95642596840b87b985156f10d2be3.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/bef850bf050dd09a9ba1280b0f091c6b.png)

| 項目 | 説明 |
| :--- | :--- |
| 生成されるCSVの行数 |ダウンロードされるデータの件数が表示されます。|
| 文字コード | ダウンロードする文字コードを指定します。 |
| キャンセル | モーダルを閉じます。 |
| CSVをダウンロードする | 設定した内容でダウンロードします。 |

## タグカテゴリの編集
### 編集方法
[コンテンツ] -> [タグ]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b6f66c1cc9d73f7ec8cb3b5ba8d3b94a.png)

タイトル「タグ一覧」上のドロップダウンメニューから[カテゴリ設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1d2f4af5d3b6640f56633f5a357780d2.png)

タグカテゴリ一覧ページから編集をしたいタグカテゴリの[カテゴリ名]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3f13f8482f1cd08788e3669425a11527.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a82375d374a7dca74cf384044bab8d44.png)

|項目  |説明  |
| :--- | :--- |
|カテゴリ名|タグのカテゴリを入力します。|
|親カテゴリ|親カテゴリを選択します。|
|対象|カテゴリが設定されたタグが表示される対象の機能を限定できます。<br/>コンテンツ定義IDを空にした場合は全てのコンテンツが対象になります。<br/>対象の設定は子カテゴリに引き継がれます。|
|並び順|数の大きな順に並べ替えできます。|
|編集制限|このカテゴリの編集を制限する・しないを選択します。デフォルトは「制限なし」にチェックがあります。<br/>「制限あり」にするときは、編集を許可するグループを選択してください。グループは複数選択できます。|
|更新する|タグカテゴリの変更内容を反映します。|
|削除する|表示しているタグカテゴリを削除します。|

## 関連ドキュメント
- [タグ](/ja/docs/management/tag/)
- [タグ一覧](/ja/docs/management/tag-list/)
- [タグアップロード](/ja/docs/management/tag-upload/)
- [APIのレスポンスをタグカテゴリで絞り込みたい](/ja/docs/faq/filtering-api-responses-by-tag-category/)
