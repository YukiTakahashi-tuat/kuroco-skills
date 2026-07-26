---
title: 2024.01.17 リリースノート
description: 2024年1月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2024年1月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### コンテンツ管理
- コンテンツの拡張項目にプレースホルダが設定できるようになりました。
  - [コンテンツ定義で利用できる拡張項目一覧](/ja/docs/reference/list-of-extra-column-available-on-content/)

### API

- Favorite::listのAPIにFilterの機能が追加されました。

- CookieにPartitioned属性を付与する設定が追加されました。
  - [お知らせ-Partitioned属性を付与する設定を追加します](/ja/docs/information/2023-11-09/)

- TopicsのAPIでコンテンツを追加・更新する際、関連情報の項目をslugで指定できるようになりました。
  - [APIによるコンテンツの追加/更新時に関連情報をslugで指定できますか](/ja/docs/faq/can-i-specify-relational-data-by-slug-when-adding-updating-content-via-api/)

- Stale-While-RevalidateとStale-If-Errorが指定できるようになりました。

### フォーム
- フォームの設定項目にTRUE / FALSEの論理値を返すboolean型の拡張フィールドが追加されました。
  - [フォーム定義で利用できるフォーム項目一覧](/ja/docs/reference/form-field-list/#真偽値)

### カスタム処理
- カスタム処理に以下のトリガが追加されました。
  - [デフォルトのメール送信方法（SendGrid）を代替](/ja/docs/reference/trigger-variables/#%E3%83%87%E3%83%95%E3%82%A9%E3%83%AB%E3%83%88%E3%81%AE%E3%83%A1%E3%83%BC%E3%83%AB%E9%80%81%E4%BF%A1%E6%96%B9%E6%B3%95sendgrid%E3%82%92%E4%BB%A3%E6%9B%BF)  
    [Kurocoからのメール送信に任意のメール配信サービスを使用する(blastengine)](/ja/docs/tutorials/use-any-email-delivery-service-to-send-emails-from-kuroco-blastengine/)
  - [コンテンツの削除前](/ja/docs/reference/trigger-variables/#コンテンツの削除前)
  - [コンテンツの途中保存削除前](/ja/docs/reference/trigger-variables/#コンテンツの途中保存削除前)
  - [コンテンツの途中保存削除後](/ja/docs/reference/trigger-variables/#コンテンツの途中保存削除後)
  - [コンテンツのアップロード前](/ja/docs/reference/trigger-variables/#コンテンツのアップロード前)

- カスタム処理間で共有可能なグローバル変数をassignするSmartyプラグイン`assign_globals`が追加されました。
  - [Smartyプラグイン-assign_globals](/ja/docs/reference/smarty-plugin/#assign_globals)
  - [コンテンツの特定項目が更新されたらメールで通知する](/ja/docs/tutorials/notify-by-email-when-specific-items-in-the-content-are-updated/)

### その他
- サブサイト追加時に、`[Template]Nuxt Corporate`がコピー元として選択できるようになりました。

## UI変更

- 承認ワークフローの申請データ確認時、変更のあった項目がハイライト表示されるようになりました。

- メンバー編集ページのデザインが変更されました。

- コンテンツ定義編集画面のUIが変更されました。
  - [お知らせ-コンテンツ定義のUI変更のお知らせ](/ja/docs/information/2023-12-27/)

- 日付入力のカレンダーデザインが変更されました。  

-  `M dd, yyyy`、`dd-M-yyyy`の日付フォーマットを設定している場合の日本語表示が変更されました。  

## バグ修正
- 空の日付項目がフィルタできない不具合を修正しました。
- Favorite::listにpageID=2を指定するとレスポンスの構造が変わる不具合を修正しました。
- 購読登録通知メール/購読停止通知メールが送信されない不具合を修正しました。
- マスタのコンテンツ定義で選択肢の表示順がマスタの並び順ではなくkeyの昇順になった不具合を修正しました。
- ファイル(ファイルマネージャーから)のデータを削除できない不具合を修正しました
- 管理画面から招待を送った場合、メンバー招待の有効期限を過ぎてもメンバー登録できてしまう不具合を修正しました

その他、細かな改修や内部処理の修正などは、掲載しない場合もございますのでご了承ください。  
また、バグの修正は正式版反映日を待たずに、先行して反映されている場合がございます。

## 関連ドキュメント
- [Kurocoからのメール送信に任意のメール配信サービスを使用する(blastengine)](/ja/docs/tutorials/use-any-email-delivery-service-to-send-emails-from-kuroco-blastengine/)
- [カスタム処理に利用できるトリガと変数の一覧](/ja/docs/reference/trigger-variables/)
- [Smartyプラグイン](/ja/docs/reference/smarty-plugin/)
- [コンテンツ定義で利用できる項目設定一覧](/ja/docs/reference/list-of-extra-column-available-on-content/)
- [2023.10.16 リリースノート](/ja/docs/update/release-note-2023-10-16/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
