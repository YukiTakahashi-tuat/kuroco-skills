# Site Registration API

新規Kurocoサイトを登録するためのAPI。

## エンドポイント

```
POST /direct/rcms_api/admin_api/?model=Api&method=add_site
```

## 認証

ブラウザのセッションCookie（`credentials: 'include'`）。Kuroco管理画面にログイン済みであること。

## パラメータ

[schemas.md](schemas.md#site-registration) を参照。

## 実行例（javascript_tool）

```javascript
// mcp__claude-in-chrome__javascript_tool で実行
(async () => {
  const r = await fetch('/direct/rcms_api/admin_api/?model=Api&method=add_site', {
    method: 'POST',
    credentials: 'include',
    headers: {'Content-Type': 'application/json'},
    body: JSON.stringify({
      site_key: 'my-new-site',
      company_nm: '株式会社サンプル',
      email: 'admin@example.com',
      release_level: 100
    })
  });
  const data = await r.json();
  return JSON.stringify({status: r.status, messages: data.messages, data: data.data});
})();
```

## レスポンス例

### 成功

```json
{
  "messages": ["サイトを登録しました"],
  "data": {
    "site_id": 12345,
    "site_key": "my-new-site",
    "api_url": "https://my-new-site.g.kuroco.app"
  }
}
```

### エラー

```json
{
  "errors": [{
    "code": "validation_error",
    "message": "site_key は既に使用されています"
  }]
}
```

## site_key の命名規則

| ルール | 有効例 | 無効例 |
|-------|-------|-------|
| 英小文字のみ | `mysite` | `MySite` |
| 数字使用可 | `site2024` | - |
| ハイフン使用可 | `my-site` | `my_site` |
| 先頭はハイフン不可 | `a-site` | `-site` |
| 末尾はハイフン不可 | `site-a` | `site-` |
| 3-20文字 | `abc` | `ab` |

## テンプレートからの複製

既存サイトをテンプレートとして新規サイトを作成：

```javascript
// javascript_tool で実行
(async () => {
  const r = await fetch('/direct/rcms_api/admin_api/?model=Api&method=add_site', {
    method: 'POST',
    credentials: 'include',
    headers: {'Content-Type': 'application/json'},
    body: JSON.stringify({
      site_key: 'new-site',
      company_nm: '株式会社サンプル',
      email: 'admin@example.com',
      copy_from_site_key: 'template-site'
    })
  });
  const data = await r.json();
  return JSON.stringify({status: r.status, messages: data.messages, data: data.data});
})();
```

**複製される内容:**
- コンテンツ定義（トピックスグループ）
- API設定
- メンバーグループ
- フォーム設定

**複製されない内容:**
- 実際のコンテンツデータ
- メンバーデータ
- ファイル

## エラーコード

| コード | 説明 | 対処 |
|-------|------|------|
| `validation_error` | バリデーションエラー | 入力値を確認 |
| `site_key_exists` | site_key重複 | 別のsite_keyを使用 |
| `email_invalid` | メール形式不正 | 正しいメールアドレスを入力 |
| `copy_source_not_found` | コピー元サイト不在 | copy_from_site_keyを確認 |
