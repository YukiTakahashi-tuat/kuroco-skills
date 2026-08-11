# Kurocoドキュメント: リファレンス / MCP・AI

収録ページ一覧。目的のページは Grep でタイトルまたは slug を検索し、該当行から Read してください。

## 収録ページ

- Kuroco Skills リファレンス（`kuroco-skills-detail`）
- MCP クライアント設定リファレンス（`mcp-client-configuration`）
- 認証ヘッダーによる MCP クライアント設定リファレンス（`mcp-client-configuration-authentication-header`）
- MCP サーバ リファレンス（`mcp-server`）
- OAuth Authorization ServerのOpenID Connect対応（`oauth-authorization-server-openid-connect`）


---

# Kuroco Skills リファレンス

> 元ページ: `reference/kuroco-skills-detail` ｜ 公式ページ: https://kuroco.app/ja/docs/reference/kuroco-skills-detail/
> 概要: Kuroco Skills に含まれる 5 つのスキルそれぞれの機能、対応するキーワード、提供される情報について詳しく説明します。

このページでは、[Kuroco Skills](/ja/docs/tutorials/kuroco-skills-overview/) に含まれる 5 つのスキルについて詳しく説明します。

## kuroco-docs - ドキュメント検索

Kuroco 公式ドキュメントの検索・参照を支援するスキルです。

### 機能

- プラグインに同梱された公式ドキュメントの横断検索
- 目的別クイックリファレンス（API、認証、フロントエンド、コンテンツ管理など）

### 使用例

```
「Kuroco のエンドポイント設定方法を知りたい」
「ログイン API の仕様を調べたい」
「フィルタークエリの書き方を教えて」
```

### 同梱ドキュメントの構成

| ディレクトリ | 内容 |
|-------------|------|
| `tutorials/` | 機能の使い方、実装手順、サンプルコード |
| `reference/` | API 設定項目、Smarty プラグイン、フィルタークエリ |
| `management/` | 管理画面の各機能の詳細説明 |
| `faq/` | よくある質問と回答 |
| `about/` | Kuroco の概要、料金プラン、制限事項、用語集 |
| `troubleshooting/` | エラー解決、問題診断ガイド |
| `information/` | お知らせ、リリース情報 |
| `update/` | アップデート情報 |

---

## kuroco-api-content - API 連携 & コンテンツ管理

Kuroco API の設計・実装およびコンテンツ管理（CRUD 操作）に関するベストプラクティスを提供するスキルです。
旧 `kuroco-api-integration` と `kuroco-content-management` を統合したスキルです。

### 機能

**API 連携:**
- エンドポイント設計パターン（URL 構造、主要モデル、オペレーション）
- 3 つの認証方式（Cookie 認証 / トークン認証 / StaticToken 認証）
- CORS 設定、キャッシュ戦略、流量制限
- エラーハンドリングパターン

**コンテンツ管理:**
- コンテンツ構造（Topics / TopicsGroup / TopicsCategory）
- 拡張項目（カスタムフィールド）の設定・利用方法
- Topics API のオペレーション（list / details / insert / update / delete / bulk_upsert）
- フィルタークエリの構文と使い方
- ファイルアップロード、CSV インポート/エクスポート

### 使用例

```
「Kuroco の API でログインを実装したい」
「トークン認証の使い方を教えて」
「CORS のエラーが出る。設定方法は？」
「Kuroco でコンテンツ定義を作りたい」
「記事の一覧を API で取得したい」
「フィルターで特定カテゴリの記事だけ取得したい」
```

### 対応するキーワード

`Kuroco API` `エンドポイント設定` `認証` `CORS` `Cookie認証` `トークン認証` `StaticToken` `JWT` `流量制限` `credentials include` `401エラー` `403エラー` `429エラー` `pageInfo` `ページネーション` `コンテンツ定義` `Topics` `カテゴリ` `WYSIWYG` `ファイルアップロード` `CSVインポート` `ext_col` `filter` `order_by` `bulk_upsert` `topics_flg` `拡張項目`

### 主な認証方式の比較

| 認証方式 | 推奨ユースケース | 特徴 |
|---------|----------------|------|
| Cookie 認証 | Web アプリ | セッションベース。`credentials: 'include'` が必須 |
| トークン認証 | モバイルアプリ | JWT ベース。ヘッダーにトークンを付与 |
| StaticToken 認証 | サーバー間通信 | 固定トークン。管理画面で設定 |

### フィルタークエリの基本構文

| 演算子 | 例 |
|--------|-----|
| `=`, `!=` | `filter=category_id = 1` |
| `>`, `>=`, `<`, `<=` | `filter=ymd >= '2024-01-01'` |
| `contains` | `filter=subject contains 'キーワード'` |
| `in`, `not_in` | `filter=category_id in [1, 2, 3]` |

---

## kuroco-frontend-integration - フロントエンド統合 & AI 自動デプロイ

Kuroco と Nuxt.js / Next.js の統合パターンおよび AI 自動デプロイワークフローを提供するスキルです。
旧 `kuroco-ai-deployment` の機能を統合しています。

実践的なチュートリアルは [Kuroco サンプルサイトチュートリアル](https://kuroco.app/ja/docs/tutorials/kuroco-sample-site/) を参照してください。

### 機能

**フロントエンド統合:**
- Nuxt 3 / Nuxt 2 / Next.js（App Router / Pages Router）の統合パターン
- 環境変数設定、プロジェクト構成例
- 認証実装（ログイン / ログアウト / ログイン状態確認 / 会員登録）
- SSG / SSR 設定
- KurocoPages との連携
- サードパーティ Cookie 問題への対応

**AI 自動デプロイ:**
- デプロイワークフロー（サイト登録 → ビルド → アップロード → デプロイ）
- 署名付き URL を使った一時ファイルアップロード
- プレビューデプロイ / 本番デプロイ
- フレームワーク自動検出（Nuxt / Next.js / Vite）

### 使用例

```
「Nuxt3 で Kuroco のコンテンツを表示したい」
「Next.js で Kuroco の認証を実装したい」
「SSG で静的サイトを生成したい」
「Safari でログインできない（Cookie の問題）」
「Kuroco のサイトを自動デプロイしたい」
「プレビュー環境にデプロイして確認したい」
```

### 対応するキーワード

`Nuxt3` `Next.js` `App Router` `SSG` `SSR` `useAsyncData` `$fetch` `composable` `useAuth` `KurocoPages` `credentials include` `サードパーティCookie` `AI自動デプロイ` `add_site` `temp-upload` `presigned URL` `kuroco_front/deploy` `artifact_url` `stage_url` `CI/CD`

### フレームワーク別の推奨

| フレームワーク | 推奨ユースケース |
|--------------|----------------|
| Nuxt.js 3.x | 新規 Vue プロジェクト（推奨） |
| Nuxt.js 2.x | 既存 Vue プロジェクト |
| Next.js 13+（App Router） | 新規 React プロジェクト |
| Next.js（Pages Router） | 既存 React プロジェクト |

### デプロイワークフロー

```
1. サイト登録       → admin_api (add_site)
2. フロントビルド   → npm run build / nuxt generate
3. アップロード     → 署名付き URL → S3
4. デプロイ実行     → admin_api (KurocoFront deploy)
5. 完了            → stage_url（プレビュー） or production_url
```

---

## kuroco-server-processing - Smarty プラグイン & バッチ処理

Kuroco の Smarty テンプレートの完全リファレンスおよびバッチ処理・Webhook・トリガーを使った自動化パターンを提供するスキルです。
旧 `kuroco-smarty-plugins` と `kuroco-webhook-processing` を統合したスキルです。

### 機能

**Smarty プラグインリファレンス:**
- 206 個のプラグインの完全なリファレンス
- カテゴリ別索引（API / 文字列 / 配列 / フォーム / 認証 / 外部連携 / ファイル / Vue.js）
- Smarty 基本構文（変数代入、ループ、条件分岐、修飾子）
- セキュリティ設定（IF_FUNCS / MODIFIER_FUNCS）

**バッチ処理 & Webhook:**
- バッチ処理の設定方法と実行頻度
- 内部 API 呼び出し（`api_internal`）
- 外部 API 呼び出し（`api_request`）
- トリガー処理（コンテンツ更新時 / フォーム送信時）
- 外部サービス連携（Slack / メール / GitHub Actions）

### 使用例

```
「Smarty で記事一覧を取得して表示したい」
「sendmail プラグインの使い方を教えて」
「Smarty で JSON をパースする方法は？」
「バッチ処理で毎日 CSV を生成したい」
「コンテンツ更新時に Slack に通知を送りたい」
「GitHub Actions でデプロイをトリガーしたい」
```

### 対応するキーワード

`Smartyプラグイン` `Smarty関数` `Smarty修飾子` `assign` `foreach` `escape` `date_format` `api_internal` `sendmail` `slack_post_message` `ai_completion` `write_file` `バッチ処理` `Webhook` `定期実行` `cron` `Slack通知` `GitHub Actions` `api_request` `トリガー` `カスタム処理`

### カテゴリ別リファレンス

| カテゴリ | 主なプラグイン |
|---------|---------------|
| API・データ取得 | `api_internal`, `assign_topics_list`, `assign_tag_list` |
| 文字列処理 | `escape`, `truncate`, `date_format`, `translate` |
| 配列操作 | `count`, `in_array`, `implode`, `explode` |
| フォーム・UI | `fileupload`, `inquiry_input`, `pager` |
| 認証・権限 | `rcms_auth`, `login`, `logout` |
| 外部連携 | `sendmail`, `slack_post_message`, `ai_completion` |
| ファイル操作 | `write_file`, `put_file`, `read_file` |
| Vue.js 連携 | `rcms_vue_component`, `head_include` |

### バッチ処理の実行頻度

| 頻度 | 用途 |
|------|------|
| 15 分毎 | 頻繁な同期が必要な場合 |
| 30 分毎 | 準リアルタイム処理 |
| 1 時間毎 | 定期的な集計・更新 |
| 毎日（指定時刻） | 日次レポート、バックアップ |

---

## kuroco-admin-api - 管理 API 操作

Kuroco の管理 API（admin_api）を CLI（`kuroco-admin`）で操作するスキルです。
Bash ツールからコマンド一発で API 実行・探索・スキーマ取得が可能です。

### 機能

- admin_api の 5 つのメタアクション（`whoami` / `discover` / `schema` / `advise` / execute）
- `kuroco-admin login` によるセッション Cookie 認証（`~/.kuroco-admin/cookies.txt`、mode `0o600`）
- API 探索（`discover` アクション / `advise` アクション）
- CLI 経由の API 実行（`--columns` でレスポンスカラム選択可能）

### 使用例

```
「管理 API でコンテンツを作成して」
「このサイトのコンテンツ定義一覧を確認したい」
「管理 API でメンバー情報を取得したい」
「ターミナルから API 操作を実行したい」
```

### 対応するキーワード

`admin_api` `管理API` `kuroco-admin` `admin CLI` `管理API CLI` `discover` `advise` `Topics作成` `Member登録`

### 前提条件

- [Bun](https://bun.sh/) ランタイムがインストール済みであること
- `kuroco-admin` CLI がビルド済みまたは PATH に追加済みであること
- `kuroco-admin login --url <管理画面URL>` でログイン済み、または `KUROCO_ADMIN_URL` / `KUROCO_ADMIN_COOKIE` 環境変数が設定済みであること

### admin_api のリクエスト構造

ゲートウェイはトップレベルの `action` パラメータでメタエンドポイントを選択します。`action` を省略すると、リクエストは module/controller（またはサービス）の実行に振り分けられます。コントローラ側の `MODE=INSERT/UPDATE/DELETE` は `action` とは無関係に併存します。

| `action` | メソッド | 説明 | 用途 |
|----------|---------|------|------|
| `whoami` | GET | セッション情報の取得（`member_id`、`name1`、`name2`、`group_ids`、`expiresAt`） | 認証確認 |
| `discover` | GET | 利用可能な管理コントローラ・サービスの一覧 | API 構造の把握 |
| `schema` | GET | 特定コントローラ／サービスのリクエスト・レスポンススキーマ取得 | パラメータ仕様の確認（`MODE=<title>` で `oneOf` を絞り込み可能） |
| `zod_schema` | GET | 生の Zod スキーマ JavaScript を取得 | 外部のフロントエンド・管理ツールでスキーマを再利用 |
| `advise` | POST | 自然言語のリクエストから AI が API 呼び出しを推奨 | やりたいことを伝えると API 手順とパラメータを回答 |
| _(指定なし)_ | GET / POST | `module` + `controller`（書き込み時は `MODE` も）へディスパッチ | 実際の管理 API を実行 |

### セキュリティ上の注意事項

- Cookie 値を表示・ログ出力しない（`~/.kuroco-admin/cookies.txt` は mode `0o600` で保護）
- `--verbose` の出力をユーザーに見せない（HTTP ヘッダーに Cookie 値が含まれる）
- 変更操作（INSERT / UPDATE / DELETE）は実行前にユーザーに確認
- `--dry-run` を活用して書き込み前にリクエスト内容をプレビュー
- API レスポンスのファイル保存はユーザー同意が必要（個人情報を含む可能性）

---

## Admin MCP サーバ

CLI と同等の管理操作は、JSON-RPC 2.0 ベースの **MCP サーバ** として `/direct/rcms_api/admin_mcp/` からも提供されています。MCP 対応クライアントは、モジュールスコープ付き URL（例: `/direct/rcms_api/admin_mcp/x/all`）を登録するだけで利用でき、CLI のビルドは不要です。

認証方式、モジュールスコープ付き URL、ツール名の規則、Admin CLI との使い分けの詳細は [MCP サーバ リファレンス](/ja/docs/reference/mcp-server/#admin-mcp-サーバ) を参照してください。

:::caution どちらの経路も課金対象
Admin API（`/direct/rcms_api/admin_api/`）と Admin MCP（`/direct/rcms_api/admin_mcp/`）へのリクエストは、通常の API リクエストと同様に**リクエストごとの課金対象**です。
:::

---

## 関連ドキュメント

- [Kuroco Skills の使い方](/ja/docs/tutorials/kuroco-skills-overview/) - インストール方法と基本的な使い方
- [Kuroco Skills GitHub リポジトリ](https://github.com/diverta/kuroco-skills)


---

# MCP クライアント設定リファレンス

> 元ページ: `reference/mcp-client-configuration` ｜ 公式ページ: https://kuroco.app/ja/docs/reference/mcp-client-configuration/
> 概要: Kuroco の MCP エンドポイントを主要な MCP クライアントへ接続するための設定手順です。

このページでは、**OAuth 2.0** を使って MCP クライアントを Kuroco に接続する方法を説明します。

設定は次の 3 ステップで完了します。

1. [対応クライアント](#対応クライアント)の表で、使用するクライアントの対応状況を確認します。クライアント名のリンクから、そのクライアントの設定手順へ直接移動できます。
2. [Kuroco 側の設定](#kuroco-側の設定)を行います。ほとんどの場合、デフォルトの認可サーバーで CIMD を有効化するだけで済みます。
3. 各クライアントの設定手順に従って Kuroco に接続します。

リクエストヘッダー（`X-RCMS-API-ACCESS-TOKEN`）による認証にも対応していますが — [認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照してください — OAuth の利用を推奨します。

OAuth 接続を設定する前に、Kuroco 管理画面に表示される **発行元 (Issuer) URL** を確認します。Issuer URL は認可サーバーを識別する URL です。MCP クライアントに **Issuer URL** または **OAuth Issuer** の入力欄がある場合は、この URL を入力します。確認場所と URL の例は[発行元 (Issuer) URL を確認する](#発行元-issuer-url-を確認する)を参照してください。

## 対応クライアント

クライアント名のリンクから、各クライアントの設定手順へ移動できます。

### チャットベースのクライアント

| クライアント | OAuth サポート | CIMD | クライアントの手動登録 | ヘッダー認証 |
|--------|---------------|------|------------------------------|------------|
| [Jan](#jan) | ❌ | ❌ | ❌ | ✅ |
| [Claude（Web / Desktop / Mobile）](#claudeweb--desktop--mobile) | ✅ | ✅ | ✅ | ❌ |
| [ChatGPT（Developer mode）](#chatgpt-appsdeveloper-mode) | ✅ | ✅ | ✅ | ❌ |
| [Slackbot](#slackbot) | ✅ | ❌ | ✅ | ❌ |

### コーディングアシスタント

| クライアント | OAuth サポート | CIMD | クライアントの手動登録 | ヘッダー認証 |
|--------|---------------|------|------------------------------|------------|
| [Claude Code](#claude-code) | ✅ | ✅ | ✅ | ✅ |
| [Codex CLI](#codex-cli) | ✅ | ❌ | ✅ | ✅ |
| [Cursor](#cursor) | ✅ | ❌ | ✅ | ✅ |
| [GitHub Copilot Chat（VS Code）](#github-copilot-chatvs-code) | ✅ | ✅ | ✅ | ✅ |
| [GitHub Copilot coding agent](#github-copilot-coding-agent) | ❌ | ❌ | ❌ | ✅ |

### カスタム実装

| クライアント | OAuth サポート | CIMD | クライアントの手動登録 | ヘッダー認証 |
|--------|---------------|------|------------------------------|------------|
| [Python / TypeScript / その他のカスタム MCP クライアント](#python--typescript--その他) | ✅ | クライアントの実装に依存 | ✅ | ✅ |

**補足:**
- CIMD は IETF のドラフト仕様（`draft-ietf-oauth-client-id-metadata-document`）です。各クライアントでの対応は最近始まったばかりで変化し続けているため、本番環境で利用する前に各ベンダーの最新ドキュメントで再確認してください。
- 「クライアントの手動登録」とは、ユーザーが事前登録済みの `client_id`／`client_secret` を設定できることを指します。この選択肢がないクライアントは、CIMD または RFC 7591 DCR に対応した認可サーバーに対してのみ OAuth を利用できます。
- 「ヘッダー認証」とは、リクエストヘッダー（`X-RCMS-API-ACCESS-TOKEN`）にアクセストークンを設定して認証できることを指します。設定手順は [認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照してください。

## Kuroco の OAuth クライアント登録サポート

MCP クライアントが Kuroco に対して認可コードフローを開始するには、事前に `client_id`（コンフィデンシャルクライアントの場合は `client_secret` も）が必要です。Kuroco では、これを取得する方法を 2 通り用意しています。

1. **CIMD（クライアント ID メタデータドキュメント）** — `client_id` 自体が HTTPS の URL であり、そのクライアントを説明する小さな JSON ドキュメント（`redirect_uris`、`client_name` など）を返します。Kuroco は初回利用時にこのドキュメントを取得・検証するため、クライアントごとの管理画面操作は不要です。Claude、Claude Code、ChatGPT、GitHub Copilot Chat はこの方式を利用します。**CIMD は MCP のクライアント登録方式として現在デフォルトかつ推奨の方式です** — [MCP の認可仕様](https://modelcontextprotocol.io/specification/draft/basic/authorization/client-registration#dynamic-client-registration) の最新ドラフトでは、旧来の動的クライアント登録（DCR）は非推奨と明記されています。
2. **クライアントの手動登録** — 管理者が Kuroco 管理画面でクライアントを事前登録し、発行された `client_id`（該当する場合は `client_secret` も）を MCP クライアントの設定担当者に渡します。CIMD に対応していないクライアント（例：Cursor）や、クライアントを明示的に管理したい場合に利用します。

Kuroco は OAuth の動的クライアント登録（RFC 7591 の `POST /register` フロー）を**実装していません**。これは上記の非推奨化に沿った対応です。RFC 7591 の DCR のみに対応し、手動設定の手段を持たないクライアントは、Kuroco に対して OAuth を完了できません。

## リソース識別子とスコープ付きエンドポイント

Kuroco は MCP の要件に従い、クライアントが RFC 8707 の `resource` パラメータとして **MCP サーバーの正規 URI** を送ることと、サーバーが自身向けに発行されたトークンのみを受け付けることを前提としています。つまり、**クライアントに設定した MCP サーバー URL がリソース識別子であり、トークンはその URL に紐付きます。**

これが特に重要になるのは、URL にエンドポイントのスコープ指定セグメントを持つ **Admin MCP** です。

```text
https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/all
https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/topics_group_1,member/readonly
```

これらの URL はそれぞれ**別個の OAuth リソース**です。`x/topics_group_1,member/readonly` で取得したトークンを `x/all` に対して使うと `401` で拒否されるため、URL を絞ることは実際に認可範囲を絞ることになります（ツール一覧のフィルタにとどまりません）。実務上の注意点は次のとおりです。

- 付与したい**スコープ付き URL そのもの**をクライアントに設定してください。ベースとなる `/direct/rcms_api/admin_mcp/` は MCP エンドポイントではなく `400` を返します（スコープ指定は必須です）。
- リソース／オーディエンスを明示的に設定する項目があるクライアント（Codex の `oauth_resource`、独自 SDK クライアント等）では、同じスコープ付き URL を設定するか、未設定にしてディスカバリに任せてください。
- スコープを変更すると URL が変わるため、クライアントは再認可が必要になり、新しいトークンを受け取ります。
- スコープ付き URL ごとに専用の Protected Resource Metadata ドキュメントが配信されます（例：`/.well-known/oauth-protected-resource/direct/rcms_api/admin_mcp/x/all`）。サーバー URL からメタデータ URL を導出するクライアントはそのまま解決でき、`401` チャレンジの `resource_metadata` を読むクライアントも同じ URL に到達します。

コンテンツ API MCP でも同じ原則が適用されます。リソース識別子は MCP サーバー URL です。

```text
https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp
```

Protected Resource Metadata ドキュメントもこの URL に対応する `/.well-known/oauth-protected-resource/rcms-api/{api_id}/mcp` で配信されるため、`401` チャレンジの `resource_metadata` を読むクライアントと、設定済みの MCP サーバー URL からメタデータ URL を導出するクライアントは同じ URL に到達します。リソース／オーディエンスを明示的に設定する項目があるクライアントでは、この MCP サーバー URL を設定するか、未設定にしてディスカバリに任せてください。同じ API の REST エンドポイント（`/rcms-api/{api_id}`）は別の OAuth リソースであり、MCP 用に取得したトークンでは呼び出せません。

## Kuroco 側の設定

OAuth ログインは、セキュリティが **動的アクセストークン** または **Cookie** に設定されている API で発生します。セキュリティが **静的アクセストークン**・**特権付き静的トークン** の API は OAuth ではなく、`X-RCMS-API-ACCESS-TOKEN` ヘッダーによるトークン認証を使用します（[認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照）。公開エンドポイント（セキュリティ = `なし`）の場合、MCP サーバーをクライアントに追加する手順自体は同じですが、認証するものがないため OAuth ログインの手順は発生しません。

:::caution
公開エンドポイントの使用は推奨しません。認証が不要なため URL が知られれば誰でも API にアクセスでき、リクエストの発信元も追跡できません。公開エンドポイントを使用する場合は、読み取り専用のエンドポイントに限定し、公開しても問題のないデータのみを対象にしてください。書き込みエンドポイントを認証なしで公開することは避けてください。
:::

Kuroco の OAuth は、トークンを発行する **認可サーバー** と、その配下に任意で作成する 1 つ以上の **登録済みクライアント** を中心に構成されています。最初に発行元 (Issuer) URL を確認し、続いて 2 通りの方法から設定方法を選択します。

### 発行元 (Issuer) URL を確認する

OAuth 接続では、Kuroco 管理画面に表示される **発行元 (Issuer) URL** が認可サーバーを識別する URL です。URL は次の形式です。

```text
https://your_site_key.g.kuroco-mng.app/direct/login/oauth_idp/{idpid}
```

この URL は形式を示す例です。URL を手動で組み立てず、OAuth Authorization Server 編集画面（`/management/external/memberregist_sso_oauth_idp_edit/`）に表示される値をそのまま使用します。Admin MCP の場合は、Admin MCP 設定画面（`/management/rcms_api/admin_mcp_info/`）でも確認できます。

MCP クライアントに **Issuer URL** または **OAuth Issuer** の入力欄がある場合は、この URL を入力します。入力欄がなく OAuth の自動検出に対応しているクライアントでは、MCP サーバー URL を登録すると認可サーバーの情報が検出されます。その場合も、検出された認可サーバーが意図した接続先かを、管理画面の **発行元 (Issuer) URL** と照合します。

**MCP サーバー URL** または **Server URL** の入力を求められた場合は、Issuer URL ではなく、利用する MCP サーバーの URL を入力します。MCP サーバー URL の形式は [MCP サーバ リファレンス](/ja/docs/reference/mcp-server/) を参照してください。

**Client ID** または **Client Secret** の入力を求められた場合は、[クライアントを手動登録する方法](#クライアントを手動登録する方法)を利用する場合のみ、OAuth Authorization Server クライアントの保存時に発行された値を入力します。CIMD を利用する場合は入力しません。

### CIMD（クライアント ID メタデータドキュメント）を使う方法

Kuroco では、初めて必要になったタイミングで **Admin MCP (default)**（管理系 MCP エンドポイント用）と **Kuroco MCP API (default)**（`/rcms-api/{api_id}/mcp` で公開されるコンテンツ API 用）という 2 つのデフォルト認可サーバーが自動的に作成されます。ほとんどの場合は、これらのデフォルト認可サーバーのどちらかを編集し、CIMD が未有効であれば有効化するだけで済みます。新しいカスタム認可サーバーの作成は、コンテンツ API ごとに異なるスコープ／グラントタイプで個別の認可サーバーを用意したい場合など、より高度な構成が必要な場合にのみ必要です。

#### デフォルトの認可サーバーを使う

管理画面で **外部システム連携 > ID連携 > OAuth Authorization Server** を開きます。

公開したいエンドポイントに対応するデフォルトの認可サーバー（**Admin MCP (default)** または **Kuroco MCP API (default)**）を開き、**クライアント ID メタデータドキュメント（URL クライアント ID）** が未有効であれば有効化します。

#### 新しいカスタム認可サーバーを作成する

同じ一覧画面から **追加** をクリックし、以下を設定します。

| 項目 | 説明 |
|-------|-------------|
| **名前** | この認可サーバーを識別するための自由入力ラベルです。 |
| **用途** | この認可サーバーが保護する対象です。`API`（`/rcms-api/{api_id}/mcp` で公開されるコンテンツ API）、`Management`、`AdminMCP`（管理系 MCP エンドポイント、`/direct/rcms_api/admin_mcp/...`）から選択します。**作成後は変更できません。** `Management`／`AdminMCP` について、サイト全体で有効化できる認可サーバーはそれぞれ 1 つのみです。 |
| **クライアント ID メタデータドキュメント（URL クライアント ID）** | **これが CIMD の有効／無効を切り替えるスイッチです。** 有効にすると、クライアントはメタデータ URL 自体を `client_id` として認証できるようになります（例：Claude Code、ChatGPT）。 |
| **対応するグラントタイプ** | `authorization_code`、`refresh_token`、`client_credentials` のうち、クライアントに必要なものを選択します。 |
| **許可するスコープ** | この用途向けのスコープカタログです。`AdminMCP` の場合、個々のスコープはチェックボックスとして表示されません。代わりに、後述するクライアントごとの単一の権限レベル選択（**読み取り専用**／**読み書き**／**全権限**）に応じて、保存時にスコープが自動的に割り当てられます（読み取り専用 = `mcp:tools.read`、読み書き = `mcp:tools.read` + `mcp:tools.write`、全権限 = `mcp:admin`。ツール一覧取得用の `mcp:tools.list` はいずれのレベルでも自動的に付与されます）。 |
| **アクセストークン有効期間** / **リフレッシュトークン有効期間** / **認可コード有効期間** | トークンの有効期間を秒単位で指定します（デフォルト：3600 / 2592000 / 60）。 |

**用途** は作成時に選択する必要があり、後から変更できません。

作成後、`API` 用途の認可サーバーは API 構成一覧（`/management/rcms_api/api_list/`）から特定のコンテンツ API に割り当てられます。対象 API の **MCP設定** タブを開き、**OAuth Authorization Server** のドロップダウンから選択してください。

対象の認可サーバーで CIMD を有効化すれば、CIMD に対応したクライアント側では追加の設定は不要です。そのまま各クライアントの **CIMD** の節に進んでください。

:::note CIMD クライアントは管理画面のクライアント一覧に追加されません
CIMD で接続するクライアントは、認可のたびにクライアント自身のメタデータ文書から解決されるため、Kuroco 側にクライアントとして登録されず、管理画面のクライアント一覧にも表示されません。認可サーバーで CIMD を有効化すると、サイト管理者がクライアントを個別に登録しなくても、利用者が各自のログインと同意画面での承認だけで接続できるようになります。接続できる範囲は、ログインした本人の権限と、トークンに紐付くリソース（MCP サーバー URL）・スコープに制限されます。

クライアントを 1 件ずつ登録・管理したい場合は、CIMD を有効化せず [クライアントを手動登録する方法](#クライアントを手動登録する方法) を利用してください。
:::

### クライアントを手動登録する方法

以下の各クライアントの **クライアントの手動登録** の節で client_id／secret を直接設定するよう案内されている場合（例：**Cursor**）に利用します。

対象の認可サーバーの配下にある **外部システム連携 > ID連携 > OAuth Authorization Server > クライアント** を開きます。

以下を設定します。

| 項目 | 説明 |
|-------|-------------|
| **クライアント名** | 自由入力のラベルです（例：「Cursor」）。 |
| **トークンエンドポイント認証方式** | PKCE を使うパブリッククライアント（デスクトップアプリなど、Cursor に推奨）の場合は `none`、シークレットを保持できるコンフィデンシャルクライアントの場合は `client_secret_basic` または `client_secret_post` を選択します。 |
| **リダイレクト URI** | 同意後に MCP クライアントがリダイレクトする、正確なコールバック URL を 1 行に 1 つずつ指定します。この値は MCP クライアント側で固定されているため、そのクライアントのドキュメントや設定画面で正しい値を確認してください。`authorization_code` を選択したグラントタイプに含める場合は必須です。 |
| **対応するグラントタイプ** | 通常は `authorization_code` + `refresh_token` です。`client_credentials` を使う場合は、`none` 以外の認証方式と、紐付けるサービスメンバーが必要です。 |
| **許可するスコープ** | 用途のスコープカタログと、親の認可サーバーの **許可するスコープ** の積集合から選択します。`AdminMCP` の認可サーバーの場合、これは個別のスコープ選択ではなく、単一の権限レベル選択（**読み取り専用** / **読み書き** / **全権限**）になります。 |
| **有効** | クライアントを有効化します。 |

保存すると、Kuroco が **クライアント ID** を自動生成します。**トークンエンドポイント認証方式** が `none` 以外の場合は **クライアントシークレット** も生成され、**その場で一度だけ** 表示されます。以降は再表示できないため、すぐに控えてください。紛失した場合は編集画面の「シークレットを再生成」を使用します。

発行された **クライアント ID**（該当する場合は **クライアントシークレット** も）と、認可サーバーのメタデータ URL に記載されたトークン／認可エンドポイントを、MCP クライアントの設定担当者に渡してください。

#### 認可サーバーのメタデータ URL

OAuth Authorization Server 編集画面（`/management/external/memberregist_sso_oauth_idp_edit/`）には、認可サーバー固有の **メタデータ URL** が表示されます。「Authorization URL」や「Token URL」の入力を求められた場合は、メタデータ URL の JSON ドキュメントに記載された `authorization_endpoint` と `token_endpoint` の値を入力します。このドキュメントには、`issuer`、対応するグラントタイプ、スコープも記載されています。

## client_credentials でトークンを取得する

CI や常駐サービスなど、ブラウザでの対話的な認可を実行できない環境向けのグラントです。ユーザーの同意画面を経由せず、クライアント自身の資格情報でアクセストークンを取得します。

### クライアント側の対応状況

主要な MCP クライアントは、いずれも `client_credentials` グラント自体を実行する機能を持ちません。トークンの取得は利用者側（スクリプトや CI のジョブ）で行い、クライアントには取得済みのアクセストークンを `Authorization: Bearer` ヘッダーとして設定します。クライアントから見ると、これは固定のリクエストヘッダーであり、トークンの更新や再取得は行われません。

| クライアント | `client_credentials` の実行 | 取得済みトークンの受け渡し |
|------|:---:|------|
| Claude Code | ✕ | ○ `--header "Authorization: Bearer ..."`（`.mcp.json` の値は `${VAR}` 形式の環境変数展開に対応） |
| OpenAI Responses API の MCP ツール | ✕ | ○ ツール定義の `authorization` にトークンを指定 |
| ChatGPT / OpenAI Playground のコネクタ | ✕ | ✕ |
| GitHub Copilot coding agent | ✕ | ○ `headers` に Bearer ヘッダーを指定 |

:::note
対話的に利用するクライアントで `client_credentials` を使う場合、トークンの自動更新は行われません（後述のとおりリフレッシュトークンは発行されません）。有効期限が切れたら取得し直してヘッダーを設定し直す必要があるため、常用する用途には向きません。対話的なクライアントでは `authorization_code` を利用してください。
:::

### Kuroco 側の設定

`client_credentials` を使うクライアントは、CIMD ではなく[クライアントを手動登録する方法](#クライアントを手動登録する方法)で登録します（CIMD のクライアントはシークレットを持たないため利用できません）。次の条件をすべて満たす必要があります。

| 設定箇所 | 必要な値 |
|------|------|
| 認可サーバーの **対応するグラントタイプ** | `client_credentials` を含める |
| クライアントの **対応するグラントタイプ** | `client_credentials` を含める |
| クライアントの **トークンエンドポイント認証方式** | `client_secret_basic` または `client_secret_post`（`none` は不可） |
| クライアントの **サービスメンバー** | トークンの主体となるメンバーを指定する |
| クライアントの **対象リソース**（`AdminMCP` の場合） | 接続するスコープ付き URL を完全一致で指定する（必須） |
| クライアントの **対象APIのMCPサーバ**（`API` の場合） | 接続する MCP サーバーを選択する |

### トークンを取得する

トークンエンドポイントの URL は、認可サーバーのメタデータドキュメントの `token_endpoint` を参照してください（[認可サーバーのメタデータ URL](#認可サーバーのメタデータ-url)）。

```bash
curl -s -X POST "https://your_site_key.g.kuroco.app/direct/login/oauth_idp/{idp_id}/token" \
  -u "{client_id}:{client_secret}" \
  -d "grant_type=client_credentials" \
  -d "resource=https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/all"
```

- `resource`（RFC 8707）は必須です。クライアントの **対象リソース** と完全に一致する値を指定します。
- `-u` は `client_secret_basic` の場合の指定です。`client_secret_post` の場合は `-d "client_id=..." -d "client_secret=..."` を使用します。
- `scope` は省略できます。省略した場合はクライアントに設定された権限レベル（`AdminMCP` の場合は **読み取り専用** / **読み書き** / **全権限**）に応じたスコープが付与されます。

:::caution
`client_credentials` ではリフレッシュトークンは発行されません。アクセストークンの有効期限（認可サーバーの **アクセストークン有効期間**、デフォルト 3600 秒）が切れた場合は、同じリクエストでトークンを取得し直してください。
:::

主なエラーレスポンス:

| `error` | 主な原因 |
|------|------|
| `unauthorized_client` | 認可サーバーまたはクライアントの **対応するグラントタイプ** に `client_credentials` が含まれていない／**トークンエンドポイント認証方式** が `none` になっている |
| `invalid_client` | クライアントに **サービスメンバー** が設定されていない／クライアント認証に失敗している |
| `invalid_target` | `resource` パラメータを送っていない／クライアントの **対象リソース** と一致しない |
| `invalid_scope` | 要求したスコープが認可サーバーまたはクライアントの許可範囲を超えている |

### クライアントに設定する

取得したアクセストークンを `Authorization: Bearer` ヘッダーとして渡します。Claude Code の例:

```bash
export KUROCO_MCP_TOKEN="取得したアクセストークン"

claude mcp add --transport http kuroco-admin \
  https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/all \
  --header "Authorization: Bearer ${KUROCO_MCP_TOKEN}"
```

MCP サーバーの URL は、トークン取得時に指定した `resource` と同じ URL にしてください。異なる URL を指定すると、トークンのオーディエンスが一致せず `401` で拒否されます。

:::note
これは OAuth の Bearer トークンを渡す方法であり、`X-RCMS-API-ACCESS-TOKEN` ヘッダーによる[認証ヘッダー](/ja/docs/reference/mcp-client-configuration-authentication-header/)の方式とは異なります。静的アクセストークン・特権付き静的トークンによるヘッダー認証はコンテンツ API の MCP サーバー（`/rcms-api/{api_id}/mcp`）専用で、Admin MCP では利用できません。
:::

## チャットベースのクライアント

### Jan

Jan はヘッダー認証で Kuroco に接続できます。MCP 連携はサーバー URL と静的なヘッダー／環境変数の設定に対応しており、[認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) の設定方法を利用してください。なお、OAuth の認可コードフロー、CIMD、クライアントの手動登録はいずれもサポートしていません。

### Claude（Web / Desktop / Mobile）

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化した上で、以下を行います。

1. **Settings > Connectors** を開きます。
2. **Add custom connector** をクリックします。
3. リモート MCP URL（例：`https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp`）を入力します。
4. **Connect** をクリックすると、Kuroco の認可サーバーに対する OAuth 同意画面がブラウザで開きます。追加の設定は不要です。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Claude のコネクタのコールバックに一致するリダイレクト URI を指定して Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、以下を行います。

1. **Settings > Connectors** を開きます。
2. **Add custom connector** をクリックします。
3. リモート MCP URL を入力します。
4. **Advanced settings** を展開し、Kuroco が発行した `client_id`／`client_secret` を入力します。
5. **Connect** をクリックして OAuth 同意フローを完了します。

OAuth 認証を利用した Kuroco コネクタの登録手順は [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/) を参照してください。

公式ドキュメント:
- [Building custom connectors: authentication](https://claude.com/docs/connectors/building/authentication)
- [Getting started with custom connectors using remote MCP](https://support.claude.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp)

### ChatGPT Apps（Developer mode）

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化した上で、以下を行います。

1. ワークスペース／ユーザーロールで Developer mode を有効化します。
2. **Apps > Create** を開きます。
3. MCP エンドポイントを入力すると、追加の設定なしに接続が完了します。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、以下を行います。

1. ワークスペース／ユーザーロールで Developer mode を有効化します。
2. **Apps > Create** を開きます。
3. MCP エンドポイントを入力します。
4. プロンプトが表示されたら、手動登録した `client_id`／`client_secret` を入力します。

公式ドキュメント:
- [Developer mode, and MCP apps in ChatGPT (beta)](https://help.openai.com/en/articles/12584461-developer-mode-apps-and-full-mcp-connectors-in-chatgpt-beta)

### Slackbot

Slackbot は CIMD に対応していません。OAuth で Kuroco に接続する唯一の方法は、クライアントの手動登録です。

#### CIMD

Slackbot では未対応です。

#### クライアントの手動登録

以下の設定で Kuroco にクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。
- **リダイレクト URI**: `https://oauth2.slack.com/external/auth/callback`
- **トークンエンドポイント認証方式**: `client_secret_post`

続いて、Slack 側で以下を行います。

1. [api.slack.com/apps](https://api.slack.com/apps) で Slack アプリを新規作成します。
2. アプリ設定の **MCP Servers** セクションを開き、**Add MCP Server** をクリックします。
3. **Name** と Kuroco MCP エンドポイントの **URL** を入力し、**Auth** に **Manual OAuth** を設定します。
4. Kuroco が発行した **Client ID** と **Client Secret** を入力します。**Authorization URL** と **Token request URL** は認可サーバーのメタデータ URL から取得します。**Use PKCE (Proof Key for Code Exchange)** を有効化し、残りの項目は空欄のままにします。

追加が完了すると、Slack の任意の会話で Slackbot から MCP サーバーのツールを利用できるようになります。

## コーディングアシスタント

### Claude Code

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化します。Claude Code は CIMD 対応を自動検出し、自身がホストするクライアントメタデータドキュメント（`https://claude.ai/oauth/claude-code-client-metadata`）を利用するため、Kuroco 側での追加設定は不要です。

```bash
claude mcp add --transport http kuroco https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp
claude mcp login kuroco
```

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、発行された資格情報を直接指定します。

```bash
claude mcp add --transport http kuroco https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp \
  --client-id "your-client-id" --client-secret "your-client-secret"
claude mcp login kuroco
```

公式ドキュメント:
- [Claude Code MCP](https://docs.claude.com/en/docs/claude-code/mcp)

### Codex CLI

Codex CLI は、`~/.codex/config.toml` の `[mcp_servers.<name>.oauth]` に事前登録した `client_id` を設定することで OAuth に対応しています。CIMD には対応しておらず、`client_secret` を設定する手段もないため、Kuroco 側では PKCE を利用する**パブリッククライアント**として登録する必要があります。

#### CIMD

Codex CLI は CIMD に対応していません。

#### クライアントの手動登録

Kuroco でクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。設定値は次のとおりです。

- **Token Endpoint Auth Method**: `none` — Codex は client_secret を保存できず、PKCE で認証します。
- **リダイレクトURI**: Codex は `http://127.0.0.1:{ポート}/callback/{サーバー固有ID}` 形式のループバックリダイレクト URI を生成します。ポートはログインごとにランダムですが、Kuroco はループバックのリダイレクト URI をポート無視で照合し（RFC 8252）、パス部分は MCP サーバー URL ごとに固定なので、URI の登録は一度だけで済みます。正確な値を確認するには、下記の `config.toml` 設定を済ませたうえで `codex mcp login kuroco` を一度実行します。初回は Kuroco のエラーページ（「redirect_uri does not match a registered URI」）で止まるので、ブラウザのアドレスバーに表示されている認可 URL の `redirect_uri` クエリパラメータをコピーし、クライアントのリダイレクト URI として登録してから再度ログインしてください。

次に `~/.codex/config.toml` を設定します。

```toml
[mcp_servers.kuroco]
url = "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp"

[mcp_servers.kuroco.oauth]
client_id = "your-oauth-client-id"
```

ログインします。

```bash
codex mcp login kuroco
```

任意項目の `scopes` と `oauth_resource` は通常は省略できます。省略した場合、Kuroco はクライアントに許可されたスコープと認可サーバーのデフォルトリソースを適用します。`oauth_resource` を設定する場合は `url` と同じ URL を指定してください（MCP サーバー URL がリソース識別子です。[リソース識別子とスコープ付きエンドポイント](#リソース識別子とスコープ付きエンドポイント) を参照）。

公式ドキュメント:
- [Model Context Protocol – Codex](https://developers.openai.com/codex/mcp)

### Cursor

Cursor はデフォルトで RFC 7591 の DCR を実行しますが、Kuroco はこれを実装しておらず、CIMD にも対応していません。OAuth で Kuroco に接続する唯一の方法は、クライアントの手動登録です。

#### CIMD

Cursor では未対応です。

#### クライアントの手動登録

Cursor の固定コールバック URL を `redirect_uris` に設定して、Kuroco にクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。
- Web: `https://www.cursor.com/agents/mcp/oauth/callback`
- Desktop: `cursor://anysphere.cursor-mcp/oauth/callback`

続いて `mcp.json` を直接設定します。

```json
{
  "mcpServers": {
    "kuroco": {
      "url": "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp",
      "auth": {
        "CLIENT_ID": "your-oauth-client-id",
        "CLIENT_SECRET": "your-oauth-client-secret",
        "scopes": ["your", "selected", "scopes"]
      }
    }
  }
}
```

公式ドキュメント:
- [Cursor MCP docs](https://docs.cursor.com/context/mcp)

### GitHub Copilot Chat（VS Code）

VS Code の MCP クライアントは、まず CIMD を試み、次に DCR（Kuroco は未対応）を試み、どちらも利用できない場合に `client_id`／`client_secret` の手動入力を求めます。

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化します。サーバー URL のみを設定します。

```json
{
  "servers": {
    "kuroco": {
      "type": "http",
      "url": "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp"
    }
  }
}
```

`oauth` ブロックは不要です — Kuroco からの `401` と `WWW-Authenticate` レスポンスをきっかけにネゴシエーションが開始されます。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。VS Code はサーバー追加時に `client_id`／`client_secret` の入力を対話的に求めます。保存済みの資格情報はその後 **Accounts メニュー > Manage Trusted MCP Servers** から管理できます。

公式ドキュメント:
- [Using MCP with GitHub Copilot](https://docs.github.com/copilot/how-tos/context/model-context-protocol)
- [VS Code MCP configuration reference](https://code.visualstudio.com/docs/copilot/reference/mcp-configuration)

### GitHub Copilot coding agent

coding agent はリモート MCP サーバーに対する OAuth をサポートしていません — GitHub のドキュメントにも明記されており、CIMD・クライアントの手動登録のいずれも対象外です。代わりに `COPILOT_MCP_` プレフィックス付きのリポジトリシークレットと、静的な Bearer ヘッダーを使用します。

```json
{
  "mcpServers": {
    "kuroco": {
      "type": "http",
      "url": "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp",
      "headers": {
        "Authorization": "Bearer $COPILOT_MCP_KUROCO_TOKEN"
      }
    }
  }
}
```

この方式を使うには、対象 API のセキュリティを OAuth ではなく **静的アクセストークン** または **特権付き静的トークン**（[認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照）に設定する必要があります。

公式ドキュメント:
- [Extending Copilot coding agent with MCP](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/coding-agent/extend-coding-agent-with-mcp)

## カスタム実装

### Python / TypeScript / その他

公式の MCP SDK が提供する OAuth クライアントのサポートを利用してください（多くの SDK が PKCE 付き認可コードフローを実装しており、任意の `client_id` を指定できます）。

#### CIMD

クライアントが CIMD に対応している場合は、HTTPS の URL に小さな JSON ドキュメントをホストし、その URL を `client_id` として使用します。対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化してください。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、発行された `client_id`／`client_secret` と、認可サーバーのメタデータ URL に記載された認可／トークンエンドポイントをクライアントに設定してください。

Kuroco は RFC 7591 の DCR を実装していないため、`POST /register` に依存するカスタムクライアントは Kuroco に対して動作しません。

## 関連ドキュメント
- [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/)
- [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/)
- [静的アクセストークンによるAPIアクセス制限の方法](/ja/docs/tutorials/restricting-api-access-with-statictoken/)
- [API セキュリティ](/ja/docs/management/api-security/)


---

# 認証ヘッダーによる MCP クライアント設定リファレンス

> 元ページ: `reference/mcp-client-configuration-authentication-header` ｜ 公式ページ: https://kuroco.app/ja/docs/reference/mcp-client-configuration-authentication-header/
> 概要: 認証ヘッダーを使って Kuroco の MCP エンドポイントを主要な MCP クライアントへ接続するための設定手順です。

**OAuth 2.0 は、MCP クライアントを Kuroco に接続する際のデフォルトかつ推奨の認証方式です** — 主要なリファレンスは [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) を参照してください。

このページでは、リクエストヘッダー（`X-RCMS-API-ACCESS-TOKEN`）による認証方法のみを取り上げます。OAuth を利用できないクライアントの場合や、あえてアクセストークンをヘッダーに設定して認証したい場合に利用できます。

以下の例に登場する `https://your-kuroco-domain.com/rcms-api/{api_id}/mcp` は、実際の Kuroco MCP エンドポイントに置き換えてください。

:::caution
このページの方式は、コンテンツ API の MCP サーバー（`/rcms-api/{api_id}/mcp`）専用です。Admin MCP サーバー（`/direct/rcms_api/admin_mcp/`）は `X-RCMS-API-ACCESS-TOKEN` ヘッダーによる認証を受け付けません。静的アクセストークン・特権付き静的トークンでは接続できず、OAuth のアクセストークン（Bearer）または管理セッションのみが利用できます。詳細は [MCP サーバ リファレンス](/ja/docs/reference/mcp-server/#admin-mcp-サーバ) を参照してください。
:::

実装全体のチュートリアルは以下を参照してください。
[Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/)。

## 対応クライアント

### チャットベースのクライアント

| クライアント | MCP サポート | Kuroco に接続可能 | 実装タイプ | ヘッダー認証のサポート |
|--------|-------------|-------------------|-------------------|----------------------|
| Jan | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| Claude Desktop | ✅ | ✅ | 完全（読み取り/書き込み） | ❌ |
| ChatGPT（Developer mode） | ✅ | ✅ | 完全（読み取り/書き込み） | ❌ |

### コーディングアシスタント

| クライアント | MCP サポート | Kuroco に接続可能 | 実装タイプ | ヘッダー認証のサポート |
|--------|-------------|-------------------|-------------------|----------------------|
| Claude Code | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| Codex CLI | ✅ | ✅ | 完全（読み取り/書き込み） | ✅（`config.toml` 経由） |
| Cursor | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| Zed | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| GitHub Copilot Chat（VS Code） | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| GitHub Copilot coding agent | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |

### カスタム実装

| クライアント | MCP サポート | Kuroco に接続可能 | 実装タイプ | ヘッダー認証のサポート |
|--------|-------------|-------------------|-------------------|----------------------|
| Python MCP Server | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| TypeScript MCP Server | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| その他のカスタムクライアント | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |

**実装タイプ:**
- **完全（読み取り/書き込み）**: データ取得と変更の両方に対応した完全な MCP サポート
- **ローカルのみ**: リモート MCP 非対応

**補足:**
- この方法には、クライアントがカスタムヘッダーを設定できる必要があります。**ヘッダー認証のサポート** が ❌ のクライアントは本ページの方法を利用できません — 代わりに [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/)（OAuth）を利用してください。OAuth にも対応していないクライアントについては、[公開エンドポイント](#公開エンドポイント) を参照してください。

## MCP 接続に利用する Kuroco API のセキュリティ

**ヘッダー認証のサポート** が ✅ のクライアントは、アクセストークンで保護されたエンドポイントに接続でき、読み取り・書き込み操作が可能になります。セキュリティには特権付き静的トークンの使用を推奨します。

認証を設定するには：
1. セキュリティを特権付き静的トークンに設定した Kuroco API の Swagger UI を開きます。
2. ページ右上の **Generate** をクリックし、必要な情報を入力してトークンを生成します。
3. 生成されたトークンを MCP クライアントの設定でリクエストヘッダーに指定します。

ヘッダー名は `X-RCMS-API-ACCESS-TOKEN` です。具体的な設定方法は以下の各クライアントの設定手順を参照してください。

## 公開エンドポイント

ヘッダー認証にも OAuth にも対応していないクライアントは、API のセキュリティが **なし** に設定された Kuroco の MCP エンドポイントにのみ接続できます。

:::caution
公開エンドポイントの使用は推奨しません。認証が不要なため URL が知られれば誰でも API にアクセスでき、リクエストの発信元も追跡できません。公開エンドポイントを使用する場合は、読み取り専用のエンドポイントに限定し、公開しても問題のないデータのみを対象にしてください。書き込みエンドポイントを認証なしで公開することは避けてください。
:::

## チャットベースのクライアント

### Jan

Jan は **Settings -> MCP Servers** から MCP サーバーを設定できます。

公式ドキュメント:
- [Using MCP in Jan](https://www.jan.ai/docs/desktop/mcp)

### Claude（Web / Desktop / Mobile）

Claude と Claude Desktop はヘッダー認証に対応していないため、この方法は利用できません。代わりに [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/)（OAuth）を利用してください。

### ChatGPT Apps（Developer mode）

ChatGPT はヘッダー認証に対応していないため、この方法は利用できません。代わりに [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/)（OAuth）を利用してください。

## コーディングアシスタント

### Claude Code

ヘッダーを指定してサーバーを追加します（`--header` は URL の**後ろ**に指定する必要があります）。

```bash
claude mcp add --transport http kuroco https://your-kuroco-domain.com/rcms-api/{api_id}/mcp --header "X-RCMS-API-ACCESS-TOKEN: your-token"
```

プロジェクトスコープで共有する場合:

```bash
claude mcp add --scope project --transport http kuroco https://your-kuroco-domain.com/rcms-api/{api_id}/mcp --header "X-RCMS-API-ACCESS-TOKEN: your-token"
```

公式ドキュメント:
- [Claude Code MCP](https://docs.claude.com/en/docs/claude-code/mcp)

### Codex CLI

`codex mcp add` の CLI にはカスタムヘッダーオプションがないため、サーバー追加後に `~/.codex/config.toml` を編集してヘッダーを設定します。

```toml
[mcp_servers.kuroco]
url = "https://your-kuroco-domain.com/rcms-api/{api_id}/mcp"
enabled = true

[mcp_servers.kuroco.http_headers]
"X-RCMS-API-ACCESS-TOKEN" = "your-token"
```

環境変数からトークンを読み込む場合は `env_http_headers` を使用します:

```toml
[mcp_servers.kuroco]
url = "https://your-kuroco-domain.com/rcms-api/{api_id}/mcp"
enabled = true

[mcp_servers.kuroco.env_http_headers]
"X-RCMS-API-ACCESS-TOKEN" = "KUROCO_MCP_TOKEN"
```

```bash
export KUROCO_MCP_TOKEN="your-token"
```

公式ドキュメント:
- [Model Context Protocol – Codex](https://developers.openai.com/codex/mcp)

### Cursor

`mcp.json` にアクセストークンをヘッダーとして設定します。

```json
{
  "mcpServers": {
    "kuroco": {
      "url": "https://your-kuroco-domain.com/rcms-api/{api_id}/mcp",
      "headers": {
        "X-RCMS-API-ACCESS-TOKEN": "your-token"
      }
    }
  }
}
```

公式ドキュメント:
- [Cursor MCP docs](https://docs.cursor.com/context/mcp)

### Zed

`settings.json` にアクセストークンをヘッダーとして設定します。

```json
{
  "context_servers": {
    "kuroco": {
      "url": "https://your-kuroco-domain.com/rcms-api/{api_id}/mcp",
      "headers": {
        "X-RCMS-API-ACCESS-TOKEN": "your-token"
      }
    }
  }
}
```

公式ドキュメント:
- [Zed MCP docs](https://zed.dev/docs/ai/mcp)

### GitHub Copilot Chat（VS Code）

VS Code の MCP 設定（`mcp.json`）で、アクセストークンをヘッダーとして指定します。

```json
{
  "servers": {
    "kuroco": {
      "type": "http",
      "url": "https://your-kuroco-domain.com/rcms-api/{api_id}/mcp",
      "headers": {
        "X-RCMS-API-ACCESS-TOKEN": "your-token"
      }
    }
  }
}
```

公式ドキュメント:
- [Using MCP with GitHub Copilot](https://docs.github.com/copilot/how-tos/context/model-context-protocol)
- [VS Code MCP configuration reference](https://code.visualstudio.com/docs/copilot/reference/mcp-configuration)

### GitHub Copilot coding agent

Copilot coding agent はリポジトリ設定で MCP ツールを利用できます。トークンは `COPILOT_MCP_` プレフィックス付きのリポジトリシークレットに保存し、ヘッダーとして渡します。

```json
{
  "mcpServers": {
    "kuroco": {
      "type": "http",
      "url": "https://your-kuroco-domain.com/rcms-api/{api_id}/mcp",
      "headers": {
        "X-RCMS-API-ACCESS-TOKEN": "$COPILOT_MCP_KUROCO_TOKEN"
      }
    }
  }
}
```

公式ドキュメント:
- [MCP and Copilot coding agent](https://docs.github.com/en/copilot/concepts/coding-agent/mcp-and-coding-agent)
- [Extending Copilot coding agent with MCP](https://docs.github.com/en/copilot/customizing-copilot/extending-copilot-coding-agent-with-mcp)

## カスタム実装

### Python / TypeScript / その他

- Python: 公式の MCP Python SDK で HTTP サーバーを公開し、そのエンドポイントを MCP クライアントに登録します。
- TypeScript: HTTP トランスポート対応の MCP SDK でサーバーを公開し、そのエンドポイントを MCP クライアントに登録します。
- その他の言語: HTTP MCP サーバーを実装し、クライアントから `https://your-kuroco-domain.com/rcms-api/{api_id}/mcp` を参照させます。


---

# MCP サーバ リファレンス

> 元ページ: `reference/mcp-server` ｜ 公式ページ: https://kuroco.app/ja/docs/reference/mcp-server/
> 概要: Kuroco が提供する 2 種類の MCP サーバ（クライアント API MCP サーバ / Admin MCP サーバ）のエンドポイント、認証方式、ツール構成をまとめたリファレンスです。

Kuroco は Model Context Protocol (MCP) のサーバを 2 系統提供しています。このページでは、それぞれのエンドポイントと認証方式、ツールの構成をまとめます。

| サーバ | エンドポイント | 用途 |
|------|--------------|------|
| クライアント API MCP サーバ | `/rcms-api/{id}/mcp` | Client API のエンドポイントを MCP ツールとして公開します。 |
| Admin MCP サーバ | `/direct/rcms_api/admin_mcp/` | Admin API と同等の管理操作を MCP ツールとして公開します。 |

MCP クライアント側（Claude Code、Claude Desktop、Cursor など）の設定方法は [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) を参照してください。

## クライアント API MCP サーバ

API 単位で提供される MCP サーバです（例: `https://{your-site}.g.kuroco.app/rcms-api/{id}/mcp`）。エンドポイントごとに MCP 設定（ツール名 / 入力データ定義 / ステータス）を有効化すると、そのエンドポイントが MCP ツールとして公開されます。

設定手順の詳細は [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/) を参照してください。

### 認証

接続方法は API のセキュリティ設定に従います。

| API のセキュリティ | 接続方法 |
|------------------|---------|
| None | MCP サーバの URL のみで接続できます（認証なし）。 |
| 静的トークン / 特権付き静的トークン | `X-RCMS-API-ACCESS-TOKEN` ヘッダーにトークンを設定します。ヘッダー認証に対応したクライアントが必要です。 |
| 動的アクセストークン / Cookie | OAuth 認証で接続します（OAuth Authorization Server、用途 = API）。Claude.ai のコネクタ機能などが対応しています。 |

動的アクセストークン / Cookie の場合、このMCPサーバのリソース識別子（RFC 8707 の `resource`）は MCP サーバの URL です。アクセストークンはこの識別子に拘束されます。

```
{API ドメイン}/rcms-api/{id}/mcp
```

`401` レスポンスには RFC 6750 準拠の `WWW-Authenticate` チャレンジが含まれ、`resource_metadata` で次のメタデータ文書（RFC 9728 Protected Resource Metadata）を案内します。MCP サーバの URL からメタデータ文書の URL を導出するクライアントも、同じ URL に到達します。

```
{API ドメイン}/.well-known/oauth-protected-resource/rcms-api/{id}/mcp
```

認証不要の公開エンドポイントで、MCP クライアントは事前認証なしで Authorization Server を発見できます。`/rcms-api/{id}/mcp?MODE=protected_resource_metadata` 経由でも到達可能です。

:::note
同じ API の REST エンドポイント（`/rcms-api/{id}`）は別の OAuth リソースです。MCP サーバ用に取得したトークンで REST を呼び出すことはできません（逆も同様です）。
:::

:::caution
認証なしの公開エンドポイントは本番運用では推奨されません。詳細は [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/#mcp-接続に利用する-kuroco-api-のセキュリティ) を参照してください。
:::

OAuth 認証を利用した Claude.ai コネクタの登録手順は [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/) を参照してください。

## Admin MCP サーバ

Admin API と同等の管理操作を、JSON-RPC 2.0 ベースの **MCP サーバ** として `/direct/rcms_api/admin_mcp/` から提供しています。MCP 対応クライアントは、後述するモジュールスコープ付き URL（例: `/direct/rcms_api/admin_mcp/x/all`）を登録するだけで利用でき、CLI のビルドは不要です。

### 認証

認証方式は、リクエストに含まれる資格情報によって切り替わります。

| 資格情報 | 方式 | 補足 |
|------|------|------|
| Bearer トークン（`Authorization` ヘッダ） | OAuth アクセストークン | OAuth Authorization Server（用途 = AdminMCP）が発行するアクセストークンのみを受け付けます。トークンは RFC 8707 準拠で、アクセス先のスコープ付き URL（`/x/...`）に audience 拘束されます。OAuth の認可フローを対話的に実行できない CI や無人エージェントには `client_credentials` グラントを利用します。 |
| Bearer トークンなし（管理画面ドメインからのアクセス） | 管理セッション Cookie | 管理画面と同じログインセッションを利用します。 |

`401` レスポンスには RFC 6750 準拠の `WWW-Authenticate` チャレンジが含まれ、`resource_metadata` でアクセスしたスコープ付き URL に対応するメタデータ文書（RFC 9728 Protected Resource Metadata）を案内します。

```
/.well-known/oauth-protected-resource/direct/rcms_api/admin_mcp/x/all
```

メタデータ文書はスコープ付き URL ごとに配信されます（上記は `/x/all` の例）。認証不要の公開エンドポイントで、MCP クライアントは事前認証なしで Authorization Server を発見できます。`?MODE=protected_resource_metadata` 経由でも到達可能です。

### IP アドレスによるアクセス制限

Admin MCP エンドポイントは、管理画面や KurocoFiles の IP アドレス制限の対象外です（送信元 IP アドレスが一定しないクラウド型の MCP クライアントに対応するため）。ネットワークで接続元を限定する場合は、Admin MCP 専用の許可 IP リストを有効にします。

設定箇所は [環境設定] -> [管理画面] の「Admin MCPのアクセス制限(IPアドレス)」です。[有効にする]にチェックを入れ、許可する IP アドレスを 1 行に 1 つ入力します。CIDR 表記、`#コメント`、`[[IPSETS_*]]` 定数を利用できます。設定手順は [管理画面](/ja/docs/management/management-screen/) を参照してください。

適用範囲と挙動は次のとおりです。

| 項目 | 内容 |
|------|------|
| 対象 | Admin MCP エンドポイント（`/direct/rcms_api/admin_mcp/`、モジュールスコープ付き URL と `?MODE=tools` を含む）、およびファイルアップロード用エンドポイント（`/direct/rcms_api/mcp_upload/`）。 |
| 対象の認証経路 | Bearer トークン（OAuth アクセストークン）と管理セッション Cookie の両方。 |
| 対象外 | `?MODE=protected_resource_metadata`（RFC 9728 のメタデータ配信）。認証不要の公開エンドポイントのまま維持されます。 |
| 判定タイミング | 認証よりも前に判定されます。許可されない IP アドレスからのリクエストは、トークンの正否にかかわらず `403` を返します。 |
| 拒否時のレスポンス | `403` と JSON-RPC のエラーボディ（`Access from this IP address is not allowed.`）。 |
| 無効時の挙動 | [有効にする]が OFF の場合、またはリストが空（コメント行のみの場合を含む）の場合は制限しません。既定では制限なしです。 |
| 定数の展開結果が空の場合 | 許可 IP が 1 件も得られないため、すべてのリクエストを拒否します（未定義の `[[IPSETS_*]]` を指定した場合など）。 |

:::note 管理画面の IP アドレス制限との関係
「管理画面のアクセス制限(IPアドレス)」は Admin MCP エンドポイントには適用されません。ただし、OAuth の認可コードフロー（`authorization_code`）と管理セッション Cookie の利用では、途中で管理画面のログイン・同意画面を経由するため、その画面が「管理画面のアクセス制限(IPアドレス)」の対象になります。<br/>
`client_credentials` によるトークン取得、リフレッシュトークンによる更新、および発行済みトークンでの Admin MCP 呼び出しは、「管理画面のアクセス制限(IPアドレス)」の対象外です。これらも含めて接続元を限定する場合に「Admin MCPのアクセス制限(IPアドレス)」を利用します。
:::

:::caution
この制限は、管理画面内の AI エージェント機能（[AIエージェントアシスト](/ja/docs/management/ai-agent-assist/) など）による Admin MCP へのアクセスにも適用されます。リストに含まれていない IP アドレスから管理画面を利用している管理者は、自分の IP アドレスを追加するまで、これらの機能を利用できません。<br/>
[環境設定] -> [管理画面] の画面自体はこの制限の対象外のため、設定の変更・解除は引き続き可能です。
:::

### モジュールスコープ付き MCP サーバ

`/admin_mcp/` 以降のパスセグメントで、1 つの MCP サーバ（=1 認証情報）に複数の管理モジュールをバンドルできます。GitHub MCP の `/x/<csv>/readonly` パターンに準拠しています。

```
POST /direct/rcms_api/admin_mcp/x/all                                # 全ツール
POST /direct/rcms_api/admin_mcp/x/topics_group_1,topics_group_5,member,services
POST /direct/rcms_api/admin_mcp/x/topics_group_1,topics_group_5/readonly
POST /direct/rcms_api/admin_mcp/x/topics_group                       # グループ定義 CRUD
```

:::caution
スコープ指定（`/x/...`）は必須です。ベース URL（`/direct/rcms_api/admin_mcp/`）への直接のリクエストは `400` で拒否されます。全ツールを利用する場合も `/x/all` を明示してください。
:::

認識される CSV エントリ（AI エージェント設定の「公開モジュール」と同じ識別子）:

| エントリ | 意味 |
|---------|------|
| `topics_group_<N>` | `topics_group_id = N` にスコープした topics レコード操作。各ツールの `topics_group_id` 引数は enum として制約され、許可外グループへの呼び出しは拒否されます。 |
| `topics` | グループ制約なしの同等表現。discovery 専用で、ツール呼び出しは拒否されます。 |
| `topics_group` | グループ定義の管理（`t_topics_group` の CRUD）。 |
| `services` | サービスモデル（Email、Slack など）。 |
| `<mt>` | その他任意の管理モジュール（`member`、`ec`、`batch` など）。 |

モジュール指定時の挙動:

- 書き込み系コントローラは MODE 単位（INSERT / UPDATE / DELETE）にツール分割
- レコード数がゼロのモジュールは読み取り系ツールが除外される
- 空モジュールでは INSERT のみが表示される

パスに `/readonly` を付与すると、書き込み系ツールはリストから除外されます。

### モジュール一覧（REST）

```
GET /direct/rcms_api/admin_mcp/?MODE=tools
```

レスポンス:

```json
{
  "modules": [
    {"module": "topics",   "type": "topics",     "tool_count": 8, "label": "...", "description": "..."},
    {"module": "member",   "type": "controller", "tool_count": 5, "label": "...", "description": "..."},
    {"module": "services", "type": "service",    "tool_count": 4, "label": "...", "description": "..."}
  ]
}
```

`type` は `topics`（topics レコード操作）、`topics_group_admin`（グループ定義管理）、`controller`（一般の管理モジュール）、`service`（サービスモデル）のいずれかです。各エントリにはモジュールの表示名（`label`）と説明（`description`）が含まれ、`topics` のエントリには選択可能なグループの一覧（`groups`）も含まれます。

### MCP プロトコル

HTTP POST + JSON-RPC 2.0。サポートメソッド:

| メソッド | 説明 |
|---------|------|
| `initialize` | ハンドシェイク・プロトコルバージョン交渉 |
| `notifications/initialized` | クライアント準備完了通知 |
| `ping` | 接続確認 |
| `tools/list` | 利用可能な管理ツール一覧（モジュールスコープ反映） |
| `tools/call` | 名前指定で管理ツールを実行 |
| `prompts/list` | 空の一覧を返します（プロンプトは提供していません） |
| `resources/list` | 空の一覧を返します（リソースは提供していません） |

ツール名は `{mt}-{verb}` の畳まれた形式で生成されます。コントローラ名の語尾と MODE が動詞にマッピングされます（例: `INSERT` → `create`、`_list_api` → `list`）。

| 種別 | パターン | 例 |
|------|---------|-----|
| List コントローラ（`{mt}_list_api`、MODE なし） | `{mt}-list` | `topics-list` |
| List コントローラ + MODE | `{mt}-{mode}` | `topics-accept` |
| List コントローラの一括処理 MODE（DELETE 等） | `{mt}-bulk_{mode}` | `topics-bulk_delete` |
| 用途特化型の list（`{mt}_{spec}_list_api`） | `{mt}-{spec}_list` | `topics-waiting_for_approval_list` |
| Edit コントローラ INSERT | `{mt}-create` | `topics-create` |
| Edit コントローラ UPDATE | `{mt}-update` | `topics-update` |
| Edit コントローラ DELETE | `{mt}-delete` | `topics-delete` |
| Edit コントローラ VALIDATE | `{mt}-validate` | `topics-validate` |
| サブエンティティのコントローラ（`topics_group_edit_api` など） | `{mt}-{sub}-{verb}` | `topics-group-create` |
| Fetch ヘルパー | `{mt}-fetch` | `topics-fetch` |
| topics 専用の describe ツール（ハードコード） | — | `topics-describe` |
| サービスメソッド | `{mt}-{method}` | `Email-send` |

実際のツール一覧はモジュールが公開するコントローラに依存します。スコープ URL に対して JSON-RPC の `tools/list` を発行して列挙してください。

呼び出し例:

```http
POST /direct/rcms_api/admin_mcp/x/topics_group_1
Authorization: Bearer <token>
Content-Type: application/json

{"jsonrpc":"2.0","method":"tools/call",
 "params":{"name":"topics-create",
           "arguments":{"subject":"Hello","topics_group_id":1}},
 "id":3}
```

### Admin CLI と Admin MCP の使い分け

| 用途 | 推奨 |
|------|------|
| 管理ログインを使ったローカル対話開発 | Admin CLI（`kuroco-admin`） |
| MCP ネイティブ対応クライアント（Claude Code / Claude Desktop など） | Admin MCP サーバ |
| トークンローテーションを伴う CI／無人エージェント | Admin MCP サーバ（OAuth Authorization Server、`client_credentials` グラント） |
| エンドユーザー認可フロー（委任アクセス） | Admin MCP サーバ（OAuth Authorization Server、用途 = AdminMCP） |
| シェルスクリプトや CLI パイプとの混在 | Admin CLI（`kuroco-admin`） |

Admin CLI（`kuroco-admin`）の詳細は [Kuroco Skills リファレンス](/ja/docs/reference/kuroco-skills-detail/) を参照してください。

:::caution どちらの経路も課金対象
Admin API（`/direct/rcms_api/admin_api/`）と Admin MCP（`/direct/rcms_api/admin_mcp/`）へのリクエストは、通常の API リクエストと同様に**リクエストごとの課金対象**です。意図しない書き込みトラフィックを抑えるには、モジュールスコープ付き URL と `/readonly` の活用を推奨します。
:::

:::note Client CLI
Client API に CLI ベースでアクセスする場合は、別途 Client CLI（`kuroco-client`）も利用可能です。
詳細は [Kuroco AI アーキテクチャ](/ja/docs/tutorials/kuroco-skills-overview/#kuroco-ai-アーキテクチャ) を参照してください。
:::

## 関連ドキュメント

- [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/) - クライアント API MCP サーバの設定手順
- [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) - クライアント別の接続設定
- [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/) - OAuth 認証での接続手順
- [Kuroco Skills リファレンス](/ja/docs/reference/kuroco-skills-detail/) - Admin CLI と Kuroco Skills の詳細


---

# OAuth Authorization ServerのOpenID Connect対応

> 元ページ: `reference/oauth-authorization-server-openid-connect` ｜ 公式ページ: https://kuroco.app/ja/docs/reference/oauth-authorization-server-openid-connect/

OAuth Authorization Serverでサインイン用スコープ（`openid` / `profile` / `email`）を許可すると、この認可サーバーはOpenID Connectの認可サーバーとして、メンバーのサインイン情報（claim）をクライアントに連携します。付与されたスコープに`openid`が含まれる場合にのみ、id_tokenの発行とuserinfoエンドポイントでのclaim取得が有効になります。

OAuth Authorization Serverの設定方法は[OAuth Authorization Server](/ja/docs/management/sso-oauth-idp/)を参照してください。

## 基本情報

| 項目 | 内容 |
| :--- | :--- |
| 種別 | OpenID Connect（id_token / userinfo / JWKS） |
| 対象 | OAuth Authorization Server（用途が`API` / `Management` / `AdminMCP`のいずれか） |
| 利用場面 | OAuthクライアントがメンバーのサインイン情報（claim）を取得する場合 |

## メタデータ

OAuth Authorization Serverの編集画面の[メタデータURL]にアクセスすると、この認可サーバーの設定情報（Authorization Server Metadata）がJSON形式で返されます。`issuer`・`authorization_endpoint`・`token_endpoint`などOAuth 2.0の基本的な項目に加えて、次の項目が含まれます。

- `jwks_uri`：JWKSエンドポイントのURL
- `userinfo_endpoint`：userinfoエンドポイントのURL（発行可能なスコープに`openid`が含まれる場合）
- `subject_types_supported`
- `id_token_signing_alg_values_supported`（`RS256`）
- `claims_supported`

以降のJWKS・userinfoの各エンドポイントのURLは、このレスポンスから確認できます。

## id_token

トークンエンドポイントは、認可コード・リフレッシュトークン・クライアント認証情報などをアクセストークンに交換するためのエンドポイントです（URLはメタデータの`token_endpoint`で確認できます）。付与されたスコープに`openid`が含まれる場合、このエンドポイントのレスポンスに、アクセストークンに加えてRS256で署名されたid_token（JWT）が含まれます。

id_tokenには、常に`iss`（発行元）・`sub`（メンバーID）・`aud`（クライアントID）・`iat`・`exp`・`auth_time`が含まれ、認可リクエストで`nonce`が指定された場合は`nonce`も含まれます。`profile`・`email`スコープに応じて追加されるclaimは、[スコープとclaimの対応](#スコープとclaimの対応)を参照してください。

## JWKSエンドポイント

id_tokenの署名を検証するための公開鍵を、JWK Set形式（RFC 7517）で配信します。エンドポイントのURLはメタデータの`jwks_uri`で確認できます。署名鍵は認可サーバーごとに管理され、初回アクセス時に生成されます。

## userinfoエンドポイント

アクセストークンを用いて、メンバーのclaimを取得できます。

| 項目 | 内容 |
| :--- | :--- |
| メソッド | `GET` / `POST` |
| 認証 | `Authorization: Bearer <access_token>`ヘッダーで認証します（クエリパラメータでのアクセストークン指定には対応していません）。 |
| レスポンス | 付与されたスコープに応じたclaim（必ず`sub`を含む）をJSON形式で返します。 |

エンドポイントのURLは、メタデータの`userinfo_endpoint`で確認できます。

## スコープとclaimの対応

付与されたスコープに応じて、id_tokenおよびuserinfoで返されるclaimが決まります。

| スコープ | claim | 取得元 |
| :--- | :--- | :--- |
| `openid` | `sub` | メンバーID |
| `profile` | `name` | 氏名（姓 + 名） |
| `profile` | `family_name` | 姓 |
| `profile` | `given_name` | 名 |
| `profile` | `preferred_username` | ログインID |
| `profile` | `updated_at` | メンバー情報の更新日時（Unixタイム） |
| `email` | `email` | メールアドレス |
| `email` | `email_verified` | 常に`true`（Kurocoはメールアドレスの検証フローを持たないため、固定値です） |

## 同意画面での共有情報

`openid`を含むスコープが要求された場合、同意画面には、クライアントに共有されるサインイン情報（claimの実際の値）が「共有される情報」として表示されます。スコープ名だけでなく、実際に連携されるメンバー情報を確認したうえで許可できます。

<!-- TODO: スクリーンショット: 同意画面の「共有される情報」セクション -->

## 関連ドキュメント

- [OAuth Authorization Server](/ja/docs/management/sso-oauth-idp/)
