# 認証・セキュリティプラグイン

## 目次

- [rcms_auth](#rcms_auth) - Show or hide content based on ...
- [assign_session](#assign_session) - セッションに値を代入します。
- [assign_session_info](#assign_session_info) - 現在のセッション情報を取得します。
- [assign_login_log_list](#assign_login_log_list) - ログインログ一覧を取得します。
- [rcms_encrypt](#rcms_encrypt) - データの暗号化および復号を行います。
- [rcms_hash](#rcms_hash) - ハッシュを生成します。
- [secret](#secret) - シークレット値を取得します。

---

## rcms_auth

Show or hide content based on user resource permissions.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| target | String | Required | - | Permission target(s) in format "action:path" |
| not | Boolean | Optional | false | Invert the permission check result |

### Return Value

Returns block content if user has permission (or lacks permission when not=true). Returns empty string if permission check fails.

### Usage Example

```smarty
{* Basic read permission check *}
{rcms_auth target="read:/topics/"}
  <a href="/topics/">View Topics</a>
{/rcms_auth}
{* Check for insert OR update permission *}
{rcms_auth target="insert|update:/topics/"}
  <a href="/topics/edit/">Edit Topics</a>
{/rcms_auth}
{* Inverted check - show when NO permission *}
{rcms_auth target="insert|update:/topics/" not=true}
  <p>You do not have edit permission for topics.</p>
{/rcms_auth}
```

### Notes

- Uses RCMSUser::getResourceAuth($action, $path) for permission checking
- The || separator creates OR conditions between targets
- The | separator within actions means user needs ANY of those actions
- If target contains no :, defaults to "read" action
- When not=true, returns content only if ALL conditions fail


---

## assign_session

セッションに値を代入します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Optional | - | 変数名 |
| key | String | Conditional | - | セッション値のキー（最大100文字、varなしの場合は必須） |
| value | any | Optional | - | 設定する値 |
| unset | Boolean | Optional | - | trueの場合、値を削除 |

### Return Value

valueを指定した場合は値がセッションに設定され、varを指定した場合はセッションから値が取得されます。

### Usage Example

```smarty
{assign_session key="key1" value="bar"}
{assign_session var="foo" key="key1"}
{assign_session key="key1" unset=true}
```

### Notes

- `$_SESSION["smarty_session"]`に保存されます
- 最大300KB
- セッション間でデータを保持できます


---

## assign_session_info

現在のセッション情報を取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | 変数名（最大100文字） |

### Return Value

`session_name`と`session_id`を含む配列が代入されます。

### Usage Example

```smarty
{assign_session_info var="foo"}
```

### Notes

- セッション名とセッションIDを取得できます
- セッションの識別に使用します


---

## assign_login_log_list

ログインログ一覧を取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | 結果を代入する変数名 |

### Return Value

`var`パラメータで指定した変数にログインログ一覧が代入されます。

### Usage Example

```smarty
{assign_login_log_list var="login_logs"}
```

### Notes

- バッチ処理内でのみ使用可能です
- ログイン履歴を取得できます


---

## rcms_encrypt

データの暗号化および復号を行います。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| action | String | Yes | - | 実行する操作（`encrypt` または `decrypt`） |
| data | String | Yes | - | 暗号化/復号するデータ |
| key | String | Yes | - | 暗号化キー（通常はsecret管理から取得） |
| var | String | No | - | 結果を代入する変数名 |
| sanitize | Boolean | No | true | 復号時にデータをサニタイズするかどうか |

### Return Value

`var` パラメータを指定した場合、暗号化/復号されたデータが変数に代入されます。失敗時は false が代入されます。

### Usage Example

```smarty
{* シークレットキーを取得 *}
{secret var="encryption_key" key="MY_ENCRYPTION_KEY"}
{* データを暗号化 *}
{rcms_encrypt var="encrypted" action="encrypt" data=$sensitive_data key=$encryption_key}
{* データを復号 *}
{rcms_encrypt var="decrypted" action="decrypt" data=$encrypted key=$encryption_key}
```

### Notes

- `action`、`data`、`key` の3つのパラメータは必須です。`action` は `encrypt` または `decrypt` のいずれかである必要があります。内部的に `encSecret()` と `decSecret()` 関数を使用します。


---

## rcms_hash

ハッシュを生成します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Yes | - | 結果を代入する変数名 |
| data | String | Yes | - | ハッシュ化するデータ |
| algo | String | No | 'sha256' | ハッシュアルゴリズム |
| key | String | No | - | HMAC方式の場合の秘密鍵 |
| binary | Boolean | No | false | trueの場合、バイナリ形式で出力 |

### Return Value

`var` パラメータで指定した変数にハッシュ値が代入されます。

### Usage Example

```smarty
{* 基本的なハッシュ（SHA-256） *}
{rcms_hash var='hash' data='hello world'}
{* MD5ハッシュ *}
{rcms_hash var='hash' data=$data algo='md5'}
{* HMAC-SHA256（秘密鍵付き） *}
{rcms_hash var='hmac' data=$message key=$secret_key algo='sha256'}
{* バイナリ出力 *}
{rcms_hash var='binary_hash' data=$data binary=true}
```

### Notes

- `var`, `algo`, `data` が必須です（いずれかが欠けている場合は何も実行されません）。`key` を指定した場合、HMAC（Hash-based Message Authentication Code）が生成されます。


---

## secret

シークレット値を取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Yes | - | 結果を代入する変数名 |
| key | String | Yes | - | シークレットのキー名 |

### Return Value

`var` パラメータで指定した変数にシークレット値が代入されます。

### Usage Example

```smarty
{* シークレット値を取得 *}
{secret var='api_key' key='EXTERNAL_API_KEY'}
{* 取得した値を使用 *}
{secret var='db_password' key='DB_PASSWORD'}
{assign_array var='headers' values=''}
{append var='headers' value="Authorization: Bearer `$api_key`"}
{api endpoint='https://api.example.com' headers=$headers var='response'}
```

### Notes

- `var` と `key` パラメータは必須です（未指定の場合はSmartyエラーがトリガーされます）。Kuroco管理画面のシークレット設定で登録した値を取得します。


---

