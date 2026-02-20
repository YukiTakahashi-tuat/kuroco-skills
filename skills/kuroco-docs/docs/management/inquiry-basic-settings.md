---
title: フォーム基本設定
category: キャンペーン
weight: 94
---

フォームの基本設定の編集ができます。

## フォーム基本設定の確認方法
[キャンペーン] -> [フォーム]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ce8a9cf475516e61389f0a13e211ba1.png)

フォーム一覧から編集したいフォームの[タイトル]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f68fa638bc405db1a3425d539026cbd3.png)

## 基本設定項目一覧

<a><img src="https://t.gyazo.com/teams/diverta/98e42b23df35e86675ea06830950e407.png" style="width:500px; max-height:none;" /></a>

<a><img src="https://t.gyazo.com/teams/diverta/7cdd28e115441ae096440f124a58d232.png" style="width:500px; max-height:none;" /></a>

<a><img src="https://t.gyazo.com/teams/diverta/a10b11fa133870239ab3fddbf26c1272.png" style="width:500px; max-height:none;" /></a>

|項目   |説明  |
| :--- | :--- |
|タイトル|フォームのタイトルです。|
|Slug|Slugを編集できます。|
|並び順|ここで設定されている数値の大きい順に、一覧に表示します。|
|説明|ユーザー閲覧側のフォーム一覧ページに表示される説明文です。|
|サンクス文言|フォームの送信完了後に表示されます。|
|フォーム完了タグ|フォームの送信完了後に表示されます。効果測定タグなどはこちらに設定してください。|
|お礼メール送信|フォームの送信があったとき、送信者へお礼メールを送信するかどうかを設定できます。<br/>[送信する]を選択すると、送信するメールのタイトルと内容を設定できます。|
|配信先メールアドレス|フォームの送信があったとき、ここで設定したアドレスに通知されます。<br/>複数のアドレスを設定する場合は、[追加する]ボタンから行を追加ください。<br/><ul><li>通知しない：フォームの送信があった場合でも、通知はありません。</li><li>通知する：フォームの送信があった旨の通知メールが送信されます。</li><li>入力内容全て通知：フォームの送信内容が全て通知されます。<br/>「管理者送信メールのZIPパスワード」を設定すると、フォームの送信内容が圧縮されてzipファイルで送信されます。個人情報を取得する場合は、パスワードの設定を推奨します。</li><li>タイトル：ここで設定したタイトルが、通知メールのタイトルになります。入力がない場合は、フォームのタイトルを表示します。</li></ul>通知メールの内容は[メッセージひな形](/ja/docs/management/email-template/)で編集可能です。|
|メール送信元（From）|フォームから送信されたメールに対する返信用のメールアドレスを設定します。この項目が空の場合、Emailは管理者メールで設定したメールアドレスから送信されます。|
|ステータス一覧|届いたメールに設定するステータスを編集できます。|
|データベースにフォームデータを残さない|データベースにデータを保存しない場合に有効にします。<br/>Kurocoに回答データが保存されなくなり、「回答」「メール送信」「レポート」タブは表示されません。また、回答ID（inquiry_bn_id）も発行されません。|
|自動ユーザ登録|チェックを入れて、登録時にセットされるグループを設定すると、フォームの送信者がユーザ登録されてい無い場合に、自動でユーザ登録します。|
|ステータス|<ul><li>「有効にする」にチェックあり：フォームを利用できます。</li><li>「有効にする」にチェックなし：フォームの利用ができず、一覧や入力欄は表示しません。</li></ul>|

## APIリクエスト制限
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0eda44ee317e55b28bb366c67dc64b04.png)

|項目   |説明  |
| :--- | :--- |
|APIリクエスト制限|APIリクエストを許可する範囲を選択します。複数選択可能です。<br/>この範囲は、カスタムメンバーフィルターで追加・編集できます。|

## 管理画面のアクセス制限
![Image from Gyazo](https://t.gyazo.com/teams/diverta/171369bd319cca343e40ce01bd972566.png)

|項目   |説明  |
| :--- | :--- |
|アクセス制限 - 基本設定|基本設定に対してアクセス制限を設定します。<br/>「制限有り」を選択すると、許可するグループを選択できます。|
|アクセス制限 - 項目設定|項目設定に対してアクセス制限を設定します。<br/>「制限有り」を選択すると、許可するグループを選択できます。|
|アクセス制限 - 回答|フォームから送信されたメールに対してアクセス制限を設定します。<br/>「制限有り」を選択すると、許可するグループを選択できます。|
|アクセス制限 - ダウンロード|ダウンロードに対してアクセス制限を設定します。|
|編集制限 - 回答|[制限無し]にすると、過去の回答の内容を編集できるようになります。|

## ボタン
![Image from Gyazo](https://t.gyazo.com/teams/diverta/961aef9c2f9e314bb674727c025083f9.png)

|項目   |説明  |
| :--- | :--- |
|[更新する]ボタン|設定内容を保存・更新します。|
|[削除する]ボタン|表示しているフォームを削除します。|

### 基本設定更新履歴の確認
フォーム編集画面右上の[その他]をクリックし、[基本設定更新履歴]をクリックすると、基本設定の編集履歴が一覧で確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/026daeccf113e06ab333e492d8006df8.png)

#### 基本設定更新履歴
![Image from Gyazo](https://t.gyazo.com/teams/diverta/400c3dc9b58c99cb33c81093121f40f3.png)

|項目 |説明 |
| :--- | :--- |
|版|版を表示します。<br/>クリックすると対象の版の状態を確認できます。|
|更新日時|コンテンツが更新された日時を表示します。|
|更新者|コンテンツを更新したメンバー名を表示します。|
|アクション|実行した処理の種類を表示します。<br/>アクションは以下の6種類です。<br/><ul><li>新規追加</li><li>更新</li><li>削除</li><li>申請</li><li>承認</li><li>承認差し戻し</li></ul>|
|コメント|更新時に残したコメントを表示します。|
|内容|更新した内容を表示します。|

## 関連ドキュメント
- [フォームの回答を送付したユーザー向けに配信メッセージを送付する](/ja/docs/tutorials/sending-notification-messages-to-users-who-submitted-form-responses/)
- [フォーム送信によりメンバー登録されるユーザーのメンバー情報にフォームの回答内容を設定する](/ja/docs/tutorials/how-to-implement-original-function-into-the-member-info-when-form-send-with-member-regist/)
- [フォームにリマインダー機能を追加する](/ja/docs/tutorials/add-reminder-function-to-form/)
- [お礼メールをカスタマイズできますか？](/ja/docs/faq/can-i-customize-my-thank-you-e-mail/)
- [問い合わせのお礼メールに、お客様が入力した内容を転載することはできますか？](/ja/docs/faq/how-do-i-include-inquiry-details-in-the-thankyou-email/)
- [問い合わせのお礼メールに、ログインユーザーの情報を転載することはできますか？](/ja/docs/faq/how-do-i-include-user-details-in-the-thankyou-email/)
- [問い合わせのお礼メールに、コンテンツの情報を紐づけできますか？](/ja/docs/faq/how-do-i-include-content-details-in-the-thankyou-email/)
- [お礼メールや通知メールに問い合わせNoを表示させたいのですができますか？](/ja/docs/faq/how-do-i-display-inquiry-numbers-in-thankyou-emails-and-notifications/)