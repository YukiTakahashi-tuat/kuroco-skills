# 外部サービス連携プラグイン

## 目次

- [sendmail](#sendmail) - メールを送信します。
- [mailtemplate](#mailtemplate) - メールテンプレートを取得します。
- [slack_post_message](#slack_post_message) - Slackにメッセージを投稿します。
- [slack_get_message](#slack_get_message) - Slackから特定のメッセージを取得します。
- [slack_team_info](#slack_team_info) - Slackのチーム情報を取得します。
- [ai_completion](#ai_completion) - OpenAIを使用したAI補完（チャット）を行います。
- [ai_embeddings](#ai_embeddings) - OpenAIを使用してテキストのAI埋め込み（Embeddi...
- [twitter_post_message](#twitter_post_message) - Twitter（X）にツイートを投稿します。
- [github_deploy](#github_deploy) - GitHubデプロイを実行します。
- [gcloud_functions_token](#gcloud_functions_token) - Google Cloud Functionsトークンを取得し...
- [gcloud_pubsub_publish](#gcloud_pubsub_publish) - Google Cloud Pub/Subにメッセージを発行し...
- [googleanalytics](#googleanalytics) - Google Analyticsタグを出力します。
- [purge_cdn_cache](#purge_cdn_cache) - CDNおよびイメージCDNのキャッシュをパージ（削除）します...
- [site_sync](#site_sync) - マルチサイト環境でサイト間の同期ジョブをキックします。

---

## sendmail

メールを送信します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| to | String | Conditional | - | 宛先メールアドレス（カンマ区切りで複数指定可） |
| to_member_id | String | No | - | 宛先メンバーID（カンマ区切りで複数指定可） |
| cc | String | No | - | CCメールアドレス（カンマ区切りで複数指定可） |
| cc_member_id | String | No | - | CCメンバーID（カンマ区切りで複数指定可） |
| bcc | String | No | - | BCCメールアドレス（カンマ区切りで複数指定可） |
| bcc_member_id | String | No | - | BCCメンバーID（カンマ区切りで複数指定可） |
| subject | String | Conditional | - | 件名（mail_template未使用時は必須） |
| contents | String | Conditional | - | 本文（mail_template未使用時は必須） |
| from | String | No | SITE_EMAIL | 送信元メールアドレス |
| from_nm | String | No | SITE_TITLE | 送信者名 |
| mail_template | String | No | - | メールテンプレート名 |
| var | String | No | - | 送信結果を格納する変数名 |

### Return Value

`var` パラメータで指定した変数に送信結果が代入されます。

### Usage Example

```smarty
{* 基本的な使用例 *}
{sendmail var=result to="user@example.com" subject='testmail' contents="This is test." from="test@example.com" from_nm="Test Sender"}
{* メンバーIDで宛先を指定 *}
{sendmail var=result to_member_id="1,2,3" subject='Notice' contents="Hello members!"}
{* メールテンプレートを使用 *}
{sendmail var=result to=$email mail_template="notification" custom_var=$data}
```

### Notes

- `mail_template` を使用する場合、`to`, `subject`, `contents` は省略可能です。`to_member_id`, `cc_member_id`, `bcc_member_id` を指定すると、メンバーのメールアドレスが自動的に取得されます。
- SendGrid経由での送信時は、カスタムヘッダー（`X-`で始まるヘッダー、最大5件）を指定できます（2026年7月〜）。


---

## mailtemplate

メールテンプレートを取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Yes | - | 結果を代入する変数名 |
| template_id | Integer | Yes | - | テンプレートID |

### Return Value

`var`パラメータで指定した変数にメールテンプレートが代入されます。

### Usage Example

```smarty
{mailtemplate var="template" template_id=1}
```

### Notes

- 登録済みのメールテンプレートを取得します


---

## slack_post_message

Slackにメッセージを投稿します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| channel | String | Conditional | - | 投稿先チャンネル（`users` を指定しない場合は必須） |
| users | String | Conditional | - | ダイレクトメッセージの宛先ユーザー（`channel` を指定しない場合は必須） |
| text | String | Yes | - | 投稿するメッセージ |
| thread_ts | String | No | - | スレッドに返信する場合のタイムスタンプ |
| var | String | No | - | 結果を代入する変数名 |

### Return Value

`var` パラメータを指定した場合、API呼び出しの結果が変数に代入されます。

### Usage Example

```smarty
{* チャンネルにメッセージを投稿 *}
{slack_post_message channel="#general" text="Hello from Kuroco!"}
{* スレッドに返信 *}
{slack_post_message channel="#support" text="ありがとうございます" thread_ts="1234567890.123456"}
{* ダイレクトメッセージを送信 *}
{slack_post_message users="U1234567890" text="個別のお知らせです"}
```

### Notes

- `channel` または `users` のどちらか一方は必須です。`text` パラメータは必須です。サイト設定でSlack連携が有効で、`slack_bot_token` が設定されている必要があります。


---

## slack_get_message

Slackから特定のメッセージを取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | No | - | 結果を代入する変数名 |
| channel | String | Yes | - | チャンネルID |
| ts | String | Yes | - | メッセージのタイムスタンプ |

### Return Value

`var` パラメータで指定した変数にメッセージの内容が代入されます。

### Usage Example

```smarty
{* 特定のメッセージを取得 *}
{slack_get_message var="message" channel="C1234567890" ts="1234567890.123456"}
{* 取得したメッセージを表示 *}
{if $message}
    <p>メッセージ: {$message.text}</p>
    <p>投稿者: {$message.user}</p>
{/if}
```

### Notes

- `channel` と `ts` の両方が必須です。サイト設定でSlack連携が有効で、`slack_bot_token` が設定されている必要があります。


---

## slack_team_info

Slackのチーム情報を取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | No | - | 結果を代入する変数名 |
| team | String | Yes | - | チームID |

### Return Value

`var` パラメータで指定した変数にチーム情報が代入されます。

### Usage Example

```smarty
{* チーム情報を取得 *}
{slack_team_info var="team" team="T1234567890"}
{* 取得した情報を表示 *}
{if $team}
    <h2>{$team.name}</h2>
    <p>ドメイン: {$team.domain}</p>
    <img src="{$team.icon.image_68}" alt="Team icon">
{/if}
```

### Notes

- `team` パラメータは必須です。サイト設定でSlack連携が有効で、`slack_bot_token` が設定されている必要があります。


---

## ai_completion

OpenAIを使用したAI補完（チャット）を行います。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | 結果を代入する変数名 |
| message | String | Required | - | 送信するメッセージ |
| messages | Array | Optional | [] | 会話履歴（メッセージ配列） |
| role | String | Optional | 'user' | メッセージのロール（`user`, `assistant`, `system`） |
| model | String | Required | - | 使用するモデル名（COMPLETIONS_MODELSに含まれる必要あり） |
| options | Array | Optional | [] | 追加オプション（temperature等） |

### Return Value

`var` パラメータで指定した変数にAIからの応答テキストが代入されます。エラー時や応答がない場合は空文字列が代入されます。

### Usage Example

```smarty
{* 基本的な使用例 *}
{ai_completion var='result' message='What is Kuroco?' model='gpt-4'}
{* 会話履歴を含める *}
{assign_array var='history' values=''}
{ai_completion var='result' message='Tell me more' messages=$history model='gpt-4'}
{* システムプロンプトを使用 *}
{ai_completion var='result' message='You are a helpful assistant.' role='system' model='gpt-4'}
```

### Notes

- サイト設定で `use_openai` が有効である必要があります
- `model` パラメータは必須で、COMPLETIONS_MODELSに定義されているモデルのみ使用可能です
- `message` パラメータが空の場合はエラーログが記録され、処理が終了します
- `messages` パラメータが文字列の場合、自動的にユーザーメッセージとして配列に変換されます
- バリデーションモード（`_rcms_validate`）の場合、実際のAPI呼び出しは実行されません


---

## ai_embeddings

OpenAIを使用してテキストのAI埋め込み（Embeddings）を作成・保存します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Optional | - | 結果を代入する変数名 |
| text | String | Required | - | 埋め込みを作成するテキスト |
| module_id | Integer | Required | - | モジュールID（コンテンツID等） |
| module_group_id | Integer | Optional | - | モジュールグループID（topicsの場合は自動取得） |
| module_nm | String | Optional | 'topics' | モジュール名 |
| title | String | Optional | '' | タイトル |
| slug | String | Optional | module_id | スラッグ（URLや識別子） |
| lang | String | Optional | I18N_DEFAULT_LANGUAGES | 言語コード |
| index | Integer | Optional | 0 | インデックス番号（同一module_idで複数のembeddingsを持つ場合） |

### Return Value

`var` パラメータで指定した変数に `true` が代入されます（成功時）。

### Usage Example

```smarty
{* 基本的な使用例 *}
{ai_embeddings var='result' text='This is sample text for embedding.' module_id=1 title='Sample'}
{* トピックスのコンテンツを埋め込む *}
{ai_embeddings var='result' text=$topics.subject module_id=$topics.topics_id title=$topics.subject slug=$topics.slug}
{* 複数言語対応 *}
{ai_embeddings var='result' text=$content module_id=100 lang='en' title='English Content'}
{* インデックスを指定して複数の埋め込みを保存 *}
{ai_embeddings var='result' text=$section1 module_id=100 index=0 title='Section 1'}
{ai_embeddings var='result' text=$section2 module_id=100 index=1 title='Section 2'}
```

### Notes

- サイト設定で `use_openai` が有効である必要があります
- `text` パラメータが空の場合はエラーログが記録され、処理が終了します
- テキストは自動的に正規化されます（改行や連続スペースの処理）
- 同じ `module_id`, `module_nm`, `lang`, `index` の組み合わせで既存データがある場合は更新されます
- 埋め込み処理はバッチジョブとして非同期で実行されます
- バリデーションモード（`_rcms_validate`）の場合、実際の処理は実行されません


---

## twitter_post_message

Twitter（X）にツイートを投稿します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| text | String | Yes | - | 投稿するツイートの内容 |
| var | String | No | - | 結果を代入する変数名 |

### Return Value

`var` パラメータを指定した場合、API呼び出しの結果がJSON形式の文字列として変数に代入されます。

### Usage Example

```smarty
{* 基本的な投稿 *}
{twitter_post_message text="新しい記事を公開しました！"}
{* 結果を取得して処理 *}
{twitter_post_message var="result" text="Hello from Kuroco!"}
```

### Notes

- `text` パラメータは必須です。サイト設定でTwitter連携が有効（`use_twitter=true`）で、`twitter_api_key`、`twitter_api_key_secret`、`twitter_token`、`twitter_token_secret` が設定されている必要があります。Twitter API v2 を使用します。


---

## github_deploy

GitHubデプロイを実行します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Optional | - | 結果を代入する変数名 |

### Return Value

`var`パラメータで指定した変数にデプロイ結果が代入されます。

### Usage Example

```smarty
{github_deploy var="result"}
```

### Notes

- GitHubと連携したデプロイを実行します
- GitHub連携が設定されている必要があります


---

## gcloud_functions_token

Google Cloud Functionsトークンを取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | トークンを代入する変数名 |

### Return Value

`var`パラメータで指定した変数にGoogle Cloud Functionsトークンが代入されます。

### Usage Example

```smarty
{gcloud_functions_token var="token"}
```

### Notes

- Google Cloud Functionsの認証に使用するトークンを取得します
- Google Cloudが設定されている必要があります


---

## gcloud_pubsub_publish

Google Cloud Pub/Subにメッセージを発行します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| topic | String | Required | - | トピック名 |
| message | String | Required | - | 発行するメッセージ |
| var | String | Optional | - | 結果を代入する変数名 |

### Return Value

`var`パラメータで指定した変数に発行結果が代入されます。

### Usage Example

```smarty
{gcloud_pubsub_publish topic="my-topic" message="Hello World" var="result"}
```

### Notes

- Google Cloud Pub/Subにメッセージを発行します
- Google Cloudが設定されている必要があります


---

## googleanalytics

Google Analyticsタグを出力します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| tracking_id | String | Optional | - | トラッキングID（設定済みの場合は省略可） |

### Return Value

Google Analyticsのトラッキングコードが出力されます。

### Usage Example

```smarty
{googleanalytics}
{googleanalytics tracking_id="UA-XXXXXXXX-X"}
```

### Notes

- Google Analyticsのトラッキングタグを自動生成します
- サイト設定でトラッキングIDが設定されている場合は省略可能です


---

## purge_cdn_cache

CDNおよびイメージCDNのキャッシュをパージ（削除）します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| module | String | Conditional | - | モジュール名（`topics`、`csvtable`、`all`）。`api_endpoint` を指定しない場合は必須 |
| topics_group_id | Integer | No | - | コンテンツ定義ID（module='topics' の場合） |
| csvtable_id | Integer | No | - | CSVテーブルID（module='csvtable' の場合） |
| api_endpoint | String | Conditional | - | APIエンドポイント（例: `/rcms-api/1/list`）。`module` を指定しない場合は必須 |

### Return Value

なし

### Usage Example

```smarty
{* 特定のコンテンツ定義のキャッシュをパージ *}
{purge_cdn_cache module="topics" topics_group_id=123}
{* 全てのキャッシュをパージ *}
{purge_cdn_cache module="all"}
{* 特定のAPIエンドポイントのキャッシュをパージ *}
{purge_cdn_cache api_endpoint="/rcms-api/1/list"}
```

### Notes

- `module` または `api_endpoint` のどちらか一方は必須です。`module="all"` の場合は画像CDN、フロントCDN、CDN、エッジCDNのすべてがパージされます。


---

## site_sync

マルチサイト環境でサイト間の同期ジョブをキックします。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| from_site_id | Integer | Conditional | - | 同期元サイトID（`from_site_key` を指定しない場合は必須） |
| to_site_id | Integer | Conditional | - | 同期先サイトID（`to_site_key` を指定しない場合は必須） |
| from_site_key | String | Conditional | - | 同期元サイトキー（`from_site_id` を指定しない場合は必須） |
| to_site_key | String | Conditional | - | 同期先サイトキー（`to_site_id` を指定しない場合は必須） |
| sync_type | Integer | Yes | - | 同期タイプ（1: アプリ同期、2: フル同期、4: 別タイプ） |

### Return Value

なし

### Usage Example

```smarty
{* サイトキーを使用して同期 *}
{site_sync from_site_key="staging" to_site_key="production" sync_type=1}
{* サイトIDを使用して同期 *}
{site_sync from_site_id=10 to_site_id=20 sync_type=2}
{* フル同期（ファイルを含む） *}
{site_sync from_site_key="staging" to_site_key="production" sync_type=2}
```

### Notes

- 同期元と同期先が同じサイトの場合はエラーになります。過去6時間以内に同じ同期先への同期が実行されている場合は新しい同期は開始されません。


---

