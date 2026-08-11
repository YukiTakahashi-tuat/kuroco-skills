# モックデータ契約とAPI切り替えパターン

フェーズ1のモックデータを**Kuroco APIの実レスポンス形（契約）**で作るためのリファレンス。
この契約を守ると、フェーズ4は「クライアント層の実装差し替え + .env設定」だけで完了する。

## 原則

1. **モックはレスポンス全体の形を再現する**（`list` の配列だけ持たない。`pageInfo` も含める）
2. **UIはクライアント層のマッパーを通した「アプリ用の型」だけを見る**。`ext_col_01` のような
   生のフィールド名をUIコンポーネントに書かない（拡張項目の番号はバックエンド構築後に確定するため）
3. **フィールドの過不足はマッパーで吸収する**。実接続時に画面差分が出たら、直すのはマッパーだけ

## Kuroco APIレスポンス契約

> 外形（`{ list, pageInfo }` / `{ details }`）はモデル・オペレーションで決まる仕様で、サイトによって変わらない。
> 変わるのはカラム絞り込みと拡張項目の割当。フェーズ3の完了後、**Admin MCP の読み取りツールで**
> エンドポイント定義とコンテンツ定義を取得し、モック側を実物に合わせて訂正すること
> （マッパーで差分を隠さない）。ブラウザでの確認手順は取らない。

### 一覧（Topics::list）

```json
{
  "list": [
    {
      "topics_id": 1,
      "subject": "タイトル",
      "contents": "<p>本文HTML</p>",
      "ymd": "2026-08-01",
      "contents_type": 1,
      "contents_type_nm": "カテゴリ名",
      "ext_col_01": "拡張項目の値",
      "ext_col_02": { "url": "https://.../image.jpg", "desc": "画像説明" }
    }
  ],
  "pageInfo": {
    "totalCnt": 100,
    "perPage": 10,
    "totalPageCnt": 10,
    "pageNo": 1
  }
}
```

### 詳細（Topics::details）

```json
{
  "details": {
    "topics_id": 1,
    "subject": "タイトル",
    "contents": "<p>本文HTML</p>",
    "ymd": "2026-08-01",
    "ext_col_01": "..."
  }
}
```

### 拡張項目のAPIレスポンス形（型別）

| フィールド型 | レスポンス例 |
|-------------|-------------|
| text / textarea / wysiwyg | `"ext_col_01": "値"` |
| number | `"ext_col_02": 100` |
| date | `"ext_col_03": "2026-08-01"` |
| select（単一） | `"ext_col_04": "選択肢キー"` |
| checkbox（複数） | `"ext_col_05": ["a", "b"]` |
| image / file | `"ext_col_06": { "id": "...", "url": "https://...", "desc": "" }` |
| link | `"ext_col_07": { "url": "https://...", "title": "リンク名" }` |
| relation | `"ext_col_08": { "topics_id": 123, "subject": "参照先タイトル" }` |

### 認証（Authentication）

```json
// POST /login （Cookie認証: credentials: 'include' が必須）
{ "grant_token": "...", "status": 0, "member_id": 123 }

// GET /profile （ログイン状態確認。未ログインは 401/403）
{ "member_id": 123, "email": "user@example.com", "name1": "姓", "name2": "名" }
```

**動的アクセストークン認証の場合**（クロスドメインSPAで推奨）: `login` で取得した `grant_token` を
`token` エンドポイントにPOSTして `access_token`（+ `refresh_token`）を取得し、以降のリクエストに
`X-RCMS-API-ACCESS-TOKEN: {access_token}` ヘッダーを付与する（`credentials: 'include'` は不要）。
モック時は認証ヘッダーの有無を無視してよいが、クライアント層にはヘッダー付与の分岐を最初から入れておく。

### お気に入り（Favorite）・コメント（Comment）・フォーム（InquiryMessage）

```json
// GET /favorites （Favorite::list。module_id = topics_id）
{ "list": [ { "module_type": "topics", "module_id": 1 } ], "pageInfo": { "totalCnt": 2 } }

// POST /favorites/insert  body: { "module_type": "topics", "module_id": 1 }
// POST /comments/insert   body: { "module_type": "topics", "module_id": 1, "comment": "..." }
// POST /form/send         body: フォーム項目（フォーム定義に依存）
```

### エラーレスポンス

```json
{ "errors": [ { "code": "...", "message": "エラーメッセージ" } ], "x-rcms-request-id": "..." }
```

主要コード: 401（未認証）/ 403（権限・CORS）/ 404 / 429（流量制限）。
モックにも「0件」「エラー」のフィクスチャを1つずつ用意すると、実接続前に空状態・エラー表示を確認できる。

## 実装パターン: Vite + Vue 3（SPA・シンプルなアプリの既定）

```
src/lib/kuroco/types.ts      # アプリ用の型（Article等）
src/lib/kuroco/mappers.ts    # 生レスポンス → アプリ用の型
src/lib/kuroco/client.ts     # 切り替えの入口（これだけをUIから使う）
src/lib/kuroco/mock/articles.ts  # Kurocoレスポンス形のフィクスチャ
```

```typescript
// src/lib/kuroco/client.ts — モック/実APIの切り替え
const USE_MOCK = import.meta.env.VITE_USE_MOCK === 'true'
const API_BASE = import.meta.env.VITE_KUROCO_API_BASE ?? ''

export async function fetchArticles(page = 1) {
  const raw = USE_MOCK
    ? (await import('./mock/articles')).articleList
    : await fetch(
        `${API_BASE}/rcms-api/1/articles?pageID=${page}&cnt=10`,
        { credentials: 'include' }  // トークン認証なら headers: { 'X-RCMS-API-ACCESS-TOKEN': token } に置き換え
      ).then(r => r.json())
  return { articles: raw.list.map(toArticle), pageInfo: raw.pageInfo }
}
```

```bash
# .env — フェーズ1
VITE_USE_MOCK=true
# .env — フェーズ4（切り替えはこの2行の変更のみ）
VITE_USE_MOCK=false
VITE_KUROCO_API_BASE=https://{site_key}.g.kuroco.app
```

開発時にCookie認証を使う場合は `vite.config.ts` の `server.proxy` でAPIを同一オリジンに見せると
ブラウザのCookie制限を受けない。デプロイは `vite build` → `dist/` を KurocoFront へ
（SPA用 `kuroco_front.json` の rewrites 設定は `/kuroco-frontend-integration` 参照）。

## 実装パターン: Nuxt 3

```
composables/useKurocoApi.ts   # 切り替えの入口（これだけをUIから使う）
lib/kuroco/types.ts           # アプリ用の型（Article等）
lib/kuroco/mappers.ts         # 生レスポンス → アプリ用の型
lib/kuroco/mock/articles.ts   # Kurocoレスポンス形のフィクスチャ
```

```typescript
// lib/kuroco/types.ts — UIが使う型（Kurocoの生フィールド名を出さない）
export interface Article {
  id: number
  title: string
  body: string
  date: string
  imageUrl: string | null
}

// lib/kuroco/mappers.ts — ext_col の対応はここに集約
export const toArticle = (raw: any): Article => ({
  id: raw.topics_id,
  title: raw.subject,
  body: raw.contents,
  date: raw.ymd,
  imageUrl: raw.ext_col_01?.url ?? null,  // バックエンド構築後に番号を確定
})

// composables/useKurocoApi.ts — モック/実APIの切り替え
export const useArticles = (page = 1) => {
  const config = useRuntimeConfig()
  return useAsyncData(`articles-${page}`, async () => {
    const raw = config.public.useMock
      ? await import('~/lib/kuroco/mock/articles').then(m => m.articleList)
      : await $fetch<any>(`${config.public.kurocoApiBase}/rcms-api/1/articles`, {
          params: { pageID: page, cnt: 10 },
          credentials: 'include',
        })
    return { articles: raw.list.map(toArticle), pageInfo: raw.pageInfo }
  })
}
```

```bash
# .env — フェーズ1
NUXT_PUBLIC_USE_MOCK=true
# .env — フェーズ4（切り替えはこの2行の変更のみ）
NUXT_PUBLIC_USE_MOCK=false
NUXT_PUBLIC_KUROCO_API_BASE=https://{site_key}.g.kuroco.app
```

## 実装パターン: Next.js

```typescript
// lib/kuroco/client.ts
const USE_MOCK = process.env.NEXT_PUBLIC_USE_MOCK === 'true'
const API_BASE = process.env.NEXT_PUBLIC_KUROCO_API_BASE ?? ''

export async function fetchArticles(page = 1) {
  const raw = USE_MOCK
    ? (await import('./mock/articles')).articleList
    : await fetch(
        `${API_BASE}/rcms-api/1/articles?pageID=${page}&cnt=10`,
        { credentials: 'include' }
      ).then(r => r.json())
  return { articles: raw.list.map(toArticle), pageInfo: raw.pageInfo }
}
```

## フェーズ4: 切り替え手順と検証

1. `.env` を実API設定に変更（上記）
2. フェーズ2で**モックと同じ内容のサンプルコンテンツを投入してある**ので、全画面でモック時と同じ表示になることを確認する
3. 差分が出たら **Admin MCP で取得したエンドポイント定義・コンテンツ定義**とモックを比較し、**モック側を実物に合わせて訂正**する（マッパーで吸収して隠さない）
   - 典型例: 拡張項目の番号ずれ（`ext_col_01` → `ext_col_02`）、画像フィールドがオブジェクトだった、カテゴリが `contents_type_nm` で返る
4. CORSエラー（403 / ブラウザのCORSエラー）が出たら `/kuroco-api-content` のCORS設定を確認（オリジン許可、Cookie認証なら `Allow-Credentials: true`）
5. 確認後、モックのフィクスチャは削除せず残してよい（開発・テスト用に `USE_MOCK=true` で引き続き使える）
