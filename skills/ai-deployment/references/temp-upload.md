# Temp Upload API

S3への一時ファイルアップロード用の署名付きURLを生成するAPI。

## エンドポイント

```
POST /rcms-api/{api_id}/temp-upload
```

## 認証

`X-RCMS-API-ACCESS-TOKEN` ヘッダーによるStaticToken認証が必要。

**重要**: セキュリティ設定が「None」のAPIでは使用不可。

## スキーマ

[schemas.md](schemas.md#temp-upload) を参照。

## リクエスト

リクエストボディは不要。認証ヘッダーのみ必要。

```typescript
const response = await fetch(`${API_BASE}/rcms-api/${API_ID}/temp-upload`, {
  method: 'POST',
  headers: { 'X-RCMS-API-ACCESS-TOKEN': token }
})
```

## レスポンス例

```json
{
  "presigned_url": "https://s3.ap-northeast-1.amazonaws.com/bucket/files/temp/kuroco/abc123...?X-Amz-Algorithm=...",
  "file_id": "files/temp/kuroco/550e8400-e29b-41d4-a716-446655440000",
  "url": "https://s3.ap-northeast-1.amazonaws.com/bucket/files/temp/kuroco/abc123...?X-Amz-Algorithm=...",
  "expiration": "2024-01-01 12:10:00",
  "expiration_unix": 1704085800
}
```

## アップロード手順

1. `temp-upload` APIで署名付きURLを取得
2. `presigned_url` にPUTリクエストでファイルをアップロード
3. `url` をデプロイAPIの `artifact_url` として使用

### 実装例

```typescript
// 1. 署名付きURL取得
const uploadInfo = await fetch(`${API_BASE}/rcms-api/${API_ID}/temp-upload`, {
  method: 'POST',
  headers: { 'X-RCMS-API-ACCESS-TOKEN': token }
}).then(r => r.json())

// 2. ファイルをS3にアップロード
const zipBuffer = fs.readFileSync('artifact.zip')
await fetch(uploadInfo.presigned_url, {
  method: 'PUT',
  body: zipBuffer,
  headers: { 'Content-Type': 'application/zip' }
})

// 3. urlをデプロイAPIに渡す
const artifactUrl = uploadInfo.url
```

## ZIPファイル作成

| フレームワーク | ビルド | ZIP作成 |
|--------------|-------|--------|
| Nuxt 3 | `npm run generate` | `cd .output/public && zip -r ../../artifact.zip .` |
| Next.js | `npm run build` | `cd out && zip -r ../artifact.zip .` |
| Vite | `npm run build` | `cd dist && zip -r ../artifact.zip .` |

## 制限事項

| 項目 | 制限 |
|------|------|
| 有効期限 | 10分（デフォルト） |
| ファイルサイズ | 5GB（S3の制限） |
| ファイル形式 | 制限なし（デプロイ用はZIP推奨） |

## エラーコード

| HTTPステータス | 説明 | 対処 |
|--------------|------|------|
| 400 | S3TEMPBUCKET未設定 | サーバー設定を確認 |
| 400 | AWS認証情報未設定 | サーバー設定を確認 |
| 401 | 認証エラー | トークンを確認 |

## セキュリティ

- 署名付きURLは10分間のみ有効
- 一時ファイルは一定期間で自動削除
- APIセキュリティが「None」では使用不可
- デプロイAPIに渡すURLはHTTPS必須
