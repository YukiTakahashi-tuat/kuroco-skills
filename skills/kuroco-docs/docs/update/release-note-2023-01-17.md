---
title: 2023.01.17 リリースノート
description: 2023年1月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2023年1月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### コンテンツ管理

- コンテンツ定義に、コンテンツに指定するslugを必須設定出来る機能を追加。  
  - [コンテンツ定義](/ja/docs/management/content-structure-topics-group/#項目説明-1) 

- グループ化したコンテンツの親項目にslugの設定を追加。
   - [コンテンツ定義](/ja/docs/management/content-structure-topics-group/#項目設定) 

### フォーム
- InquiryMessage::send のエンドポイントに、お礼メールにメンバー情報をアサインするパラメータを追加。
  - [問い合わせのお礼メールに、ログインユーザーの情報を転載することはできますか？](/ja/docs/faq/how-do-i-include-user-details-in-the-thankyou-email/#inquirymessagesend-のエンドポイントにmember_info_flg-true-の設定をする)

### API
- 仮メンバーの追加/更新/削除用のAPIを追加。
  - [エンドポイント 設定項目一覧](/ja/docs/reference/endpoint-settings/#メンバー)

- filterクエリで関連している情報を元にフィルターする機能を追加。<br/>タグID1,2,3いずれかに紐付くコンテンツを取得できるようになりました。tag_idでの指定とは異なり他の条件との組み合わせが柔軟に行えます。
  - [関連しているデータを条件にしたfilter機能](/ja/docs/reference/r-filter/)

- APIでのコンテンツ更新・追加時にワークフローが利用できるようになりました。
  - [APIでのコンテンツ更新・追加時にワークフローは利用できますか？](/ja/docs/faq/can-i-add-or-update-workflow-content-via-api/)

- アクティビティが階層構造を持てるようになりました。  
  - [コメント機能に階層構造を追加する](/ja/docs/tutorials/add-depth-to-the-comment-function/)

- 副言語のプレビューにtagsの情報が追加でレスポンスされるようになりました。

- 一覧に載せないデータも取得するためのパラメータ(`get_unlisted_data`)を追加。
  - [「一覧に表示する > 載せない」で登録したコンテンツをAPIのレスポンスに含めることはできますか？](/ja/docs/faq/is-it-possible-to-get-api-responses-for-content-registered-with-do-not-display-in-list/)
 
### その他
- ファイルマネージャーにZIPファイルの展開機能を実装。
  - [ファイルマネージャー](/ja/docs/management/file-manager/#zipファイルの展開)

## 外部連携機能

### WordPress
- WordpressからエクスポートされたXMLをKurocoへインポートできるようになりました。
  - [WordPressのXMLファイルをKurocoへインポートする](/ja/docs/tutorials/import-wordpress-xml-files-into-kuroco/)

### OAuthSP
- OAuthSPにプライベートURLを許可するの設定を追加。  
  - [SSO OAuth SP](/ja/docs/management/sso-oauth-sp/#項目説明-1)

## 管理画面のUI/UX改善
### ダウンロードモーダル
- コンテンツダウンロードのモーダルウィンドウに、適用された検索条件が表示されるようになりました。

### フォーム
- フォームのメール送信機能で、あて先の入力方法をラジオボタンで選択するようになりました。

## バグ修正
- コンテンツのCSVダウンロード時に画像のファイル名が含まれないバグを修正しました
- Firefoxでコンテンツ一覧の表示項目変更の際、項目が2重に追加されバグを修正しました。
- フォームのname, email, category, messageの名前の変更がメールひな形に反映されないバグを修正しました。
- FireFoxで管理画面内の日本語検索ができないバグを修正しました。
- Topics::bulk_upsertのAPIで地図のコンテンツ項目を更新できないバグを修正しました。
- コンテンツの編集画面から日本語でタグの追加ができないバグを修正しました。
- カスタムメンバーフィルターを一覧ページから削除するとシステムエラーになるバグを修正しました。
- 「エクセル向けCSVダウンロード」のチェックを外した状態で削除フラグが文字列で保存されている場合にCSVアップロードができないバグを修正しました。

## 関連ドキュメント
- [コンテンツ定義](/ja/docs/management/content-structure-topics-group/)
- [ファイルマネージャー](/ja/docs/management/file-manager/)
- [WordPressのXMLファイルをKurocoへインポートする](/ja/docs/tutorials/import-wordpress-xml-files-into-kuroco/)
- [関連しているデータを条件にしたfilter機能](/ja/docs/reference/r-filter/)
- [2022.10.17 リリースノート](/ja/docs/update/release-note-2022-10-17/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
