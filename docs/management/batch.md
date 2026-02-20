---
title: バッチ処理
description: バッチ処理では登録されたバッチの一覧を確認できます。独自に追加したバッチテンプレートから登録されたバッチについては、タイトルをクリックすることで対象のバッチテンプレートの編集画面に遷移できます。  
---

バッチ処理では登録されたバッチの一覧を確認できます。  
独自に追加したバッチテンプレートから登録されたバッチについては、タイトルをクリックすることで対象のバッチテンプレートの編集画面に遷移できます。  

## バッチ一覧
### 確認方法
[オペレーション] -> [バッチ処理]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/70590e03b9e9c548a6f5942d27c4b07e.png)

### 詳細検索

[詳細検索]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/73c600af85d8deaa664f25ab46a3b0a3.png)

絞り込み条件を作成できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a48402d8ae6f62411f55baf7b8ea9612.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ca951a850bc93fb317ae0dbfdf133f99.png)

|項目   |説明  |
| :--- | :--- |
|検索する|条件を設定をしてバッチの検索ができます。|
|ID|バッチのIDを表示します。|
|モジュール|バッチを利用する機能を表示します。|
|タイトル|バッチのタイトルを表示します。|
|識別子|設定した識別子を表示します。|
|ステータス|バッチの運用状態をを表示します。|
|タイプ|バッチの実行タイプを表示します。|
|実行(予定)日|バッチが実行される日を表示します。|
|最終実行日時|バッチが最後に実行された日時を表示します。|
|結果|バッチが実行された結果を表示します。|
|メモ|バッチに入力したメモを表示します。|

### 一括処理

![Image from Gyazo](https://t.gyazo.com/teams/diverta/07b6ddd67ef6cd49f3640b4c41470af7.png)

一覧の左端のチェックボックスにチェックを入れて、下記いずれかをクリックすると、選択したバッチに対して一括で処理を行います。

|項目   |説明  |
| :--- | :--- |
|すぐに実行する|バッチを実行します。|
|有効にする|バッチを有効にします。|
|無効にする|バッチを無効にします。|
|削除する|バッチを削除します。|

## バッチ処理編集
### 確認方法
[オペレーション] -> [バッチ処理]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/70590e03b9e9c548a6f5942d27c4b07e.png)

バッチ一覧のページから編集したいバッチ処理の[タイトル]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b029e3bde1398cf7ff9a58f3c014187c.png)

### 項目説明

<a><img src="https://t.gyazo.com/teams/diverta/263abe3290b92d8ffd5b299d151ee0d5.png" style="width:600px; max-height:none;" /></a>
<a><img src="https://t.gyazo.com/teams/diverta/277c06e44785bb26232df067be9b2189.jpg" style="width:600px; max-height:none;" /></a>

|項目   |説明  |
| :--- | :--- |
|タイトル|バッチのタイトルを入力します。|
|識別子|設定したい識別子を入力します。|
|タイプ|バッチ処理の実行タイミングを選択します。|
|メンバーID|入力したメンバーIDでログインした状態でバッチが動作します。<br/>処理の先頭に`{login member_id=x}`を書いた状態と同等です。|
|メモ|バッチに関してメモを入力します。|
|使用するコンポーネント|コンポーネント設定されている場合、使用するコンポーネントを表示します。|
|テストデータ|テストをする際に$ext_dataに入るデータを入力します。|
|処理|実行内容を記述します。|

### 各ボタン
![Image from Gyazo](https://t.gyazo.com/teams/diverta/07603cf9cf48a23be9e3295bda77a1f7.png)

|項目   |説明  |
| :--- | :--- |
|更新する|バッチ処理の変更内容を反映します。|
|テストする|バッチ処理のテストを実行します。|

## 関連ドキュメント
- [Kurocoのバッチ処理を利用する](/ja/docs/tutorials/how-to-use-batch/)
- [定期的に外部サイトのキャプチャをPDF化する](/ja/docs/tutorials/how-to-use-generate-pdf/)
- [バッチ処理を利用し、PDFの1ページ目をサムネイル画像にする](/ja/docs/tutorials/how-to-make-thumb-from-pdf/)
- [バッチ処理を使用して、CSVで日次データを保存する](/ja/docs/tutorials/how-to-implement-batch-function-exports-csv/)
- [一定期間ログインの無いメンバーへのリマインドおよび自動退会機能を実装する](/ja/docs/tutorials/implement-reminder-and-automatic-deletion-of-members/)
- [フォームにリマインダー機能を追加する](/ja/docs/tutorials/add-reminder-function-to-form/)
- [ファイルマネージャーのファイルを自動で削除する](/ja/docs/tutorials/delete-filemanager-files-by-using-smarty-plugins/)
- [デフォルトのバッチ処理 一覧](/ja/docs/reference/batch-list/)
- [カスタム処理からKurocoのAPIを呼び出せますか？](/ja/docs/faq/how-to-request-kuroco-api-from-smarty-function/)