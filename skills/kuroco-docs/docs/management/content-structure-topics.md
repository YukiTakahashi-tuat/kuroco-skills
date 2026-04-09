---
title: コンテンツ
category: コンテンツ定義
weight: 94
---

コンテンツでは、作成したコンテンツの一覧の確認・追加・更新ができます。

## コンテンツ一覧
### 確認方法
[コンテンツ定義]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6d477495dee779847cbef94b8f191b26.png)

コンテンツ定義ページから確認をしたいコンテンツ定義の[一覧]をクリックします。   
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4a93fba15b29aab7a803aa0ecb3209e5.png)

### 詳細検索
[詳細検索]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7ac8b61bf2bc063c206ad820c0d80d20.png)

絞り込み条件を作成できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b2f51ab170bc00381d9e97ff5b5e7995.png)

### 表示項目設定
コンテンツ一覧右上の歯車マークをクリックすると、表示項目設定が表示されます。  
コンテンツ一覧に表示する項目を設定できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/11aa07a2d8b12b6979bbae1590ad5a49.png)

|項目   |説明  |
| :--- | :--- |
|表示項目|ドラッグ&ドロップで表示項目の位置を変更できます。|
|選択|一覧に表示するリストから選択し追加できます。|
|キャンセル|設定変更をキャンセルされます。|
|適用する|設定変更を適用します。|

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7b7fe6681bb8979d10c86e073ccb8434.png)

|項目   |説明  |
| :--- | :--- |
|公開|コンテンツの公開状態を確認できます。<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/f6ba28f304045d08a896b276917750d1.jpg)：公開<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/fdf3714bf49ef20ec1f90b6c9e957697.png)：アクセス制限有り<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/ded341265dda92d33617efd4d4857cb2.png)：非公開|
|日付|コンテンツに設定した日付が表示されます。|
|タイトル|コンテンツのタイトルが表示されます。|
|更新日時|コンテンツを最後に更新した日時が表示されます。|

### 一括処理ボタン
![Image from Gyazo](https://t.gyazo.com/teams/diverta/58ad409f70ab2f43c514260aeca630a9.png)

一覧の左端のチェックボックスにチェックを入れて、下記いずれかをクリックすると、選択したコンテンツに対して一括で処理を行います。

また、承認ワークフローを選択すると状態の更新を一括で申請します。

|項目   |説明  |
| :--- | :--- |
|公開にする|コンテンツを公開にします。|
|非公開にする|コンテンツを非公開にします。|
|削除する|コンテンツを削除します。|

### 更新履歴の確認
コンテンツ一覧画面右上の「その他」をクリックし、[更新履歴]をクリックすると、各コンテンツの編集履歴が一覧で確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/21497edcbc1262569380cd1c3ed3892e.png)

#### コンテンツ更新履歴
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2b80d350e3ef441565cab2bf2073d169.png)

|項目 |説明 |
| :--- | :--- |
|更新日時|コンテンツが更新された日時を表示します。|
|更新者|コンテンツを更新したメンバー名を表示します。|
|タイトル|コンテンツのタイトルを表示します。|
|モジュール|モジュール種類を表示します。|
|言語|言語を表示します。|
|アクション|実行した処理の種類を表示します。<br/>アクションは以下の6種類です。<br/><ul><li>新規追加</li><li>更新</li><li>削除</li><li>申請</li><li>承認</li><li>承認差し戻し</li></ul>|

## コンテンツの編集
### 編集方法
[コンテンツ]より、該当のコンテンツ定義名をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/71324e8a98849045114f1954f87d56f8.png)
コンテンツ一覧ページから編集をしたいコンテンツの[タイトル]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0a78372c7deb7a93e32a5228c771ef93.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4402626ccb36ed642fb3a87f4f8d1149.png)

|項目   |説明  |
| :--- | :--- |
|Slug|コンテンツのSlugを設定します。<br/>項目名の（ID：）にはコンテンツ新規作成時に自動採番されたコンテンツIDが表示されます。<br/><br/>Slugに使用できる文字列は以下のとおりです。<br/><ul><li>半角英数字</li><li>ハイフン（-）</li><li>アンダースコア（_）</li></ul>また、以下の制限があります。<br/><ul><li>数字のみの Slug は使用できません</li><li>コンテンツ定義をまたいで、サイト全体で重複はできません</li></ul>|
|日付|コンテンツの日付を設定します。|
|タイトル|コンテンツのタイトルを入力します。|

:::tip
その他、コンテンツ定義編集で設定した拡張項目の内容が表示されます。  
:::

:::tip
APIの新規作成権限がある場合、追加で設定した拡張項目の横にフィールド名(デフォルトのext_x、もしくはSlugを設定している場合はその値)が表示されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/480b55f6950d3544e57d0d8fa18c9812.png)
:::

### コンテンツのコピー
コンテンツ編集画面右上の[コピー]をクリックすると、コンテンツをコピーして新しいコンテンツを作成できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/cf5bda7760fe053cba9564d0347aa1c1.png)

表示されたメッセージの[OK]ボタンをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c5414f98b0cf714037524519ffda1e18.png)

コピーされた新しいコンテンツの編集画面が開きます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/16fd1660b698b8abf642aa3dac46b778.png)

コピー内容を確認し、必要に応じて編集後に[追加する]をクリックしてコンテンツを保存します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/41cb36e92033faa558b241d567c5b80a.png)

### 詳細設定
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4d3d4269bed4c7e7ba04370200720054.png)

|項目   |説明  |
| :--- | :--- |
|一覧に表示する|コンテンツ一覧のページに表示するか設定します。|
|上位表示する|コンテンツ一覧のページで上位に表示するか設定します。|
|APIリクエスト制限|APIリクエストを許可する範囲を選択します。複数選択可能です。この範囲は、カスタムメンバーフィルターで追加・編集できます。|

### 関連するタグ
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d44cec72533b7fe63007d14644465270.png)

コンテンツに設定するタグを設定します。
[タグを追加する]をクリックすると新規のタグを追加登録できます。

### 公開時連携の設定
![Image from Gyazo](https://t.gyazo.com/teams/diverta/78b82aa5c934fbc7aaa521fb83550ee8.png)

|項目   |説明  |
| :--- | :--- |
|連携配信|コンテンツと連動する配信を設定します。<br/>設定するとコンテンツの追加/更新時に配信機能の編集画面に遷移します。|

### 公開設定
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e3482dd962676ed8baae30c537e1bf57.png)

|項目   |説明  |
| :--- | :--- |
|公開にする|コンテンツを公開します。|
|非公開にする|コンテンツを非公開にします。|
|公開日指定|開始日付、終了日付を任意に指定してコンテンツを公開します。|

### GitHub
![Image from Gyazo](https://t.gyazo.com/teams/diverta/319f32ddee44bc1ce26a6a1b02a88a15.png)

|項目   |説明  |
| :--- | :--- |
|ワークフロー|連携したGitHubの動作を選択します。<br/>無効：連携したGitHubでの動作はありません。<br/>有効：連携したGitHubでGitHub actionsが実行されます。|

### 承認ワークフロー設定
承認ワークフローの承認対象コンテンツに指定すると表示されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/003eee0377ee727098984172bbd89012.jpg)

|項目   |説明  |
| :--- | :--- |
|ワークフロー|承認ワークフローを選択します。|
|承認の反映日時|承認が反映される日時を設定します。|
|タグ|関連する承認ワークフローのタグを選択します。<br/>承認ワークフローのタグは「タグを追加する」ボタンで追加、または承認ワークフロータグ一覧画面で追加や削除ができます。|

### 各ボタン/更新コメント
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ed6ff0e374b004cdc272e030c7065495.png)

|項目   |説明  |
| :--- | :--- |
|更新する|コンテンツの変更内容を反映します。|
|途中保存する|コンテンツの変更内容を保存します。|
|プレビューを確認する|コンテンツのプレビューを確認します。<br/>参考) [KurocoとNuxt.jsで、プレビュー画面を構築する](/ja/docs/tutorials/integrate-preview-page/)|
|削除する|表示しているコンテンツを削除します。|
|更新コメント|コンテンツを更新する際にコメントを残すことができます。|

### 更新履歴の確認
コンテンツ編集画面右上の「その他」をクリックし、[更新履歴]をクリックすると、各コンテンツの編集履歴が一覧で確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/91f9cec89fd948a98516637bb29a2ec8.png)

#### コンテンツ更新履歴
更新履歴の一覧が表示されます。  
また、異なる2つの履歴を選択して[比較する]をクリックすると差分の比較ができます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a9b17bb95b308c2aecc36c679167ac81.png)

|項目 |説明 |
| :--- | :--- |
|版|版を表示します。<br/>クリックすると対象の版の状態を確認できます。|
|更新日時|コンテンツが更新された日時を表示します。|
|更新者|コンテンツを更新したメンバー名を表示します。|
|アクション|実行した処理の種類を表示します。<br/>アクションは以下の6種類です。<br/><ul><li>新規追加</li><li>更新</li><li>削除</li><li>申請</li><li>承認</li><li>承認差し戻し</li></ul>|
|コメント|更新時に残したコメントを表示します。|
|内容|更新した内容を表示します。|

## 関連ドキュメント
- [コンテンツ編集画面の表示を変更する](/ja/docs/tutorials/change-the-display-of-the-content-editing-page/)
- [コンテンツを公開したまま、指定の日時に更新する](/ja/docs/tutorials/scheduling-updates-for-published-contents/)
- [コンテンツの更新時にGitHub Actionsを自動実行する](/ja/docs/tutorials/auto-run-github-with-contents-update/)
- [WYSIWYGエディターのプレースホルダー機能を実装する](/ja/docs/tutorials/how-to-use-ckeditor-placeholder-feature/)
- [カスタム処理を利用して、コンテンツに独自のバリデーションを実装する](/ja/docs/tutorials/how-to-implement-original-validation-in-contents-edit-by-using-function/)
- [カスタム処理を利用して、コンテンツ追加時にメールを送信する](/ja/docs/tutorials/how-to-implement-original-function-into-the-middle-of-processing-by-using-function/)
- [キーワード検索用文字列を用意する](/ja/docs/tutorials/how-to-implement-cutom-body-search/)
- [WYSIWYGエディタの使用方法](/ja/docs/reference/wysiwyg/)
- [Kuroco管理画面の検索機能について](/ja/docs/reference/search-function-on-kuroco-admin-panel/)
- [KurocoとNuxt.jsで、コンテンツ一覧ページを作成する](/ja/docs/tutorials/integrate-kuroco-with-nuxt/)
- [KurocoとNuxt.jsで、コンテンツ一覧ページにページネーションを実装する](/ja/docs/tutorials/splitting-the-contents-list-into-multiple-pages/)
- [KurocoとNuxt.jsで、プレビュー画面を構築する](/ja/docs/tutorials/integrate-preview-page/)
- [関連情報選択で選択したコンテンツの全情報をレスポンスに追加するにはどうしたら良いですか？](/ja/docs/faq/add-all-information-on-the-content-selected-in-the-relational-data-selection-to-the-response/)
- [コンテンツ公開日時の設定で、時間の選択間隔を変更できますか？](/ja/docs/faq/can-i-change-the-time-selection-interval-for-the-publication-settings/)
- [カスタムテンプレートの使い方を教えてください。](/ja/docs/faq/can-i-customize-the-display-of-tables-on-the-conten-editing-screen/)
- [コンテンツ編集画面の表示を変更できますか？](/ja/docs/faq/can-i-modify-the-display-of-the-content-editor-screen/)
- [「公開設定」の選択肢をデフォルトで「非公開」にできますか？](/ja/docs/faq/can-i-set-the-public-settings-option-to-private-by-default/)
