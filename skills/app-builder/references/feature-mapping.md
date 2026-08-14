# 機能→Kuroco機能マッピング詳細

アプリの要件をKurocoの標準機能に対応付けるためのリファレンス。
**原則: カスタム実装を検討する前に、この表でKuroco標準機能に対応付けられないか確認する。**

## 対応表（詳細）

| アプリの機能 | Kurocoの機能 | 作成・設定するもの | 実装の参照先 |
|-------------|-------------|------------------|-------------|
| データの一覧・詳細（記事、商品、レシピ等） | コンテンツ定義（TopicsGroup）+ Topics API | コンテンツ定義（拡張項目）、`Topics::list` / `Topics::details` エンドポイント | `/kuroco-content-structure-creation`, `/kuroco-api-content` |
| 分類・絞り込み（カテゴリ） | カテゴリ（TopicsCategory） | コンテンツ定義内のカテゴリ設定、`filter` クエリ（`contents_type`） | `/kuroco-api-content`（フィルタークエリ） |
| 横断的なラベル付け | タグ | タグ設定、`filter` クエリ | 同上 |
| 選択肢マスタ（都道府県・ブランド等） | テーブルデータ（CSVテーブル） | CSVテーブル + コンテンツ定義の `csvtable` / `csvtable_checkbox` フィールド | `/kuroco-content-structure-creation` |
| コンテンツ間の参照（関連記事・著者） | リレーション | `relation` フィールド（module: topics / member） | 同上 |
| ログイン・ログアウト | 認証（Cookie or DynamicToken） | Authentication カテゴリのエンドポイント（`login_challenge`, `token`, `logout`, `profile`） | `/kuroco-api-content`（認証方式）, `/kuroco-frontend-integration`（実装） |
| 会員登録・マイページ | メンバー + メンバーグループ | `Member::insert` / `update` エンドポイント、拡張項目（会員属性） | 同上 |
| 会員限定コンテンツ | 閲覧制限（グループ制限） | コンテンツ定義・エンドポイントの閲覧制限設定 | `/kuroco-api-content`（閲覧制限の優先順序） |
| お気に入り・ブックマーク | Favorite | `Favorite::insert` / `Favorite::delete` / `Favorite::list` エンドポイント。人気順は Topics::list の `get_last_favorite_ymdhi` | `/kuroco-docs`（`favourites-feature` 等をGrep） |
| コメント | Comment（Activity） | Activity有効化 + `Comment::insert` / `Comment::list` エンドポイント | `/kuroco-docs`（`integrate-activity-comment`） |
| 問い合わせ・応募フォーム | フォーム（InquiryForm） | フォーム定義（項目・自動返信）+ `InquiryMessage::send` エンドポイント | `/kuroco-docs`（`setting-up-inquiry-forms`） |
| キーワード検索 | Topics検索 | `Topics::list` の `topics_keyword`。ベクトル検索は `vector_query` | `/kuroco-api-content` |
| ランキング・並び替え | ソート | `order_query` パラメータ（例: `ymd=DESC`） | 同上 |
| 予約公開・公開期間 | 公開日時設定 | Topicsの公開設定（追加実装不要） | — |
| 多言語 | 多言語機能 | 言語設定 + `_lang` / `langs_open_flg` | `/kuroco-docs`（`building-a-multi-language-site`） |
| 通知（Slack・メール） | Webhook / トリガー / バッチ | トリガー設定 | `/kuroco-server-processing` |
| 決済・EC | EC機能（Stripe / Paygent） | EC設定一式 | `/kuroco-docs`（`subscription-billing-with-stripe`, `ec-*`） |
| 画像・ファイル添付 | 画像/ファイルフィールド + KurocoFiles | `image` / `file` フィールド | `/kuroco-content-structure-creation` |
| 他システムとのデータ連携 | 直接呼び出し／プロキシ（`{api}`プラグイン）／取り込み（バッチ・スパイダー・Webhook） | 連携先ごとに異なる。判断基準はSKILL.md 0-4、深掘りは`/kuroco-external-integration-design`を参照 | `/kuroco-server-processing` |

## ヒアリング項目

フェーズ0で確認する質問。`AskUserQuestion` が使える環境では選択式にする。

1. **アプリの種類**: ブログ・メディア / コーポレート / 会員制サイト / 一覧+詳細型アプリ（レシピ・ポートフォリオ・イベント等）/ EC / その他
2. **画面一覧**: トップ / 一覧 / 詳細 / 検索結果 / ログイン・会員登録 / マイページ / フォーム / その他
3. **コンテンツの種類**: 何を何種類扱うか（例: 記事とお知らせ、商品とブランド）
4. **会員機能の有無**: 不要 / 閲覧のみ会員限定 / 投稿・お気に入り等の会員アクション
5. **フレームワーク**: 指定がなければアプリの種類で選ぶ — シンプルなSPA（SEO不要）は Vite + Vue 3、SEOが必要なコンテンツサイトは Nuxt 3（SSG）、Reactなら Vite + React / Next.js
6. **公開方法**: KurocoFrontへデプロイ / ローカル確認まで / 既存ホスティング
7. **他システムとの連携予定**: 連携先とデータの向き（取得のみ／送信のみ／双方向）。連携がある場合はパターン（直接呼び出し／プロキシ／取り込み）をSKILL.md 0-4で決める

## 設計成果物テンプレート

フェーズ0の最後にこの形式でまとめ、ユーザーの合意を得る:

```markdown
## 画面一覧
| 画面 | パス | 使用エンドポイント | 認証 |
|------|------|------------------|------|
| 記事一覧 | /articles | GET /rcms-api/{id}/articles | 不要 |
| 記事詳細 | /articles/[id] | GET /rcms-api/{id}/articles/{topics_id} | 不要 |
| ログイン | /login | POST /rcms-api/{id}/login | — |
| マイページ | /mypage | GET /rcms-api/{id}/profile, GET /rcms-api/{id}/favorites | 必要 |

## コンテンツ定義
| 定義名 | フィールド | 型 | 必須 |
|--------|-----------|-----|------|
| 記事 | サブタイトル | text | — |
| 記事 | メイン画像 | image | ✓ |
| 記事 | 本文 | wysiwyg | ✓ |
| 記事 | カテゴリ | select | ✓ |

## エンドポイント
| パス | モデル::オペレーション | 認証 | キャッシュ |
|------|----------------------|------|-----------|
| articles | Topics::list | なし | 86400 |
| articles/{id} | Topics::details | なし | 86400 |
| login | Authentication::login_challenge | — | なし |
| favorites | Favorite::list | 必要 | なし |
```

## アプリ類型別のプリセット

よくある依頼はこの構成から出発し、ヒアリングで差分を詰める:

### ブログ・メディア
- コンテンツ定義: 記事（画像 / 本文 / カテゴリ / タグ / 関連記事）
- エンドポイント: `list`（カテゴリ・タグfilter、キーワード検索付き）, `details`
- 画面: トップ（新着）、一覧（絞り込み）、詳細、検索

### コーポレートサイト
- コンテンツ定義: お知らせ、実績、（固定ページはフロント側 or ページ用定義）
- エンドポイント: `list` / `details` ×定義数、`InquiryMessage::send`（問い合わせ）
- 画面: トップ、お知らせ一覧・詳細、会社概要（静的）、問い合わせフォーム

### 会員制・アクション付きアプリ（レシピ・イベント等）
- コンテンツ定義: メインコンテンツ（+マスタ用テーブルデータ）
- メンバー: 会員グループ、認証（フロントとAPIを同一親ドメインに揃えられるならCookie、クロスドメインSPAは動的アクセストークン。判断基準は `/kuroco-frontend-integration` のサードパーティCookie問題を参照）
- エンドポイント: `list` / `details`, `login` / `logout` / `profile`, `Member::insert`, `Favorite::*`, （必要なら）`Comment::*`
- 画面: 一覧・詳細、ログイン・会員登録、マイページ（お気に入り一覧）
