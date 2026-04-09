---
title: Kuroco リリースロードマップ
description: Kuroco リリースロードマップ
---

現在、Kurocoは管理画面のUI/UXの改善、外部連携機能を中心に開発を行っております。

<div className="roadmap">

<div className="roadmap__year">2026年</div>

## <span>4月</span> 次回のリリース予定<br/>(4月13日 10時-13時)
<!-- <br/>(7月24日 10時-13時) -->

## 新機能
### AI
- [Kuroco Skills for Claude Code](/ja/docs/tutorials/kuroco-skills-overview/)が利用可能になります。管理画面APIを利用してClaude CodeからKurocoを直接操作できるスキルパッケージで、コンテンツ管理、API設定、バッチ処理、デプロイ自動化などが可能です。
- [コンテンツ更新後にAIによる後処理設定]が利用可能になります。コンテンツの作成・更新時に翻訳などの任意の処理をAIに自動実行させられます。
- Admin CLI（`kuroco-admin`）と Client CLI（`kuroco-client`）が利用可能になります。ターミナルから Kuroco API を操作するための CLI ツールで、自動化や AI エージェント連携を目的として設計されています。

### API
- [管理画面API（admin_api）](/ja/docs/reference/kuroco-skills-detail/)が利用可能になります。コンテンツ作成、メンバー管理、API設定など、管理画面の操作をAPI経由で実行できます。
- [管理画面のllms.txt]が利用可能になります。AIアシスタント向けに最適化された形式でAPIドキュメントを取得できます。
- [Email API]が利用可能になります。APIエンドポイント経由でメール送信が可能です。
- [LINE API]が利用可能になります。APIエンドポイント経由でLINEメッセージの送信が可能です。
- [Slack API]が利用可能になります。APIエンドポイント経由でSlackメッセージの送信が可能です。
- Topics::listおよびTopics::detailsのエンドポイントに`langs_open_flg`パラメータが追加されます。有効にすると、各コンテンツに全設定言語の公開状態を示す`langs_open_flg`オブジェクト（例: `{"en":1,"ja":0}`）が含まれるようになり、言語ごとに個別のAPIリクエストを行わずに言語切替の表示が可能になります。
- Files::temp_upload_url のエンドポイントが追加されます。

### 外部連携
- Amazon S3の設定画面に「CORS自動更新」の設定が追加されます。無効にすると、KurocoによるS3のCORS設定の自動更新を停止し、CORS設定をAWS側で管理できます。

### コンテンツ管理
- ファイルマネージャーに「ZIPダウンロード」機能が追加されます。2つ以上のファイルを選択すると、1つのZIPファイルとしてまとめてダウンロードできます。ダウンロードの合計サイズは500MBまでに制限されています。
### フォーム
- 日付フォーマットで「時間(hh:mm)も設定する」を有効にした場合、hh:mmの情報もメッセージひな形にアサインされるようになります。

### タグ
- タグ一覧のCSVダウンロード時、表示された順番でタグ一覧を出力されるようになります。

### コンテンツ
- WYSIWYGの入力制限に「全てのタグを許可する」オプションが追加されます。有効にすると`<script>`タグや`<iframe>`タグを含む全てのタグが利用可能になります。
- HTMLおよびWYSIWYG項目でSVGタグを安全に利用できる定数`USE_SAFE_SVG_TAGS`が追加されます。
- CKEditor 5のツールバーに取り消し線（Strikethrough）ボタンが追加されます。コンテンツ定義の`wysiwyg_options`に`strikethrough::1`を設定すると、ツールバーのunderlineの後にstrikethroughボタンが表示されます。

### カスタム処理
- モジュールがコンテンツのトリガーに対して、トリガー対象として「すべてのコンテンツ定義」を設定できるようになります。

## 仕様変更
- Member::updateのエンドポイントで`check_current_pwd`のパラメータを有効にした場合、メールアドレスの変更に対しても`current_password`を検証するようになります。
- Member::updateのエンドポイントで`check_current_pwd`のパラメータを有効にした場合、`current_password`に関するエラーのキーが`login_pwd`になっていたので、`current_password`に修正します。
- 無料利用ユーザー（決済情報未登録のユーザー）に対して、バッチ処理（1時間あたり約100件）とAPI送信（1時間あたり約1,000件）の制限が適用されます。
  :::info
  お知らせ -> [無料利用ユーザーのバッチ処理・API送信に制限をかけます](/ja/docs/information/2026-01-27/)
  :::
- 「承認の反映日時」を指定して、バッチによりコンテンツが更新された場合の更新者を、メンバーID=1ではなく承認を実施したメンバーのIDで記録するようにします。
- Email二要素認証において、バックエンドの問題によりEmail/SMSが送信できなかった場合、デフォルトでログイン失敗となるようになります。従来の動作（コード要求なしでログインを許可）を維持したい場合は、定数`REJECT_MFA_LOGIN_IF_SEND_FAILED`を`0`に設定してください。
  :::info
  お知らせ -> [メールが送信できない場合のEmail二要素認証の動作変更について](/ja/docs/information/2026-02-24/)
  :::

<!-- 年を跨ぐ場合 -->
<!--<div className="roadmap__year">2026年</div>-->

## <span>7月</span> 次回以降のリリース予定

次回以降のリリース予定については、詳細が決まり次第公開いたします。

</div>
