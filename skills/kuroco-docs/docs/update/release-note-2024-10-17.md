---
title: 2024.10.17 リリースノート
description: 2024年10月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2024年10月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### コンテンツ管理
- 地図の項目にデフォルトの設定ができるようになりました。
  - [コンテンツ定義で利用できる項目設定一覧 - 地図](/ja/docs/reference/list-of-extra-column-available-on-content/#地図)

- タグのCSVアップロードで副言語の更新ができるようになりました。

- 日付フォーマットに、Placeholderとデフォルト値が設定できるようになりました。
  - [コンテンツ定義で利用できる項目設定一覧 - 日付フォーマット](/ja/docs/reference/list-of-extra-column-available-on-content/#日付フォーマット)

- 管理画面プラグインのコピー機能が追加されました。
  - [管理画面プラグイン](/ja/docs/management/management-plugin/#項目説明-1)

- レコードの物理削除ができる機能が追加されました。

- お気に入りのaction_typeにラベルを設定できるようになりました。
  - [アクション種別一覧](/ja/docs/management/comment-list/#アクション種別一覧)

- コンテンツ保存時の改行コードをLFに変更する機能が追加されました。
  - [サイト管理](/ja/docs/management/site-settings/#共通)

- WYSIWYGに上付き・下付きのアイコンを追加するオプションが追加されました。
  - [コンテンツ定義で利用できる項目設定一覧 - WYSIWYG](/ja/docs/reference/list-of-extra-column-available-on-content/#項目設定---カスタムテンプレート-6)

- WYSIWYG項目で`<a>`タグ内の`<br>`タグが動作するように調整しました。

### メンバー管理
- グループ一覧画面でグループの有効・無効ができるようになりました。
  - [グループ一覧](/ja/docs/management/group/#一括処理ボタン)

### API
- 以下のエンドポイントが追加されました。
  - Approvalflow::details
  - Approvalflow::insert
  - Approvalflow::update
  - Approvalflow::update_flow_settings
  - Approvalflow::delete
  
- Topics::listのエンドポイントで、open_end_ymdhi, open_sta_ymdhi によるフィルタが可能になりました。

- 以下のエンドポイントでuse_recaptchaのパラメータが利用できるようになりました。
  - API::request_api_post
  - Favorite::insert
  - Login::login_challenge
  - Member::invite
  - Member::insert
  - MemberCustomSearch::identify
  - MemberProvisional::insert
  - Topics::increment

- 空のコンテンツのデフォルト値を統一しました。これによりいくつかの項目のデフォルト値が変更されています。  
  - カウンターのデフォルト値が`0`から`null`になりました。

<!--リンクのデフォルト値が`{}`から`""`になりました。-->

- Topics::listのエンドポイントに、category_grouping_type, category_grouping_type_use_slugのパラメータが追加されました。  
  これにより、groupBy:categoryを指定したレスポンスで、最上位のラップをArrayではなくObjectに変更できるようになりました。

- Filterクエリで、タグが設定されていないという条件の指定ができるようになりました。
  - [関連しているデータを条件にしたfilter機能](/ja/docs/reference/r-filter/#topicslistのapiでタグが設定されていないコンテンツを取得)

- 関連しているデータを条件にしたfilterにコンテンツの拡張項目が利用できるようになりました。
  - [関連しているデータを条件にしたfilter機能](/ja/docs/reference/r-filter/#taglistのapiでtopics_group_id12ext_1valcheckbox1-のコンテンツに紐付くタグを取得)

- 画像の有無を条件にしたfilter機能が追加されました。
  - [検索機能の使い方 - :File()検索](/ja/docs/reference/filter-query/#file検索)

- Master::update、Master::deleteのエンドポイントが副言語のマスタ更新に対応しました。

- [CookieでPartitionedを利用する](/ja/docs/management/management-screen/#管理画面の項目説明)のデフォルト設定が"有効"になりました。  
  既存サイトへの影響はなく、新規追加したサイトが対象です。

- 副言語を検索のターゲットにするパラメータが追加されました。
  - [検索機能の使い方](/ja/docs/reference/filter-query/#その他のパラメータについて)

### カスタム処理
- コンテンツの表示（管理画面）のトリガーで`default_columns`が設定できるようになりました。

- `read_file`のSmartyプラグインで/files/topics/ディレクトリのファイルも読めるようになりました。

### その他
ファイルマネージャーがwebp画像のサムネイル表示に対応しました。

## UI変更
- APIの前処理・後処理の設定画面で20件以上のカスタム処理があった場合に全件表示されるようになりました。

- タグの追加権限が無いユーザーは、コンテンツ編集画面の"タグを追加する"が非表示になりました。

- 利用状況にコストチャートが追加され、費用をグラフで確認できるようになりました。

- 公開設定->公開日指定の時間のデフォルトを00:00に変更しました。

## その他
パフォーマンスの向上と安定性を確保するため、インフラの構成を以下のように変更いたしました。

- PHPの実行環境が、Apache2.4 preforkからより高速なNGINX PHP-FPMに変更されました。
- PostgreSQL12からPostgreSQL16にアップデートされました。

## バグ修正
- エンドポイントの設定画面で、一度 Topics::list を選択した後に、Topics::draft_details に変更すると、topics_group_id が設定できない不具合を修正しました。
- 真偽値をCSVでアップロードする際に` true`や`true `のように空白があると正しい値で更新できない不具合を修正しました。
- Topics::increment のAPIでカウンターの更新をすると、カウンターを用いた並び順が更新さない不具合を修正しました。
- フォームの項目設定をCSVダウンロードすると注釈の項目が無く、そのままアップロードすると設定が消える不具合を修正しました。
- 繰り返し設定された画像(KurocoFilesにアップロード)の並び順をAPIで変更した場合に意図した並びにならない不具合を修正しました。
- InquiryMessage::update で、ファイル(KurocoFilesにアップロード)項目に空オブジェクト `{}` を指定してPOSTすると、エラーが発生する不具合を修正しました。
- USリージョンでデプロイが反映されない不具合を修正しました。
- コンテンツ一覧の詳細検索で関連項目を元に検索する場合に、関連項目名の表示が一部切れている不具合を修正しました。
- 管理画面プラグイン経由でのAPIログイン(Login::login_challenge + login_method=api_key/signature) が動作しない不具合を修正しました。
- 簡易版管理画面で表示が崩れる不具合を修正しました。

その他、細かな改修や内部処理の修正などは、掲載しない場合もございますのでご了承ください。  
また、バグの修正は正式版反映日を待たずに、先行して反映されている場合がございます。

## 関連ドキュメント
- [管理画面プラグイン](/ja/docs/management/management-plugin/)
- [グループ](/ja/docs/management/group/)
- [サイト管理](/ja/docs/management/site-settings/)
- [コンテンツ定義で利用できる項目設定一覧](/ja/docs/reference/list-of-extra-column-available-on-content/)
- [関連しているデータを条件にしたfilter機能](/ja/docs/reference/r-filter/)
- [Filter検索のパラメータ](/ja/docs/reference/filter-query/)
- [2024.07.16 リリースノート](/ja/docs/update/release-note-2024-07-16/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
