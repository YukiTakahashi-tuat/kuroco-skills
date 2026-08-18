---
name: kuroco-frontend-integration
metadata:
  author: Diverta inc.
  version: "2.1.3"
  lastUpdated: "2026-08-14"
description: Kurocoを使うフロントエンドの実装先選択と統合パターン。Claude Codeでは別指定がなければKurocoFrontを使い、Codexの新規構築ではKurocoFrontとCodex Sitesの特徴・現在の制約を比較してユーザーに選んでもらう。既存サイト変更では現在の実装先を維持する。Vite / Nuxt.js / Next.js、SPA / SSG / SSR、認証状態管理、Cookie・動的アクセストークン、CORS、XSS対策、公開後確認を扱う。
---

# Kuroco フロントエンド統合パターン

Kuroco HeadlessCMSとフロントエンドを統合し、実行中のクライアントとサイトの用途に合う実装先へ公開する。

**ドキュメント参照**: `/kuroco-docs` スキルを使用してKuroco公式ドキュメントを検索・参照できます。

**チュートリアル**: フロントエンドのデプロイ手順やサンプルサイトの構築方法は [Kurocoサンプルサイトチュートリアル](https://kuroco.app/ja/docs/tutorials/kuroco-sample-site/) を参照してください。

## 最初に実装先を決める

まず新規構築か既存サイト変更かを判定し、現在の実行クライアントがCodexかClaude Codeかを確認する。

| 条件 | 動作 |
|---|---|
| 既存サイト変更 | 現在のホスティング先を維持する。ユーザーが移行を依頼した場合だけ選び直す |
| Claude Codeで新規構築 | ユーザーから別指定がなければ、質問せずKurocoFrontへ進む |
| Codexで新規構築 | データ構造、API、認証、秘密情報要件を確定した後、実装前にKurocoFrontとCodex Sitesを比較し、ユーザーに選んでもらう |

Codexで比較する際は、次の要点を短く提示する。

- **KurocoFront**: 継続運用、一般公開、Kuroco API・認証を含む本番サイト向け。
- **Codex Sites**: 試作、短期検証、ChatGPTワークスペース内でのレビューに向く。機能、共有範囲、API接続可否は変化し得るため、その時点で利用可能なSitesスキルと公式情報を確認する。
- 特権トークン、サーバー側秘密情報、書き込み権限、複雑な認証が必要なら、Codex Sitesから実APIへ接続しない。モックのみで試すかKurocoFrontを選ぶ。

選択後は該当するreferenceだけを読む。

- KurocoFront: [references/kuroco-front.md](references/kuroco-front.md)
- Codex Sites: [references/codex-sites.md](references/codex-sites.md)

選択を得るまでは実装を開始しない。比較を「今後決める事項」の一覧に置くだけで終えず、計画の末尾で「KurocoFrontとCodex Sitesのどちらで進めますか」と直接質問する。判断材料が不足している場合は、不足項目と影響を示して設計へ戻る。

## 目次

- [サポートフレームワーク](#サポートフレームワーク)
- [環境設定](#環境設定)
- [API設定の前提条件](#api設定の前提条件)
- [認証実装](#認証実装)
- [Nuxt.js統合](#nuxtjs統合) → 詳細は [references/nuxt.md](references/nuxt.md)
- [Next.js統合](#nextjs統合) → 詳細は [references/nextjs.md](references/nextjs.md)
- [KurocoFront統合](#kurocofront統合)
- [実装先別reference](#最初に実装先を決める)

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

### デプロイ方法

KurocoFrontへのデプロイは2通りある:

#### 方法1: GitHub連携（継続的な運用向け）

管理画面 [KurocoFront] → GitHubリポジトリ連携。push時にGitHub Actionsでビルドされ、成果物（zip）がKurocoFrontへデプロイされる。
手順の詳細は `/kuroco-docs` の `connect-to-github-with-kuroco-front` を参照。

#### 方法2: Admin MCPからの直接デプロイ（AIエージェント・ワンショット向け）

GitHubリポジトリなしで、ビルド成果物のzipを直接デプロイできる。Admin MCPの `services` バンドル
（`/x/services` を含むスコープ、または `/x/all`）に以下のツールがある（正確な名前・スキーマは必ず `tools/list` で確認）:

| ツール | 用途 |
|--------|------|
| `Files-create_temp_upload_url` | zipのアップロード先（プリサインドPUT URL）を発行 |
| `KurocoFront-deploy` | アップロード済みzipをデプロイ（非同期・キュー投入） |
| `KurocoFront-history` | デプロイ履歴の取得・完了確認 |
| `KurocoFront-generate_deploy_token` | CI用の短命Bearerトークン発行（デフォルト30分、最長1時間。`mcp:admin` スコープ必須） |

**デプロイ前の確認（上書き注意）**: 1つのドメインで公開されるのは**現行デプロイ1つだけ**で、
新しいデプロイは既存の公開内容を置き換える。デプロイ前に `KurocoFront-history`（`current_flg: "1"`）で
既存デプロイの有無を確認し、上書きになる場合はユーザーに確認を取る。
確認が取れない場合は `is_preview: true` のプレビューデプロイに留めること。

**手順**:

1. **ビルド**: `nuxt generate` / `vite build` 等。ビルド出力のルートに `kuroco_front.json` があることを確認
2. **zip化**: ビルド出力ディレクトリの**中身**をzipのルートにする（`cd dist && zip -r ../dist.zip .`）
3. **アップロード先の発行**: `Files-create_temp_upload_url` を呼ぶ。`file_size`（バイト数）と `ext: "zip"` の宣言が必須。返却された `presigned_url` にzipの生バイトをPUTする
4. **デプロイ実行**: `KurocoFront-deploy` を呼ぶ。`artifact_url` に手順3のレスポンスの `url`（または `short_url`）を渡す
   - `artifact_url` は **Kuroco Filesストレージ上のURLのみ**受け付ける（第三者ホストのURLや `kuroco-file:` 参照は不可）
   - `domain` 省略時はサイト設定から自動解決（`site_url` → `site_url2` → `{site_key}.g.kuroco-front.app` の順）。指定する場合もこのいずれかに一致する必要がある
   - `is_preview: true` を渡すとステージ環境へのプレビューデプロイになり、レスポンスに `stage_url` が返る。**本番反映前にプレビューで確認するのを推奨**
   - `hash` は任意（7文字以上の英数字。省略時は自動生成）
5. **完了確認**: レスポンスは `status: "accepted"`（キュー投入・非同期）。`KurocoFront-history`（`current_flg: "1"` で現行デプロイに絞り込み）で反映を確認する

**必要権限**: `KurocoFront-*` は管理メンバーの `kuroco_front/update` 権限、`Files-*` は `files/update` 権限が必要。

**関連ツール**（`site` モジュールスコープ側）:

- `kuroco_front_history-list` — デプロイ履歴の一覧（読み取り）
- `kuroco_front-clear_cache` — KurocoFront CDNキャッシュのクリア
- `kuroco_front_token-list` / `kuroco_front_token-create` / `kuroco_front_token-delete` — KurocoFront APIトークン管理

同じ機能はREST APIとしても利用できる（`KurocoFront::deploy` / `KurocoFront::history` モデルをエンドポイント登録）。
CIから定常的にデプロイする場合は GitHub連携、または `client_credentials` クライアント（`/kuroco-admin-mcp` 参照）を使い、
`KurocoFront-generate_deploy_token` の都度発行は単発のデプロイに限る。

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
