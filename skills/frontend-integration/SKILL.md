---
name: kuroco-frontend-integration
metadata:
  author: Diverta inc.
  version: "1.2.0"
  lastUpdated: "2026-08-11"
description: KurocoとNuxt.js / Next.jsなどフロントエンドフレームワークの統合パターン。SSG / SSRでのコンテンツ表示、Nuxt / Next.jsアプリでのログイン画面・会員登録・認証状態管理の実装、XSS対策、KurocoFrontとサイト登録APIによるAI自動デプロイ（temp-upload、presigned URL、kuroco_front/deploy）をカバー。フロントエンドからのKuroco連携、認証状態の管理、静的生成・動的ルート、ビルドとデプロイの自動化に関する質問で使用。
---

# Kuroco フロントエンド統合パターン

Kuroco HeadlessCMSとNuxt.js/Next.jsなどのフロントエンドフレームワークの統合パターン、およびAI自動デプロイメント。

**ドキュメント参照**: `/kuroco-docs` スキルを使用してKuroco公式ドキュメントを検索・参照できます。

**チュートリアル**: フロントエンドのデプロイ手順やサンプルサイトの構築方法は [Kurocoサンプルサイトチュートリアル](https://kuroco.app/ja/docs/tutorials/kuroco-sample-site/) を参照してください。

## 目次

- [サポートフレームワーク](#サポートフレームワーク)
- [環境設定](#環境設定)
- [API設定の前提条件](#api設定の前提条件)
- [認証実装](#認証実装)
- [Nuxt.js統合](#nuxtjs統合) → 詳細は [references/nuxt.md](references/nuxt.md)
- [Next.js統合](#nextjs統合) → 詳細は [references/nextjs.md](references/nextjs.md)
- [AI自動デプロイ](#ai自動デプロイ) → 詳細は [references/ai-deployment.md](references/ai-deployment.md)

## サポートフレームワーク

| フレームワーク | バージョン | 推奨ユースケース |
|--------------|-----------|----------------|
| Vite + Vue 3 | Vue 3系 | シンプルなSPA（SEO不要のアプリ・ツール類）。最小構成で認証が素直 |
| Nuxt.js 3.x | Vue 3系 | SEOが必要なコンテンツサイト（SSGで静的HTML生成、推奨） |
| Nuxt.js 2.x | Vue 2系 | 既存プロジェクト |
| Next.js 13+ | React (App Router) | 新規Reactプロジェクト |
| Next.js (Pages) | React (Pages Router) | 既存Reactプロジェクト |

## 環境設定

### 環境変数

```bash
# .env.local
NUXT_PUBLIC_API_BASE=https://example.g.kuroco.app
NEXT_PUBLIC_API_BASE=https://example.g.kuroco.app
API_ID=1
```

### プロジェクト構成

**Nuxt.js:**
```
pages/
├── news/
│   ├── index.vue      # 一覧
│   └── [slug].vue     # 詳細 (Nuxt3)
├── login.vue
└── profile.vue
composables/
├── useAuth.ts
└── useApi.ts
```

**Next.js (App Router):**
```
app/
├── news/
│   ├── page.tsx       # 一覧
│   └── [slug]/page.tsx
├── login/page.tsx
└── profile/page.tsx
lib/
├── auth.ts
└── api.ts
```

## API設定の前提条件

### 1. セキュリティ設定（Cookie認証）

1. 管理画面 → API → セキュリティ → **Cookie**を選択
2. フロントエンドとAPIドメインをサブドメイン違いに設定
   - 例: `www.example.com` と `api.example.com`

### 2. CORS設定

管理画面: [API] → [セキュリティ] → [CORS設定]

```
CORS_ALLOW_ORIGINS:
  - http://localhost:3000
  - https://your-frontend-domain.com

CORS_ALLOW_CREDENTIALS: true

CORS_ALLOW_METHODS:
  - GET
  - POST
```

## 認証実装

### ログイン

```typescript
interface LoginResponse {
  grant_token: string
  status: number
  member_id: number
}

async function login(email: string, password: string): Promise<LoginResponse> {
  const response = await fetch(
    'https://example.g.kuroco.app/rcms-api/1/login',
    {
      method: 'POST',
      credentials: 'include',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email, password })
    }
  )

  if (!response.ok) {
    const error = await response.json()
    throw new Error(error.errors?.[0]?.message || 'ログインに失敗しました')
  }

  return response.json()
}
```

### ログアウト

```typescript
async function logout(): Promise<void> {
  await fetch('https://example.g.kuroco.app/rcms-api/1/logout', {
    method: 'POST',
    credentials: 'include'
  })
}
```

### ログイン状態の確認

```typescript
async function checkAuth(): Promise<ProfileResponse | null> {
  try {
    const response = await fetch(
      'https://example.g.kuroco.app/rcms-api/1/profile',
      { credentials: 'include' }
    )
    if (!response.ok) return null
    return response.json()
  } catch {
    return null
  }
}
```

### 会員登録

```typescript
async function signup(memberData: SignupData): Promise<void> {
  const response = await fetch(
    'https://example.g.kuroco.app/rcms-api/1/member/insert',
    {
      method: 'POST',
      credentials: 'include',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(memberData)
    }
  )

  if (!response.ok) {
    const error = await response.json()
    throw new Error(error.errors?.[0]?.message || '登録に失敗しました')
  }
}
```

## Nuxt.js統合

**詳細な実装例**: [references/nuxt.md](references/nuxt.md) を参照

クイックスタート（Nuxt 3）:

```typescript
// composables/useKurocoApi.ts
export function useKurocoApi() {
  const config = useRuntimeConfig()

  async function get<T>(endpoint: string, params?: Record<string, any>): Promise<T> {
    const query = params ? `?${new URLSearchParams(params)}` : ''
    return await $fetch<T>(
      `${config.public.apiBase}/rcms-api/${config.public.apiId}/${endpoint}${query}`,
      { credentials: 'include' }
    )
  }

  return { get }
}
```

## Next.js統合

**詳細な実装例**: [references/nextjs.md](references/nextjs.md) を参照

クイックスタート（App Router）:

```typescript
// lib/api.ts
export async function apiGet<T>(endpoint: string): Promise<T> {
  const response = await fetch(
    `${process.env.NEXT_PUBLIC_API_BASE}/rcms-api/1/${endpoint}`,
    { credentials: 'include', cache: 'no-store' }
  )
  if (!response.ok) throw new Error(`API Error: ${response.status}`)
  return response.json()
}
```

## KurocoFront統合

KurocoFrontはKurocoが提供するフロントエンドホスティングサービス（静的ホスティング + CDN）。
利用するには `kuroco_front.json` をビルド出力のルートに配置する（Nuxt 3は `public/`、Nuxt 2は `static/`、Viteは `public/` 配下に置くとビルド時にルートへコピーされる）。

```json
// kuroco_front.json（SPA配信の例）
{
  "rewrites": [
    { "source": ".*", "destination": "/index.html" }
  ],
  "redirects": [],
  "basic": [],
  "ip_restrictions": []
}
```

`rewrites` のほかBasic認証・IPアドレス制限も設定可能（Basic認証のパスワードはプレーンテキストのため、公開リポジトリでは注意）。

デプロイ方法は2通り:
- **GitHub連携**: 管理画面 [KurocoFront] → GitHubリポジトリ連携（push時にGitHub Actionsでビルド・デプロイ）
- **AI自動デプロイ**: [references/ai-deployment.md](references/ai-deployment.md)（サイト登録→ビルド→アップロード→デプロイ）

## 注意事項

### サードパーティCookie問題（SPAのCookie認証）

フロントエンドとAPIが別ドメイン（例: `www.example.com` と `{site_key}.g.kuroco.app`）の場合、
SafariのITP等によりクロスサイトCookieがブロックされ、Cookie認証が動作しません。回避策は2つ:

**回避策1: 同一親ドメインに揃える（Cookie認証を続ける場合）**

APIに独自ドメイン（例: `api.example.com`）を設定し、フロント（`www.example.com`）と親ドメインを揃えるとCookieがファーストパーティ扱いになります。
設定: 管理画面 [独自ドメイン/TLS証明書] でAPIドメインを登録 → [アカウント設定] でAPIベースURLを更新。

> **Safariの7日間Cookie上限に注意**: 親ドメインを揃えても、SafariはCNAMEクローキング対策により
> この構成のCookie有効期限を7日に制限します。毎日使うツールでは実質問題ありませんが、
> ログイン頻度が低いサイトではSafariユーザーが7日で再ログインになります。

**回避策2: 動的アクセストークン認証に切り替える（SPAで確実な方法）**

アクセストークンはCookieではなく `X-RCMS-API-ACCESS-TOKEN` リクエストヘッダーで送るため、
ITP・サードパーティCookie制限の対象外です。長期ログイン保持が必要なSPA・クロスドメイン構成ではこちらを推奨。

1. APIセキュリティを「動的アクセストークン」に設定し、`token` エンドポイント（`Login::token`）を作成
2. ログイン: `login` → `grant_token` 取得 → `token` にPOSTして `access_token`（+ `refresh_token`）取得
3. 以降のリクエストに `X-RCMS-API-ACCESS-TOKEN: {access_token}` ヘッダーを付与
4. 期限切れ時は `refresh_token` を `token` エンドポイントに送って再発行（`access_token_lifespan` / `refresh_token_lifespan` で期間設定）

> トークンをlocalStorageに保存する場合はXSS対策（後述のHTMLサニタイズ等）を徹底すること。

**開発時（localhost）**: 開発サーバーのプロキシ（Viteの `server.proxy` 等）でAPIを同一オリジンに見せると、ブラウザのCookie制限を受けずに開発できます。

### HTMLサニタイズ

`v-html` や `dangerouslySetInnerHTML` を使用する際はXSSに注意:

```typescript
import DOMPurify from 'dompurify'
const sanitizedHtml = DOMPurify.sanitize(htmlContent)
```

## AI自動デプロイ

AIがKurocoサイトの登録からフロントエンドのビルド・デプロイまでを自動実行します。

**詳細なワークフロー**: [references/ai-deployment.md](references/ai-deployment.md) を参照

### デプロイの流れ

1. 認証確認（whoami）
2. ユーザー確認（デプロイ先、モード）
3. サイト登録（新規の場合）
4. フロントエンドビルド（nuxt generate / next build / vite build）
5. アーティファクトアップロード（署名付きURL → S3）
6. デプロイ実行（KurocoFront）

### 関連リファレンス

- [references/ai-deployment.md](references/ai-deployment.md) - デプロイワークフロー全体
- [references/schemas.md](references/schemas.md) - パラメータリファレンス
- [references/site-registration.md](references/site-registration.md) - サイト登録API詳細
- [references/temp-upload.md](references/temp-upload.md) - 一時アップロードAPI詳細
- [references/deploy.md](references/deploy.md) - デプロイAPI詳細

---

## 関連スキル

- `/kuroco-api-content` - API設計・認証パターン、コンテンツCRUD操作
- `/kuroco-admin-mcp` - Admin MCP経由の管理操作

## 関連ドキュメント

- `../kuroco-docs/docs/tutorials-frontend-1.md`（`integrate-kuroco-with-nuxt`） - Nuxt.js統合
- `../kuroco-docs/docs/tutorials-auth-member-2.md`（`integrate-login`） - ログイン実装
- `../kuroco-docs/docs/tutorials-auth-member-4.md`（`signup`） - 会員登録
- `../kuroco-docs/docs/tutorials-misc.md`（`beginners-guide`） - ビギナーズガイド
- `../kuroco-docs/docs/tutorials-frontend-1.md`（`corporate-sample-site-to-ssg`） - SSG対応
- [Kurocoサンプルサイトチュートリアル](https://kuroco.app/ja/docs/tutorials/kuroco-sample-site/) - サンプルサイトの構築・デプロイ手順
