---
name: kuroco-smarty-plugins
description: KurocoのSmartyプラグイン・構文完全リファレンス。使用キーワード：「Smartyプラグイン」「Smarty関数」「Smarty修飾子」「Smarty構文」「テンプレート関数」「assign」「foreach」「if」「escape」「date_format」「truncate」「api_internal」「sendmail」「slack_post_message」「fileupload」「rcms_vue_component」「translate」「pager」「rcms_auth」「login」「logout」「ai_completion」「write_file」「put_file」「json_encode」「変数代入」「ループ処理」「条件分岐」「文字列操作」「日付フォーマット」「ファイル操作」「API呼び出し」「メール送信」「Slack通知」「Vue連携」「認証」「ページネーション」「$smarty変数」「セキュリティ設定」「IF_FUNCS」「MODIFIER_FUNCS」「capture」「literal」「section」。Smartyテンプレートでの関数・修飾子・構文の使い方に関する質問で使用。
---

# Kuroco Smartyプラグインリファレンス

KurocoのSmartyテンプレートで使用可能な全プラグインの完全リファレンス。

## 目次

- [よく使うプラグイン](#よく使うプラグイン)
- [プラグイン種別](#プラグイン種別)
- [カテゴリ別リファレンス](#カテゴリ別リファレンス)
- [Smarty構文リファレンス](references/syntax.md) - 基本構文、制御構造、組み込み変数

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
| `assign_topics_list` | 記事一覧取得 | `{assign_topics_list var='list' topics_group_id=1}` |
| `assign_topics_detail` | 記事詳細取得 | `{assign_topics_detail var='detail' topics_id=$id}` |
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
| `fileupload` | ファイルアップロード | `{fileupload name="file" ...}` |
| `inquiry_input` | フォーム入力 | `{inquiry_input col="name" ...}` |
| `pager` | ページネーション | `{pager ...}` |
| `editActionBox` | 編集ボタン | `{editActionBox ...}` |
| `html_options` | selectオプション | `{html_options options=$opts}` |

→ 詳細: [references/form-plugins.md](references/form-plugins.md)

### 認証・権限

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `rcms_auth` | 権限制御ブロック | `{rcms_auth target="read:news"}...{/rcms_auth}` |
| `login` | ログイン処理 | `{login ...}` |
| `logout` | ログアウト処理 | `{logout ...}` |

→ 詳細: [references/auth-plugins.md](references/auth-plugins.md)

### 外部サービス連携

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `sendmail` | メール送信 | `{sendmail to=$email subject="件名" ...}` |
| `slack_post_message` | Slack通知 | `{slack_post_message webhook_url=$url ...}` |
| `ai_completion` | AI呼び出し | `{ai_completion prompt=$prompt var='result'}` |
| `github_deploy` | GitHubデプロイ | `{github_deploy ...}` |

→ 詳細: [references/integration-plugins.md](references/integration-plugins.md)

### ファイル操作

| プラグイン | 説明 | 例 |
|-----------|------|-----|
| `write_file` | ファイル書き込み | `{write_file var="path" value="内容"}` |
| `put_file` | ストレージアップロード | `{put_file path="/files/..." tmp_path=$tmp}` |
| `read_file` | ファイル読み込み | `{read_file path="/files/..." var='content'}` |
| `read_dir` | ディレクトリ読み込み | `{read_dir path="/files/..." file_var='file'}...{/read_dir}` |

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
| API・データ取得 | [api-plugins.md](references/api-plugins.md) | api_internal, assign_topics_list, assign_tag_list |
| 文字列処理 | [string-plugins.md](references/string-plugins.md) | escape, truncate, date_format, translate |
| 配列操作 | [array-plugins.md](references/array-plugins.md) | count, in_array, implode, explode, sort系 |
| フォーム・UI | [form-plugins.md](references/form-plugins.md) | fileupload, inquiry_input, pager, html_* |
| 認証・権限 | [auth-plugins.md](references/auth-plugins.md) | rcms_auth, login, logout |
| 外部連携 | [integration-plugins.md](references/integration-plugins.md) | sendmail, slack_*, ai_completion |
| ファイル操作 | [file-plugins.md](references/file-plugins.md) | write_file, put_file, read_file, read_dir |
| Vue.js連携 | [vue-plugins.md](references/vue-plugins.md) | rcms_vue_component, head_include |
| 全プラグイン | [all-plugins.md](references/all-plugins.md) | 全206プラグイン一覧 |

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

{pager data=$result.pageInfo}
```

### フォーム送信後にSlack通知

```smarty
{sendmail
  var=mail_result
  to=$inquiry.email
  subject="お問い合わせありがとうございます"
  mail_template="inquiry_thanks"
}

{slack_post_message
  webhook_url=$smarty.const.SLACK_WEBHOOK_URL
  text="新規問い合わせ: {$inquiry.name}様 - {$inquiry.subject}"
}
```

### 権限に応じた表示制御

```smarty
{rcms_auth target="write:news"}
  <a href="/management/news/edit/">編集</a>
{/rcms_auth}

{rcms_auth target="delete:news"}
  <button class="delete-btn">削除</button>
{/rcms_auth}
```

## 関連スキル

- `/kuroco-webhook-processing` - Webhook・バッチ処理
- `/kuroco-content-management` - コンテンツ管理
- `/kuroco-api-integration` - API設計・実装
