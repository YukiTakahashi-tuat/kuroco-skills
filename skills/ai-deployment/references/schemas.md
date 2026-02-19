# Kuroco AI Deployment Schemas

すべてのAPIで使用するZodスキーマ定義。

## 共通

### API Error

```typescript
import { z } from 'zod'

export const ApiErrorSchema = z.object({
  errors: z.array(z.object({
    code: z.string().optional(),
    message: z.string(),
  })),
})

export type ApiError = z.infer<typeof ApiErrorSchema>
```

---

## Site Registration

### Site Key

```typescript
export const SiteKeySchema = z.string()
  .min(3, '3文字以上必要です')
  .max(20, '20文字以下にしてください')
  .regex(
    /^[a-z0-9][a-z0-9-]*[a-z0-9]$/,
    '英小文字・数字・ハイフンのみ（先頭末尾はハイフン不可）'
  )
```

### Add Site Request

```typescript
export const AddSiteRequestSchema = z.object({
  // 必須フィールド
  site_key: SiteKeySchema
    .describe('サイト識別子（URLの一部になる）')
})

export type AddSiteRequest = z.infer<typeof AddSiteRequestSchema>
```

### Add Site Response

```typescript
export const AddSiteResponseSchema = z.object({
  messages: z.array(z.string())
    .optional()
    .describe('成功メッセージ'),
  errors: z.array(z.object({
    code: z.string().optional(),
    message: z.string(),
  }))
    .optional()
    .describe('エラーメッセージ'),
  data: z.object({
    site_id: z.number()
      .describe('作成されたサイトID'),
    site_key: z.string()
      .describe('サイトキー'),
    api_url: z.string()
      .url()
      .describe('APIベースURL'),
  })
    .optional()
    .describe('作成されたサイト情報'),
})

export type AddSiteResponse = z.infer<typeof AddSiteResponseSchema>
```

---

## Temp Upload

### Temp Upload Response

```typescript
export const TempUploadResponseSchema = z.object({
  presigned_url: z.string()
    .url()
    .describe('PUT用署名付きURL（このURLにファイルをアップロード）'),

  file_id: z.string()
    .describe('ファイル識別子（S3キー: files/temp/kuroco/{uuid}）'),

  url: z.string()
    .url()
    .describe('アップロード後のGET用署名付きURL（デプロイAPIに渡す）'),

  expiration: z.string()
    .describe('有効期限（ISO形式: YYYY-MM-DD HH:mm:ss）'),

  expiration_unix: z.number()
    .describe('有効期限（Unixタイムスタンプ）'),
})

export type TempUploadResponse = z.infer<typeof TempUploadResponseSchema>
```

---

## Deploy

### Deploy Request

```typescript
export const DeployRequestSchema = z.object({
  artifact_url: z.string()
    .url()
    .refine(url => url.startsWith('https://'), {
      message: 'artifact_urlはHTTPS必須',
    })
    .describe('デプロイするアーティファクト（ZIP）のURL'),

  domain: z.string()
    .optional()
    .describe('ターゲットドメイン（省略時はサイト設定から自動決定）'),

  hash: z.string()
    .min(7, '7文字以上必要')
    .regex(/^[0-9a-zA-Z]+$/, '英数字のみ')
    .optional()
    .describe('デプロイメント識別ハッシュ（省略時は自動生成）'),

  is_preview: z.boolean()
    .default(false)
    .describe('プレビューデプロイメントの場合はtrue'),
})

export type DeployRequest = z.infer<typeof DeployRequestSchema>
```

### Deploy Response

```typescript
export const DeployResponseSchema = z.object({
  status: z.literal('accepted')
    .describe('リクエスト受付状態'),

  message: z.string()
    .describe('メッセージ'),

  domain: z.string()
    .describe('デプロイ先ドメイン'),

  hash: z.string()
    .describe('生成されたデプロイメントハッシュ（タイムスタンプ付き）'),

  artifact_hash: z.string()
    .describe('アーティファクト追跡用ハッシュ'),

  stage_url: z.string()
    .url()
    .optional()
    .describe('プレビューURL（is_preview=trueの場合のみ）'),
})

export type DeployResponse = z.infer<typeof DeployResponseSchema>
```

---

## ユーティリティ関数

### site_key 自動生成

```typescript
/**
 * 一意のsite_keyを自動生成
 * 形式: proj-{timestamp4文字}{random4文字}
 * 例: "proj-abc1d2e3"
 */
export function generateSiteKey(): string {
  const timestamp = Date.now().toString(36)
  const random = Math.random().toString(36).substring(2, 6)
  return `proj-${timestamp.slice(-4)}${random}`
}
```

### デプロイハッシュ生成

```typescript
/**
 * デプロイメント識別ハッシュを生成
 * 形式: {baseHash7文字}{timestamp7文字}
 */
export function generateDeployHash(hash?: string): string {
  const baseHash = hash
    ? hash.slice(0, 7)
    : Math.random().toString(36).slice(2, 9)

  // 50年分を引いた時間の16進数（CNAMEサブドメイン63文字制限対応）
  const timestamp = (Math.floor(Date.now() / 1000) - 50 * 365 * 24 * 60 * 60)
    .toString(16)

  return baseHash + timestamp
}
```
