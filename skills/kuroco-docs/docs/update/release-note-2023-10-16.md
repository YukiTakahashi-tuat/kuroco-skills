---
title: 2023.10.16 リリースノート
description: 2023年10月16日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2023年10月16日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### コンテンツ管理
- コンテンツの追加項目にTRUE / FALSEの論理値を返すboolean型の拡張フィールドが追加されました。 
  - [コンテンツ定義で利用できる拡張項目一覧 - 真偽値](/ja/docs/reference/list-of-extra-column-available-on-content/#真偽値)

- 全文検索に利用する値を任意に設定できるようになりました。  
  PDFのテキスト化プラグインと併用し、PDFの内容も検索対象とするような使い方も可能になります。
  - [キーワード検索用文字列を用意する](/ja/docs/tutorials/how-to-implement-cutom-body-search/)

- 一度のリクエストで複数のフォームに回答を追加できるようになりました。
  - [エンドポイント 設定項目一覧 - bulk_upsert](/ja/docs/reference/endpoint-settings/#web)

- 生成したCSVダウンロードリンクを削除できるようになりました。

- Wysiwygにマークダウンでの入力機能が追加されました。

- コンテンツのCSVアップロード後に連携したGitHubActionsを実行できるようになりました。
  - [コンテンツアップロード](/ja/docs/management/content-structure-topics-csv/#コンテンツアップロード)

- Slugの自動生成機能が追加されました。  
  - [コンテンツ定義 - Slugの入力制限](/ja/docs/management/content-structure-topics-group/#項目説明-1)

### メンバー管理
- メンバーの追加項目にTRUE / FALSEの論理値を返すboolean型の拡張フィールドが追加されました。
  - [メンバー詳細設定で利用できる拡張項目一覧 - 真偽値](/ja/docs/reference/list-of-extra-column-available-on-member-field-settings/#真偽値)

- グループの権限設定で「ファイルマネージャー」に「削除」の権限が追加されました。

- カスタムメンバーフィルターをJSON形式でダウンロード・インポートできるようになりました。 
  - [カスタムメンバーフィルター](/ja/docs/management/custom-member-filter/) 

### API
- MagazineSubscriber::subscribe/unsubscribeのエンドポイントに`self_only`、 `required_key`のパラメータが追加されました。
  - [KurocoとNuxt.jsで配信購読者の登録・停止フォームを作成する](/ja/docs/tutorials/implement-a-magazine-subscription-unsubscription-form/)

- Topics::list,Topics::detailsのエンドポイントのレスポンスに、コンテンツの「公開設定」の開始日付、終了日付の情報を含めるパラメータが追加されました。

- 位置情報でソートした際に、指定した位置からの距離情報が追加でレスポンスされるようになりました。 
  また、距離情報をもとにしたフィルタがかけられるようになりました。  
  - [位置情報による並び替え](/ja/docs/reference/order-by-location/)

- グループ化された拡張項目をグループ化されたJSON形式のまま Topics::update, Topics::insertで更新できるようになりました。

- コンテンツに`contents_type_list`、`contents_type_2`、 `contents_type_3` でフィルタがかけられるようになりました。  
  これにより、第2、第3カテゴリに対する絞り込みが可能になります。

- MagazineSubscriber::listのリクエストパラメータに`search_mail_address`が追加されました。  
  これにより、メールアドレス登録された購読者、メンバーID登録された購読者、どちらもメールアドレスで検索できるようになります。

- Member::bulk_upsert、InquiryMessage::bulk_upsertのエンドポイントに`_async`のパラメータが追加されました。

- APIに最大同時接続数の制限が追加されます。制限を超えると、429エラーが返ります。
  - キャッシュしていないAPIアクセス：ホスト名毎に同時接続数:200 (仮にAPIレスポンスに300msかかるエンドポイントに同時接続数:200で1時間リクエストが続くと240万リクエストとなりますので、ほとんどのお客様は制限にかかることはありません)
  - キャッシュしているAPIアクセス：同時接続数:制限なし  

### その他
- [環境設定]->[利用状況]の日別状況をCSVダウンロードできるようになりました。
  - [利用状況 - 日別利用量](/ja/docs/management/usage/#日別利用量の項目説明)

- [環境設定]->[サイト管理]のメンバー登録ドメイン許可リスト、メンバー登録ドメイン拒否リストに`#コメント`の形式でメモを追加できるようになりました。 
設定例：`diverta.co.jp #ディバータ`

- 管理画面プラグイン(Vue)の「Props」セクションに 定数とメンバー情報の一部を渡せるようになりました。  
  - [Vue.jsプラグインで利用可能なスロット一覧](/ja/docs/reference/management-plugin-slot/#vuejsプラグインで利用可能なスロット一覧)

- サブサイトにSSOでログインする機能が追加されました。
  - [サイト一覧](/ja/docs/management/site-list/#項目説明)

- {api}のSmartyプラグインにDELETEのメソッドが許可されました。
  - [Smartyプラグイン - api](/ja/docs/reference/smarty-plugin/#api)

## UI変更
- コンテンツ編集画面のデザインを更新しました。

## バグ修正
- 項目の繰り返しを利用した場合に、マスタ形式の親IDの設定がうまく動かない不具合を修正しました。
- 承認ワークフローでコンテンツの申請をした場合に、APIリクエスト制限の設定が外れてしまう不具合を修正しました。
- ECOrder::listのAPIで絞り込みが効かない項目があった不具合を修正しました。

その他、細かな改修や内部処理の修正などは、掲載しない場合もございますのでご了承ください。  
また、バグの修正は正式版反映日を待たずに、先行して反映されている場合がございます。

## 関連ドキュメント
- [コンテンツアップロード/ダウンロード](/ja/docs/management/content-structure-topics-csv/)
- [カスタムメンバーフィルター](/ja/docs/management/custom-member-filter/)
- [キーワード検索用文字列を用意する](/ja/docs/tutorials/how-to-implement-cutom-body-search/)
- [コンテンツ定義で利用できる項目設定一覧](/ja/docs/reference/list-of-extra-column-available-on-content/)
- [位置情報による並び替え](/ja/docs/reference/order-by-location/)
- [2023.07.14 リリースノート](/ja/docs/update/release-note-2023-07-14/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
