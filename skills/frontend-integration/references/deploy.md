# Kuroco Front Deploy API

アーティファクトURLからKuroco Frontにデプロイするためのapi。

## エンドポイント

```
POST /direct/rcms_api/admin_api/?model=KurocoFront&method=deploy
```

## 認証

ブラウザのセッションCookie（`credentials: 'include'`）。Kuroco管理画面にログイン済みであること。

## パラメータ

[schemas.md](schemas.md#deploy) を参照。

## 実行例（javascript_tool）

> **注意**: デプロイは本番環境に影響する操作です。**実行前に必ずユーザーに確認**してください。

```javascript
// mcp__claude-in-chrome__javascript_tool で実行
(async () => {
  const r = await fetch('/direct/rcms_api/admin_api/?model=KurocoFront&method=deploy', {
    method: 'POST',
    credentials: 'include',
    headers: {'Content-Type': 'application/json'},
    body: JSON.stringify({
      artifact_url: '{url}',
      is_preview: true
    })
  });
  const data = await r.json();
  return JSON.stringify({status: data.status, domain: data.domain, hash: data.hash, stage_url: data.stage_url});
})();
```

> `{url}` はtemp-uploadで取得した `url` の値に置換する。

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

## エラーコード

| HTTPステータス | エラー | 対処 |
|--------------|-------|------|
| 400 | `param:artifact_url is required` | artifact_urlを指定 |
| 400 | `param:artifact_url must use HTTPS` | HTTPSを使用 |
| 400 | `param:hash must be at least 7 alphanumeric characters` | 7文字以上の英数字 |
| 400 | `param:domain is invalid` | サイト設定を確認 |
| 401/403 | セッション切れ/権限不足 | 再ログイン後リトライ |

## デプロイ状態

- `status: "accepted"` はリクエスト受付を意味する
- 実際のデプロイ完了は数秒〜数分後
- デプロイ完了はWebhook（`github_deploy_request_finish`トリガー）で通知可能

## セキュリティ

- HTTPS必須（artifact_url）
- サイト設定に登録されたドメインのみデプロイ可能
- セッション認証により、ログインユーザーの権限で実行される
