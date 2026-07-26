---
title: 2024.04.17 リリースノート
description: 2024年4月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2024年4月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### API
- ログイン履歴を取得するAPIが追加されました。
  - [エンドポイント 設定項目一覧 - LoginHistory](/ja/docs/reference/endpoint-settings/#%E8%AA%8D%E8%A8%BC)
- APIの並び順を設定できるようになりました。
  - [API](/ja/docs/management/api-list/#追加)
- Tagの:Rフィルタにext_col_xxの指定が許可されました。
  - [関連しているデータを条件にしたfilter機能](/ja/docs/reference/r-filter/#tag)
- request_api_post のエンドポイントが、`Content-Type: application/x-www-form-urlencoded`に対応されました。
- Topics::insert, Topics::update で contents_type にSlugが指定できるようになりました。
- 2要素認証を管理するAPIが追加されました。

### コンテンツ管理
- 作成されたキーワードテンプレートを表示した際に、テンプレートの状態が分かるようにしました。
- テキスト(オートコンプリート)のFieldの設定を`ext_1`の形式でも指定できるようになりました。
  - [コンテンツ定義で利用できる項目設定一覧 - テキストオートコンプリート](/ja/docs/reference/list-of-extra-column-available-on-content/#テキストオートコンプリート)
- HTML、テキストエリアの縦幅・横幅を単位を指定して設定できるようになりました。
- WYSIWYGに「トークンを自動で付与する」の設定が追加されました。
  - [コンテンツ定義で利用できる項目設定一覧 - WYSIWYG](/ja/docs/reference/list-of-extra-column-available-on-content/#wysiwyg)
- 画像の動的変換に画像最適化を動作させないパラメータが追加されました。
  - [画像の動的変換について](/ja/docs/reference/api-convert-image/#kio)

### メンバー管理
- メンバーの拡張項目「日付」に対して`add_time::1`のパラメータが有効になりました。
  - [メンバー詳細設定で利用できる拡張項目一覧 - 日付](/ja/docs/reference/list-of-extra-column-available-on-member-field-settings/#日付)
- Kuroco管理画面で、自動ログイントークンの管理ができるようになりました。

### カスタム処理
- バックアップを削除するSmartyプラグイン`{backup_delete}`が追加されました。
  - [Smartyプラグイン - backup_delete](/ja/docs/reference/smarty-plugin/#backup_delete)
- `{xmltojson}`のSmaratyプラグインに、名前空間(namespace)を含む要素もJSONにエクスポートするオプションが追加されました。
  - [Smartyプラグイン - xmltojson](/ja/docs/reference/smarty-plugin/#xmltojson)
- `{purge_cdn_cache}`のSmartyプラグインにエンドポイントのURL毎にキャッシュクリアするオプションが追加されました。
  - [Smartyプラグイン - purge_cdn_cache](/ja/docs/reference/smarty-plugin/#purge_cdn_cache)
- 以下のトリガが追加されました。
  - メンバーの登録前(管理画面招待)
  - メンバーの登録前(連携時)
  - メンバーの登録後(管理画面招待)
  - メンバーの登録後(連携時)

## その他
- 後処理の出力変換リストで存在しない項目を指定した場合に、レスポンスに空の項目が追加される動作を是正しました。
- 後処理の出力許可リストを指定した場合の項目の計算方法を見直し、パフォーマンスを向上しました。
- ダッシュボードのウィジェットの並び順を設定できるようになりました。
  - [ダッシュボードのウィジェット](/ja/docs/management/dashboard-widget/)
- KurocoFrontの古い履歴を削除できるようになりました。
  - [KurocoFront設定](/ja/docs/management/kuroco-front-settings/)

## バグ修正
- 後処理で出力許可リストを指定しており対象の項目が空の場合、型がオブジェクトから配列に変わってしまう不具合を修正しました。
- ファイルマネージャーのKurocoFiles GCSフォルダに保存したファイルが一般公開状態とならない不具合を修正しました。
- 一部の環境で、フォームの回答送信時に利用されるメッセージひな形で$itemsの変数が使用できない不具合を修正しました。
- マスタ形式で"key":"0"と設定した場合にlabelが取得できない不具合を修正しました。
- 招待メールの再送時に有効期限が更新されない不具合を修正しました。
- 画像の繰り返し項目を削除した際に不正なデータとなる不具合を修正しました。
- ext_group=trueの場合、出力許可リストに指定した項目がレスポンスされない場合がある不具合を修正しました。
- Favorite::listでクエリによる複数のアクションタイプ指定ができない不具合を修正しました。
- エンドポイントの後処理に、direct=1を指定したapi_internalで404があると、エンドポイントのレスポンスコードが404になる不具合を修正しました。
- NextのYAMLファイルサンプルを修正しました。
- フォームの回答でファイル(S3)にアップロードしたファイルが表示されない不具合を修正しました。
- InquiryMessage::send で、GCS/S3ファイル項目に空オブジェクト {} を指定してPOSTすると、エラーが発生する不具合を修正しました。
- Topics::previewのエンドポイントで2つ目3つ目のカテゴリがレスポンスされない不具合を修正しました。
- コンテンツ編集のタイミングで複数選択チェックボックスのチェックを外すと必須項目のバリデーションがかからない不具合を修正しました。
- ワンタイムパスワードのQRコードが表示されないバグを修正しました。
- 一部のアカウントでメンバー情報の更新ができない不具合を修正しました。

その他、細かな改修や内部処理の修正などは、掲載しない場合もございますのでご了承ください。  
また、バグの修正は正式版反映日を待たずに、先行して反映されている場合がございます。

## 関連ドキュメント
- [API](/ja/docs/management/api-list/)
- [ダッシュボードのウィジェット](/ja/docs/management/dashboard-widget/)
- [KurocoFront設定](/ja/docs/management/kuroco-front-settings/)
- [エンドポイント 設定項目一覧](/ja/docs/reference/endpoint-settings/)
- [Smartyプラグイン](/ja/docs/reference/smarty-plugin/)
- [画像の動的変換について](/ja/docs/reference/api-convert-image/)
- [2024.01.17 リリースノート](/ja/docs/update/release-note-2024-01-17/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
