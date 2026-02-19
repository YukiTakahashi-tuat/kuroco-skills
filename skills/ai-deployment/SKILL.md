---
name: kuroco-ai-deployment
description: KurocoサイトのAI自動デプロイメント。使用キーワード：「AI自動デプロイ」「Kuroco自動化」「サイト登録API」「自動ビルド」「自動デプロイ」「temp-upload」「presigned URL」「S3アップロード」「artifact_url」「KurocoFront」「プレビューデプロイ」「stage_url」「add_site」「site_key」「kuroco_front/deploy」「CI/CD」「フロントエンドビルド」「ZIP配備」「自動公開」「nuxt generate」「next build」「vite build」「デプロイAPI」「一時アップロード」「署名付きURL」。AIによるKurocoサイトの自動登録・ビルド・デプロイに関する質問で使用。
---

# Kuroco AI 自動デプロイメント

AIがKurocoサイトの登録からフロントエンドのビルド・デプロイまでを自動実行するためのガイド。

## ワークフロー概要

```
┌─────────────────────────────────────────────────────────────────┐
│                    AI Deployment Workflow                        │
├─────────────────────────────────────────────────────────────────┤
│  1. サイト登録 ───→ POST /rcms-api/{id}/add_site                │
│          ↓                                                       │
│  2. フロントエンドビルド ───→ npm run build / nuxt generate     │
│          ↓                                                       │
│  3. アーティファクトアップロード ───→ POST /temp-upload          │
│          ↓                                                       │
│  4. デプロイ実行 ───→ POST /kuroco_front/deploy                 │
│          ↓                                                       │
│  5. 完了 ───→ stage_url or production_url                       │
└─────────────────────────────────────────────────────────────────┘
```

## 前提条件

### 必要なAPI設定

Kuroco管理画面で以下のエンドポイントを作成：

| エンドポイント | モデル | オペレーション | 認証 |
|--------------|-------|--------------|------|
| `/add_site` | Api | add_site | StaticToken |
| `/temp-upload` | Files | temp_upload_url | StaticToken |
| `/kuroco_front/deploy` | KurocoFront | deploy | StaticToken |

### 認証

```typescript
const headers = {
  'Content-Type': 'application/json',
  'X-RCMS-API-ACCESS-TOKEN': 'your-static-token'
}
```

---

## AI向け実行指示

### Step 1: ユーザーへの確認

デプロイ開始前に **`AskUserQuestion` ツール**で以下を確認。

#### 1-1. デプロイ先の確認

```json
{
  "questions": [{
    "question": "デプロイ先のKurocoサイトを選択してください",
    "header": "サイト",
    "options": [
      { "label": "新規サイトを作成", "description": "新しいKurocoサイトを登録してデプロイ" },
      { "label": "既存サイトを使用", "description": "既存のKurocoサイトにデプロイ" }
    ],
    "multiSelect": false
  }]
}
```

#### 1-2. 新規サイトの場合 - site_keyの決定

```json
{
  "questions": [{
    "question": "site_key（サイト識別子）はどのように設定しますか？",
    "header": "site_key",
    "options": [
      { "label": "自動生成（推奨）", "description": "一意のsite_keyを自動生成（例: proj-a1b2c3d4）" },
      { "label": "自分で指定する", "description": "任意のsite_keyを入力（英小文字・数字・ハイフンのみ）" }
    ],
    "multiSelect": false
  }]
}
```

#### 1-3. デプロイモードの確認

```json
{
  "questions": [{
    "question": "デプロイモードを選択してください",
    "header": "モード",
    "options": [
      { "label": "プレビュー（推奨）", "description": "ステージングURLで確認後、本番公開" },
      { "label": "本番直接公開", "description": "即座に本番環境へデプロイ" }
    ],
    "multiSelect": false
  }]
}
```

#### 1-4. フレームワーク検出失敗時

```json
{
  "questions": [{
    "question": "使用しているフレームワークを教えてください",
    "header": "Framework",
    "options": [
      { "label": "Nuxt 3", "description": "nuxt generate でビルド" },
      { "label": "Next.js (Static)", "description": "next build でビルド" },
      { "label": "Vite / Vue", "description": "vite build でビルド" }
    ],
    "multiSelect": false
  }]
}
```

---

### Step 2: サイト登録（新規の場合のみ）

詳細: [references/site-registration.md](references/site-registration.md)

```typescript
const siteKey = userSiteKey || generateSiteKey()

const response = await fetch(`${API_BASE}/rcms-api/${API_ID}/add_site`, {
  method: 'POST',
  headers,
  body: JSON.stringify({
    site_key: siteKey,
    company_nm: companyName,
    email: adminEmail,
    release_level: 100
  })
})
```

---

### Step 3: フロントエンドビルド

package.jsonからフレームワークを検出し、適切なコマンドを実行：

| フレームワーク | ビルドコマンド | 出力ディレクトリ |
|--------------|--------------|----------------|
| Nuxt 3 | `npm run generate` | `.output/public/` |
| Next.js | `npm run build` | `out/` |
| Vite | `npm run build` | `dist/` |

**ビルド後、出力ディレクトリをZIP化:**

```bash
cd {出力ディレクトリ} && zip -r ../artifact.zip .
```

---

### Step 4: アーティファクトアップロード

詳細: [references/temp-upload.md](references/temp-upload.md)

```typescript
// 1. 署名付きURLを取得
const uploadResponse = await fetch(`${API_BASE}/rcms-api/${API_ID}/temp-upload`, {
  method: 'POST',
  headers
})
const { presigned_url, url } = await uploadResponse.json()

// 2. ZIPファイルをS3にアップロード
const zipBuffer = fs.readFileSync('artifact.zip')
await fetch(presigned_url, {
  method: 'PUT',
  body: zipBuffer,
  headers: { 'Content-Type': 'application/zip' }
})

// urlがデプロイAPIに渡すartifact_url
```

---

### Step 5: デプロイ実行

詳細: [references/deploy.md](references/deploy.md)

```typescript
const deployResponse = await fetch(`${API_BASE}/rcms-api/${API_ID}/kuroco_front/deploy`, {
  method: 'POST',
  headers,
  body: JSON.stringify({
    artifact_url: url,
    is_preview: isPreviewMode
  })
})

const result = await deployResponse.json()
// result.stage_url（プレビュー時）または result.domain（本番時）
```

---

## エラーハンドリング

| エラー | 原因 | 対処 |
|-------|------|------|
| 401 Unauthorized | トークン無効 | StaticTokenを確認 |
| 400 site_key already exists | site_key重複 | 別のsite_keyを使用 |
| 400 artifact_url must use HTTPS | HTTP URL | HTTPS URLを使用 |
| 400 param:hash must be at least 7 characters | hash短い | 7文字以上の英数字 |
| 400 param:domain is invalid | ドメイン不正 | サイト設定のドメインを確認 |

---

## 関連スキル

- `/kuroco-api-integration` - API認証（StaticToken）パターン
- `/kuroco-frontend-integration` - フロントエンドビルド（Nuxt/Next.js）のパターン

## 関連ドキュメント

- [references/schemas.md](references/schemas.md) - Zodスキーマ定義
- [references/site-registration.md](references/site-registration.md) - サイト登録API詳細
- [references/temp-upload.md](references/temp-upload.md) - 一時アップロードAPI詳細
- [references/deploy.md](references/deploy.md) - デプロイAPI詳細
