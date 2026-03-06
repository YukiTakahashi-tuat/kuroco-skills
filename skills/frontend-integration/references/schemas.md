# Kuroco AI Deployment パラメータリファレンス

各APIで使用するリクエスト・レスポンスのパラメータ定義。

## 共通エラーレスポンス

| フィールド | 型 | 説明 |
|-----------|-----|------|
| `errors` | array | エラーオブジェクトの配列 |
| `errors[].code` | string (任意) | エラーコード |
| `errors[].message` | string | エラーメッセージ |

---

## Site Registration

### リクエストパラメータ（add_site）

| フィールド | 型 | 必須 | 制約 | 説明 |
|-----------|-----|------|------|------|
| `site_key` | string | Yes | 3-20文字、英小文字・数字・ハイフンのみ、先頭末尾ハイフン不可 | サイト識別子（URLの一部になる） |
| `company_nm` | string | No | - | 会社名 |
| `email` | string | No | メール形式 | 管理者メールアドレス |
| `name1` | string | No | - | 名 |
| `name2` | string | No | - | 姓 |
| `site_nm` | string | No | - | サイト名 |
| `release_level` | number | No | - | リリースレベル（例: 100） |
| `copy_from_site_key` | string | No | 既存サイトのsite_key | テンプレートとしてコピーするサイト |

### レスポンス（add_site）

| フィールド | 型 | 説明 |
|-----------|-----|------|
| `messages` | string[] (任意) | 成功メッセージ |
| `errors` | array (任意) | エラーメッセージ |
| `data.site_id` | number | 作成されたサイトID |
| `data.site_key` | string | サイトキー |
| `data.api_url` | string | APIベースURL（例: `https://{site_key}.g.kuroco.app`） |

---

## Temp Upload

### リクエストパラメータ（temp_upload_url）

リクエストボディは不要。認証（セッションCookie）のみ必要。

### レスポンス（temp_upload_url）

| フィールド | 型 | 説明 |
|-----------|-----|------|
| `presigned_url` | string (URL) | PUT用署名付きURL（このURLにファイルをアップロード） |
| `file_id` | string | ファイル識別子（S3キー: `files/temp/kuroco/{uuid}`） |
| `url` | string (URL) | アップロード後のGET用署名付きURL（デプロイAPIに渡す） |
| `expiration` | string | 有効期限（`YYYY-MM-DD HH:mm:ss` 形式） |
| `expiration_unix` | number | 有効期限（Unixタイムスタンプ） |

---

## Deploy

### リクエストパラメータ（deploy）

| フィールド | 型 | 必須 | 制約 | 説明 |
|-----------|-----|------|------|------|
| `artifact_url` | string | Yes | HTTPS必須 | デプロイするアーティファクト（ZIP）のURL |
| `domain` | string | No | - | ターゲットドメイン（省略時はサイト設定から自動決定） |
| `hash` | string | No | 7文字以上、英数字のみ | デプロイメント識別ハッシュ（省略時は自動生成） |
| `is_preview` | boolean | No | デフォルト: false | プレビューデプロイメントの場合はtrue |

### レスポンス（deploy）

| フィールド | 型 | 説明 |
|-----------|-----|------|
| `status` | string | リクエスト受付状態（`"accepted"`） |
| `message` | string | メッセージ |
| `domain` | string | デプロイ先ドメイン |
| `hash` | string | 生成されたデプロイメントハッシュ（タイムスタンプ付き） |
| `artifact_hash` | string | アーティファクト追跡用ハッシュ |
| `stage_url` | string (任意) | プレビューURL（`is_preview=true` の場合のみ） |

---

## ユーティリティ関数

### site_key 自動生成

```javascript
// 一意のsite_keyを自動生成
// 形式: proj-{timestamp4文字}{random4文字}
// 例: "proj-abc1d2e3"
function generateSiteKey() {
  const timestamp = Date.now().toString(36);
  const random = Math.random().toString(36).substring(2, 6);
  return `proj-${timestamp.slice(-4)}${random}`;
}
```

### デプロイハッシュ生成

```javascript
// デプロイメント識別ハッシュを生成
// 形式: {baseHash7文字}{timestamp7文字}
function generateDeployHash(hash) {
  const baseHash = hash
    ? hash.slice(0, 7)
    : Math.random().toString(36).slice(2, 9);

  // 50年分を引いた時間の16進数（CNAMEサブドメイン63文字制限対応）
  const timestamp = (Math.floor(Date.now() / 1000) - 50 * 365 * 24 * 60 * 60)
    .toString(16);

  return baseHash + timestamp;
}
```
