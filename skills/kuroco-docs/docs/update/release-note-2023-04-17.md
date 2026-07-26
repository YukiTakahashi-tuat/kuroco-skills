---
title: 2023.04.17 リリースノート
description: 2023年4月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2023年4月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### コンテンツ管理
- コンテンツ一覧ページでコンテンツに設定した画像をサムネイル表示できるようになりました。

- コンテンツカテゴリにSlug指定ができるようになりました。
  - [コンテンツカテゴリ](/ja/docs/management/content-structure-topics-category/#項目説明-1)

- コンテンツの管理画面上の詳細検索に日付・更新日時・新規登録日時・Slugが利用できるようになりました。

### フォーム

- フォームの回答受信時にメンバー登録をする機能が追加されました。
  - [フォームの回答を送付したユーザー向けに配信メッセージを送付する](/ja/docs/tutorials/sending-notification-messages-to-users-who-submitted-form-responses/)

### API
- Magazine::listのAPIに結果を絞り込むためのパラメータが追加されました。

- タグの並び順をカテゴリ別に並び替えるパラメータが追加されました。

### EC
- 売り上げランキングの集計期間が変更できるようになりました。 
  - [売上ランキング](/ja/docs/management/ec-sale-ranking/#売上ランキングの項目説明)
 
### ファイルマネージャー
- ファイルマネージャーでクレジットやディスクリプション（文字列）を保持できるようになりました。
  - [ファイルにcreditとdescriptionのmeta情報を追加する](/ja/docs/tutorials/file-credit-and-description-information/)

- ファイルマネージャーで、heic, heif形式のファイルが利用できるようになりました。
  - [ファイルマネージャーで利用できるファイルの種類を教えてください](/ja/docs/faq/what-file-formats-does-the-file-manager-support/)

### その他
- {api}のプラグインで外部APIからのレスポンスをjson形式で格納できるようになりました。
  - [Smartyプラグイン](/ja/docs/reference/smarty-plugin/#api)

- {api}のプラグインにtimeoutのパラメータができるようになりました。
  - [Smartyプラグイン](/ja/docs/reference/smarty-plugin/#api)

- NuxtAuthのサンプルサイトにプレビュー機能を実装しました。

## 管理画面のUI/UX改善
- コンテンツ拡張「関連情報選択」利用時の表示が変更されました。

- エンドポイントの前処理・後処理に設定中のカスタム処理の数が表示されるようになりました。
  - [API](/ja/docs/management/api-list/#%E3%82%A8%E3%83%B3%E3%83%89%E3%83%9D%E3%82%A4%E3%83%B3%E3%83%88%E4%B8%80%E8%A6%A7)

- [独自ドメイン/TLS証明書]の場所がKurocoFrontから環境設定に移動しました。
- サイドメニューの開閉ができるようになりました。

## バグ修正
- 地図の検索ができない不具合を修正しました。
- Member::updateのAPIでメンバー情報を更新すると対象メンバーの購読者登録が消えてしまう不具合を修正しました。
- 親子関係を持つタグカテゴリーへのパラメータ指定が正常に動作しない不具合を修正しました。
- ダッシュボードのウィジェットがスーパーユーザーでしか編集できない不具合を修正しました。
- マスタの編集制限を設定できない不具合を修正しました。
- 途中保存の記事を消去した後、存在しないページへ遷移する不具合を修正しました。
- WYSIWYGを利用したコンテンツで、特定の条件でワークフローを利用するとコンテンツの一部が消えてしまう不具合を修正しました。

その他、細かな改修や内部処理の修正などは、掲載しない場合もございますのでご了承ください。  
また、バグの修正は正式版反映日を待たずに、先行して反映されている場合がございます。

## 関連ドキュメント
- [コンテンツカテゴリ](/ja/docs/management/content-structure-topics-category/)
- [売上ランキング](/ja/docs/management/ec-sale-ranking/)
- [ファイルにcreditとdescriptionのmeta情報を追加する](/ja/docs/tutorials/file-credit-and-description-information/)
- [Smartyプラグイン](/ja/docs/reference/smarty-plugin/)
- [2023.01.17 リリースノート](/ja/docs/update/release-note-2023-01-17/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
