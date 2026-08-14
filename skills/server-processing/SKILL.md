---
name: kuroco-server-processing
metadata:
  author: Diverta inc.
  version: "1.4.1"
  lastUpdated: "2026-08-14"
description: Kurocoのサーバーサイド処理リファレンス。Smartyテンプレートの構文と205プラグイン（api_internal、sendmail、slack_post_message、ai_completionなど）、バッチ処理による定期実行、Webhook、コンテンツ・フォーム更新時のトリガー処理、トリガーメールアドレス、Slack・Chatwork・SendGrid・GitHub Actionsなどの外部連携をカバー。Smartyの構文やプラグインの使い方、定期実行・自動化・外部通知・カスタム処理の実装に関する質問で使用。
---

# Kuroco サーバーサイド処理

KurocoのSmartyテンプレートプラグインリファレンスおよびWebhook・バッチ処理パターン。

**ドキュメント参照**: `/kuroco-docs` スキルを使用してKuroco公式ドキュメントを検索・参照できます。

## 目次

### Part 1: Smartyプラグインリファレンス

- [よく使うプラグイン](#よく使うプラグイン)
- [プラグイン種別](#プラグイン種別)
- [カテゴリ別リファレンス](#カテゴリ別リファレンス)
- [Smarty構文リファレンス](references/syntax.md) - 基本構文、制御構造、組み込み変数

### Part 2: Webhook・バッチ処理パターン

- [バッチ処理](#バッチ処理)
- [内部API呼び出し](#内部api呼び出し)
- [外部API呼び出し](#外部api呼び出し)
- [トリガー処理](#トリガー処理)
- [外部サービス連携](#外部サービス連携) → 詳細は [references/integrations.md](references/integrations.md)

---

# Part 1: Smartyプラグインリファレンス

KurocoのSmartyテンプレートで使用可能な全プラグインの完全リファレンス。

## よく使うプラグイン

### 変数・データ操作

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `assign` | 変数代入 | `{assign var="name" value="値"}` |
| `append` | 配列追加 | `{append var="arr" value="値"}` |
| `json_decode` | JSONパース | `{$json\|json_decode:true}` |
| `rcms_json_encode` | JSONエンコード | `{$arr\|@rcms_json_encode}` |

### API・データ取得

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `api_internal` | 内部API呼び出し | `{api_internal endpoint='/rcms-api/1/news' var='result'}` |
| `api_method` | エンドポイントを作らずモデルのオペレーションを直接実行（GETのみ） | `{api_method var='result' model='Topics' method='list' ...}` |
| `assign_topics_ext` | topicsの拡張項目データ取得 | `{assign_topics_ext ...}` |
| `assign_tag_list` | タグ一覧取得 | `{assign_tag_list var='tags'}` |

→ 詳細: [references/api-plugins.md](references/api-plugins.md)

### 文字列処理

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `escape` | エスケープ | `{$html\|escape}` |
| `truncate` | 文字列切り詰め | `{$text\|truncate:100:"..."}` |
| `mb_truncate` | マルチバイト対応 | `{$text\|mb_truncate:50}` |
| `date_format` | 日付フォーマット | `{$date\|date_format:"%Y-%m-%d"}` |
| `translate` | 翻訳 | `{$key\|translate}` |
| `nl2br` | 改行をBRに | `{$text\|nl2br}` |
| `replace` | 文字列置換 | `{$text\|replace:"a":"b"}` |

→ 詳細: [references/string-plugins.md](references/string-plugins.md)

### フォーム・UI

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `fileupload` | ファイルアップロード | `{fileupload id="photo" hidden_nm="photo_url" url=$upload_url}{/fileupload}` |
| `inquiry_input` | フォーム入力 | `{inquiry_input col="name" ...}` |
| `pager` | ページネーション | `{pager info=$pageInfo}` |
| `editActionBox` | 編集ボタン | `{editActionBox ...}` |
| `html_options` | selectオプション | `{html_options options=$opts}` |

→ 詳細: [references/form-plugins.md](references/form-plugins.md)

### 認証・権限

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `rcms_auth` | 権限制御ブロック | `{rcms_auth target="read:/topics/"}...{/rcms_auth}` |
| `login` | ログイン処理 | `{login ...}` |
| `logout` | ログアウト処理 | `{logout ...}` |

→ 詳細: [references/auth-plugins.md](references/auth-plugins.md)

### 外部サービス連携

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `sendmail` | メール送信 | `{sendmail to=$email subject="件名" contents="本文"}` |
| `slack_post_message` | Slack通知 | `{slack_post_message channel="#general" text="..."}` |
| `ai_completion` | AI呼び出し | `{ai_completion var='result' message=$prompt model='gpt-4'}` |
| `github_deploy` | GitHubデプロイ | `{github_deploy ...}` |

→ 詳細: [references/integration-plugins.md](references/integration-plugins.md)

### ファイル操作

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `write_file` | ファイル書き込み | `{write_file var="path" value="内容"}` |
| `put_file` | ストレージアップロード | `{put_file path="/files/..." tmp_path=$tmp}` |
| `read_file` | ファイルを1行ずつ読み込み（ブロック） | `{read_file name="log" path="/files/user/..." row="line"}{$line}{/read_file}` |
| `read_dir` | ディレクトリ読み込み | `{read_dir name="files" path="/files/user/..." file_var='file'}...{/read_dir}` |

→ 詳細: [references/file-plugins.md](references/file-plugins.md)

### Vue.js連携

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `rcms_vue_component` | Vueコンポーネント | `{rcms_vue_component config="rcms-mng" name="..."}` |
| `head_include` | headに追加 | `{head_include file="..."}` |
| `bodyend` | body終了前に追加 | `{bodyend}...{/bodyend}` |

→ 詳細: [references/vue-plugins.md](references/vue-plugins.md)

## プラグイン種別

### 関数プラグイン (Function)

出力を生成または処理を実行する関数。

```smarty
{function_name param1="value1" param2="value2"}
```

### 修飾子プラグイン (Modifier)

変数の値を変換・加工する。パイプ（`|`）で連結可能。

```smarty
{$variable|modifier1|modifier2:param}
```

### ブロックプラグイン (Block)

開始タグと終了タグで囲まれた範囲を処理。

```smarty
{block_name param="value"}
  コンテンツ
{/block_name}
```

## カテゴリ別リファレンス

| カテゴリ | ファイル | 主なプラグイン |
|---------|---------|---------------|
| **構文リファレンス** | [syntax.md](references/syntax.md) | **基本構文、制御構造、組み込み変数、ベストプラクティス** |
| API・データ取得 | [api-plugins.md](references/api-plugins.md) | api_internal, api_method, assign_tag_list |
| 文字列処理 | [string-plugins.md](references/string-plugins.md) | escape, truncate, date_format, translate |
| 配列操作 | [array-plugins.md](references/array-plugins.md) | count, in_array, implode, explode, sort系 |
| フォーム・UI | [form-plugins.md](references/form-plugins.md) | fileupload, inquiry_input, pager, html_* |
| 認証・権限 | [auth-plugins.md](references/auth-plugins.md) | rcms_auth, login, logout |
| 外部連携 | [integration-plugins.md](references/integration-plugins.md) | sendmail, slack_*, ai_completion |
| ファイル操作 | [file-plugins.md](references/file-plugins.md) | write_file, put_file, read_file, read_dir |
| Vue.js連携 | [vue-plugins.md](references/vue-plugins.md) | rcms_vue_component, head_include |
| 全プラグイン | [all-plugins.md](references/all-plugins.md) | 全205プラグイン一覧 |

## 使用例

### コンテンツ一覧をAPIで取得して表示

```smarty
{assign var="queries" value=$dataSet.emptyArray}
{append var="queries" index="cnt" value=10}
{append var="queries" index="filter" value="topics_flg = 1"}

{api_internal
  endpoint='/rcms-api/1/news'
  method='GET'
  member_id=1
  queries=$queries
  var='result'
}

{foreach from=$result.list item="news"}
  <h2>{$news.subject|escape}</h2>
  <p>{$news.contents|truncate:200}</p>
  <time>{$news.ymd|date_format:"%Y年%m月%d日"}</time>
{/foreach}

{pager info=$result.pageInfo}
```

### フォーム送信後にSlack通知

```smarty
{sendmail
  var=mail_result
  to=$inquiry.email
  subject="お問い合わせありがとうございます"
  mail_template="inquiry_thanks"
}

{* サイト設定でSlack連携を有効化し slack_bot_token を設定しておく（webhook URLは使わない） *}
{slack_post_message
  channel="#inquiry"
  text="新規問い合わせ: {$inquiry.name}様 - {$inquiry.subject}"
}
```

### 権限に応じた表示制御

`target` は `"アクション:リソースパス"` 形式（アクションは `read` / `insert` / `update` / `delete`、`|` でOR指定）。

```smarty
{rcms_auth target="insert|update:/topics/"}
  <a href="/management/news/edit/">編集</a>
{/rcms_auth}

{rcms_auth target="delete:/topics/"}
  <button class="delete-btn">削除</button>
{/rcms_auth}
```

---

# Part 2: Webhook・バッチ処理パターン

Kuroco HeadlessCMSでのWebhook、バッチ処理、外部連携に関するベストプラクティス。

> **Smarty構文について**: バッチ処理・トリガーはSmartyテンプレートで記述します。構文やプラグインの詳細は上記 Part 1 を参照してください。

## バッチ処理

### 概要

バッチ処理は一定時間ごとに自動実行される処理。

**実行頻度の選択肢:**
| 頻度 | 用途 |
|------|------|
| 15分毎 | 頻繁な同期が必要な場合 |
| 30分毎 | 準リアルタイム処理 |
| 1時間毎 | 定期的な集計・更新 |
| 毎日（指定時刻） | 日次レポート、バックアップ |

> **無料利用ユーザーの実行制限**: 決済情報未登録のユーザーは、バッチ処理の実行が**1時間あたり約100件**に制限されます。クレジットカード登録済み、または請求書払いのユーザーは制限なく利用できます。

### ユースケース

- 外部システムへのCSV生成・連携
- 外部システムからのデータ取り込み
- ログ集計・統計データ算出
- 定期的なメール配信
- GitHub Actions連携（デプロイトリガー）

### バッチ処理の作成

管理画面: [オペレーション] → [バッチ処理] → [追加]

| 項目 | 説明 | 例 |
|------|------|-----|
| タイトル | バッチの名前 | CSV出力バッチ |
| 識別子 | ユニークな識別子（英数字） | csv_export |
| 実行頻度 | 実行間隔 | 毎日 03:00 |
| 実行内容 | Smarty構文で記述 | 下記参照 |

## 内部API呼び出し

### 基本構文

```smarty
{api_internal
  endpoint='/rcms-api/1/news'
  method='GET'
  member_id=1
  queries=$queries
  var='response'
}
```

### コンテンツ一覧取得

```smarty
{assign var="queries" value=$dataSet.emptyArray}
{append var="queries" index="cnt" value=0}
{append var="queries" index="filter" value="topics_flg = 1"}

{api_internal
  endpoint='/rcms-api/1/news'
  method='GET'
  member_id=1
  queries=$queries
  var='news_list'
}

{foreach from=$news_list.list item="news"}
  ID: {$news.topics_id}, タイトル: {$news.subject}
{/foreach}
```

### コンテンツ作成

POSTのリクエストボディも `queries` で渡す（`body` というパラメータは存在しない）。

```smarty
{assign var="body" value=$dataSet.emptyArray}
{append var="body" index="subject" value="タイトル"}
{append var="body" index="contents" value="本文"}
{append var="body" index="open_flg" value=1}

{api_internal
  endpoint='/rcms-api/1/news/insert'
  method='POST'
  member_id=1
  queries=$body
  var='result'
}
```

## 外部API呼び出し

外部APIの呼び出しには **`{api}`** プラグインを使う（`{api_internal}`はKuroco自身のAPIを呼ぶ別プラグインなので混同しない。`api_request`という名前のプラグインは存在しない）。

### 基本構文

```smarty
{api
  endpoint='https://api.example.com/endpoint'
  method='GET'
  headers=$headers
  var='response'
  status_var='status'
}
```

### POSTリクエスト例（JSON）

`headers`は`'Key: value'`形式の文字列を並べた配列で指定する。JSONボディは`json_body`に渡す。

```smarty
{assign_array var=headers values=""}
{append var=headers value='Content-Type: application/json'}
{append var=headers value='Authorization: Bearer YOUR_API_KEY'}

{assign_array var=body values=""}
{append var=body index='message' value='Hello'}

{api
  endpoint='https://api.example.com/post'
  method='POST'
  headers=$headers
  json_body=$body|@json_encode
  var='response'
  status_var='status'
}
```

### 非JSON（例: CSV）を送る場合

`body`属性を使う。JSON以外の内容でも、マルチバイト文字をエスケープするため`|@json_encode`を通す必要がある。Content-Typeヘッダーは`text/***`形式で明示する。

```smarty
{assign_array var=headers values=""}
{append var=headers value='Content-Type: text/csv'}
{assign var=csv value="ID,NAME,PRICE\n1,apple,150\n2,orange,200"}

{api
  endpoint='https://api.example.com/upload'
  method='PUT'
  headers=$headers
  body=$csv|@json_encode
  var='response'
  status_var='status'
}
```

### 主なパラメータ

| パラメータ | 内容 |
|---|---|
| `endpoint` | 呼び出し先URL（必須） |
| `method` | `GET`/`POST`/`PUT`/`PATCH`/`DELETE`/`PURGE`/`HEAD` |
| `headers` | `'Key: value'`形式の文字列配列 |
| `json_body` / `body` | JSON / 非JSONのリクエストボディ |
| `files` | 送信ファイル。**1回の呼び出しで送れるのは1ファイルのみ**（配列の2件目以降は無視される） |
| `var` / `json_var` | レスポンス格納変数（`json_var`はJSONを自動デコード） |
| `status_var` | 成否（0/1） |
| `timeout` | タイムアウト秒数 |
| `cache_time` | キャッシュ時間（分） |
| `sslcert` / `sslkey` / `cainfo` | mTLS用の証明書・鍵・CA情報。値は**証明書そのものではなくシークレットのキー名** |

外部APIキーなど秘匿すべき値は**`{secret}`プラグイン**（[環境設定]→[シークレット]で事前に登録）で読み出す。`$smarty.const.*`（サイト定数）は非秘匿の設定値向けで、APIキー等の秘匿情報には使わない。

```smarty
{secret var='api_key' key='EXAMPLE_API_KEY'}
{assign_array var=headers values=""}
{append var=headers value="Authorization: Bearer `$api_key`"}
{api
  endpoint='https://api.example.com/endpoint'
  headers=$headers
  var='response'
}
```

## トリガー処理

### コンテンツ更新時のトリガー

管理画面: [コンテンツ定義] → [トリガー設定]

**利用可能なイベント:**
| イベント | タイミング |
|---------|----------|
| 作成時 | コンテンツ新規作成後 |
| 更新時 | コンテンツ更新後 |
| 削除時 | コンテンツ削除後 |
| 公開時 | 公開ステータス変更時 |
| プレビューサイト送信後 | プレビューサイト（ステージサイト）への送信処理完了後 |

**利用可能な変数:**
```smarty
{$topics.topics_id}      {* コンテンツID *}
{$topics.subject}        {* タイトル *}
{$topics.contents}       {* 本文 *}
{$topics.ymd}            {* 公開日 *}
{$topics.ext_col_01}     {* 拡張項目 *}
```

### フォーム送信時のトリガー

管理画面: [フォーム] → [トリガー設定]

```smarty
{$inquiry.inquiry_id}    {* 回答ID *}
{$inquiry.name}          {* 名前 *}
{$inquiry.email}         {* メールアドレス *}
{$inquiry.message}       {* メッセージ *}
```

## 外部サービス連携

**詳細な連携パターン**: [references/integrations.md](references/integrations.md) を参照

### トリガーメールアドレス（メール送信を契機とした連携）

メールの送信先に専用アドレスを指定すると、メール送信を契機に外部サービスへの送信やバッチ処理・AIエージェントの起動ができます。

| 宛先アドレス | 動作 |
|-------------|------|
| `{channel}@slack.r-cms.jp` | Slack送信 |
| `{twitter_id}@tweets.twitter.r-cms.jp` | X（Twitter）投稿 |
| `{batch_id}@batch.r-cms.jp` | バッチ処理の起動 |
| `{ai_agent_id}@agent.r-cms.jp` | AIエージェントの起動 |
| LINE宛アドレス | LINE送信 |
| SMS宛アドレス | テキストメッセージ（SMS）送信 |

### Slack通知

プラグイン名は `slack_post_message`（`slack_send` というプラグインは存在しない）。webhook URLではなく、サイト設定のSlack連携（`slack_bot_token`）を使う。

```smarty
{slack_post_message
  channel="#general"
  text="通知メッセージ"
}
```

### メール通知

本文のパラメータ名は `contents`（`body` ではない）。

```smarty
{sendmail
  to="recipient@example.com"
  subject="件名"
  contents="本文"
}
```

### GitHub Actions連携

```smarty
{secret var='github_token' key='GITHUB_TOKEN'}
{assign_array var=headers values=""}
{append var=headers value="Authorization: token `$github_token`"}
{append var=headers value='Accept: application/vnd.github.v3+json'}

{assign_array var=body values=""}
{append var=body index='event_type' value='kuroco-update'}

{api
  endpoint='https://api.github.com/repos/owner/repo/dispatches'
  method='POST'
  headers=$headers
  json_body=$body|@json_encode
  var='response'
  status_var='status'
}
```

## ベストプラクティス

### 負荷を考慮した実行時間

- システム負荷の低い時間帯（深夜・早朝）に設定
- 大量データ処理は1日1回に制限
- ページネーションを使用して分割処理

### エラーハンドリング

```smarty
{api_internal
  endpoint='/rcms-api/1/news'
  method='GET'
  member_id=1
  var='response'
}

{* エラー配列は空でも truthy にならないよう件数で判定。ログは {logger}（msg1〜msg4、各1KB以内） *}
{if $response.errors|@count > 0}
  {slack_post_message channel="#alerts" text="エラー: {$response.errors|@json_encode}"}
  {logger msg1="batch-error" msg2=$response.errors|@json_encode}
{else}
  {logger msg1="batch-done" msg2="処理完了: {$response.pageInfo.totalCnt}件"}
{/if}
```

### タイムアウト対策

大量データは分割処理:

```smarty
{assign var="page" value=1}
{while true}
  {assign var="queries" value=$dataSet.emptyArray}
  {append var="queries" index="pageID" value=$page}
  {append var="queries" index="cnt" value=100}

  {api_internal endpoint='/rcms-api/1/news' method='GET' member_id=1 queries=$queries var='response'}

  {foreach from=$response.list item="item"}
    {* 処理 *}
  {/foreach}

  {if $page >= $response.pageInfo.totalPageCnt}{break}{/if}
  {assign var="page" value=$page+1}
{/while}
```

---

## 関連スキル

- `/kuroco-api-content` - API設計・認証パターン、コンテンツCRUD操作
- `/kuroco-admin-mcp` - Admin MCP経由の管理操作

## 関連ドキュメント

- `../kuroco-docs/docs/tutorials-api-custom-1.md`（`how-to-use-batch`） - バッチ処理の使い方
- `../kuroco-docs/docs/tutorials-content-1.md`（`auto-run-github-with-contents-update`） - GitHub Actions連携
- `../kuroco-docs/docs/tutorials-form-mail-1.md`（`send-slack-notification-after-a-form-has-been-submitted`） - Slack通知
- `../kuroco-docs/docs/reference-smarty-trigger-3.md`（`trigger-variables`） - トリガー変数
