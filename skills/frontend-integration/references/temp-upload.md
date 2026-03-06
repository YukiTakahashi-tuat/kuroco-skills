# Temp Upload API

S3への一時ファイルアップロード用の署名付きURLを生成するAPI。

## エンドポイント

```
POST /direct/rcms_api/admin_api/?model=Files&method=temp_upload_url
```

## 認証

ブラウザのセッションCookie（`credentials: 'include'`）。Kuroco管理画面にログイン済みであること。

## パラメータ

[schemas.md](schemas.md#temp-upload) を参照。

## アップロード手順（ハイブリッドパターン）

ブラウザの `javascript_tool` からはローカルファイルを読み取れないため、署名付きURL取得とファイルアップロードを分離する。

### Step 1: 署名付きURLを取得（javascript_tool）

```javascript
// mcp__claude-in-chrome__javascript_tool で実行
(async () => {
  const r = await fetch('/direct/rcms_api/admin_api/?model=Files&method=temp_upload_url', {
    method: 'POST',
    credentials: 'include'
  });
  const data = await r.json();
  return JSON.stringify({
    status: r.status,
    presigned_url: data.presigned_url,
    url: data.url,
    expiration: data.expiration
  });
})();
```

### Step 2: ZIPファイルをS3にアップロード（curl / Bash）

```bash
# Bashツールで実行
curl -X PUT \
  -H "Content-Type: application/zip" \
  --data-binary @artifact.zip \
  "{presigned_url}"
```

> **重要**: `{presigned_url}` はStep 1で取得した `presigned_url` の値に置換する。URLにクエリパラメータが含まれるため、必ずダブルクォートで囲む。

### Step 3: デプロイステップへ渡す

Step 1で取得した `url`（GET用署名付きURL）を、デプロイAPIの `artifact_url` パラメータとして使用する。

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
| 401/403 | セッション切れ/権限不足 | 再ログイン後リトライ |

## セキュリティ

- 署名付きURLは10分間のみ有効
- 一時ファイルは一定期間で自動削除
- デプロイAPIに渡すURLはHTTPS必須
