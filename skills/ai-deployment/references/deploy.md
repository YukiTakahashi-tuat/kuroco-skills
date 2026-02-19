# Kuroco Front Deploy API

アーティファクトURLからKuroco Frontにデプロイするためのapi。

## エンドポイント

```
POST /rcms-api/{api_id}/kuroco_front/deploy
```

## 認証

`X-RCMS-API-ACCESS-TOKEN` ヘッダーによるStaticToken認証が必要。

## スキーマ

[schemas.md](schemas.md#deploy) を参照。

## リクエスト例

```json
{
  "artifact_url": "https://s3.ap-northeast-1.amazonaws.com/bucket/files/temp/kuroco/xxx?...",
  "is_preview": true
}
```

## パラメータ

| パラメータ | 必須 | 型 | 説明 |
|-----------|------|-----|------|
| `artifact_url` | Yes | string | デプロイするZIPファイルのURL（HTTPS必須） |
| `domain` | - | string | ターゲットドメイン |
| `hash` | - | string | デプロイメント識別子（7文字以上の英数字） |
| `is_preview` | - | boolean | プレビューモード（デフォルト: false） |

## レスポンス例

### プレビュー

```json
{
  "status": "accepted",
  "message": "Deploy request has been queued.",
  "domain": "example.g.kuroco-front.app",
  "hash": "abc12345f8a9b0c1",
  "artifact_hash": "7a8b9c0-1706789012",
  "stage_url": "https://abc12345f8a9b0c1-example.g.kuroco-front.app"
}
```

### 本番

```json
{
  "status": "accepted",
  "message": "Deploy request has been queued.",
  "domain": "example.g.kuroco-front.app",
  "hash": "abc12345f8a9b0c1",
  "artifact_hash": "7a8b9c0-1706789012"
}
```

## ドメイン解決

`domain` パラメータが省略された場合、以下の優先順位で自動決定：

1. `site_url` の設定値
2. `site_url2` の設定値
3. `{site_key}.g.kuroco-front.app`

## プレビューデプロイ

`is_preview: true` の場合：

- ステージングURLが生成される（`https://{hash}-{domain}` 形式）
- 本番環境には影響しない
- 確認後、本番デプロイを実行

## 本番デプロイ

`is_preview: false`（デフォルト）の場合：

- 即座に本番環境に反映
- `stage_url` は返却されない
- 既存のコンテンツは上書き

## 実装例

```typescript
async function deployToKurocoFront(
  apiBase: string,
  apiId: number,
  token: string,
  artifactUrl: string,
  isPreview: boolean = true
) {
  const response = await fetch(
    `${apiBase}/rcms-api/${apiId}/kuroco_front/deploy`,
    {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'X-RCMS-API-ACCESS-TOKEN': token
      },
      body: JSON.stringify({
        artifact_url: artifactUrl,
        is_preview: isPreview
      })
    }
  )

  if (!response.ok) {
    const error = await response.json()
    throw new Error(error.errors?.[0]?.message || 'デプロイ失敗')
  }

  return response.json()
}
```

## エラーコード

| HTTPステータス | エラー | 対処 |
|--------------|-------|------|
| 400 | `param:artifact_url is required` | artifact_urlを指定 |
| 400 | `param:artifact_url must use HTTPS` | HTTPSを使用 |
| 400 | `param:hash must be at least 7 alphanumeric characters` | 7文字以上の英数字 |
| 400 | `param:domain is invalid` | サイト設定を確認 |
| 401 | Unauthorized | トークンを確認 |

## デプロイ状態

- `status: "accepted"` はリクエスト受付を意味する
- 実際のデプロイ完了は数秒〜数分後
- デプロイ完了はWebhook（`github_deploy_request_finish`トリガー）で通知可能

## セキュリティ

- HTTPS必須（artifact_url）
- サイト設定に登録されたドメインのみデプロイ可能
- StaticToken認証により管理者のみがデプロイ可能
