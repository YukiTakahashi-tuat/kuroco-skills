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
│  0. 認証確認 ───→ whoami でセッション検証                        │
│          ↓                                                       │
│  1. ユーザー確認 ───→ AskUserQuestion                            │
│          ↓                                                       │
│  2. サイト登録 ───→ mng_api (model=Api, method=add_site)        │
│          ↓                                                       │
│  3. フロントエンドビルド ───→ npm run build / nuxt generate     │
│          ↓                                                       │
│  4. アーティファクトアップロード                                  │
│     4a. 署名付きURL取得 ───→ mng_api (javascript_tool)          │
│     4b. S3アップロード ───→ curl (Bash)                         │
│          ↓                                                       │
│  5. デプロイ実行 ───→ mng_api (model=KurocoFront, method=deploy)│
│          ↓                                                       │
│  6. 完了 ───→ stage_url or production_url                       │
└─────────────────────────────────────────────────────────────────┘
```

## 前提条件

### 必須環境

- **claude-in-chrome MCP** が利用可能であること（未設定の場合は下記 Step 0-0 で案内）
- ユーザーが **Kuroco管理画面** （`https://{site_key}.g.kuroco-mng.app`）に **ログイン済み** であること
- ログインユーザーがサイト登録・デプロイの **操作権限** を持っていること

> **注意**: すべての操作はログイン中ユーザーの権限で実行されます。権限が不足している場合、個別のAPI呼び出しで403エラーが返ります。

---

## 認証確認フロー

**すべてのデプロイ操作の前に必ず実行すること。**

### Step 0-0: claude-in-chrome MCP の確認

このスキルは `mcp__claude-in-chrome__*` ツール群に依存する。操作開始前に、`mcp__claude-in-chrome__tabs_context_mcp` を呼び出して利用可能か確認する。

- **成功した場合** → Step 0-1 へ進む
- **ツールが見つからない / 接続エラーの場合** → ユーザーにセットアップを案内:

```
ブラウザ操作に必要な claude-in-chrome MCP が利用できません。
以下の手順でセットアップしてください。

【必要なもの】
1. Google Chrome または Microsoft Edge
2. Claude in Chrome 拡張機能（v1.0.36以上）
   → Chrome Web Store からインストール:
   https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn
3. Claude Code v2.0.73 以上

【有効化の手順】
- Claude Code セッション内で `/chrome` を実行
- または `claude --chrome` で起動

セットアップ完了後、もう一度お試しください。
```

> **注意**: Chrome連携は Anthropic の直接プラン（Pro, Max, Teams, Enterprise）が必要です。サードパーティプロバイダ経由では利用できません。

### Step 0-1: 対象サイトの特定

`mcp__claude-in-chrome__tabs_context_mcp` を呼び出し、URLパターン `*.g.kuroco-mng.app` に一致するタブを探す。

- **タブが1つ見つかった場合** → そのタブのURLからベースURL（`https://{site_key}.g.kuroco-mng.app`）を取得
- **複数のKurocoタブが見つかった場合** → どのサイトを操作するかユーザーに確認
- **タブが見つからない場合** → `AskUserQuestion` ツールでサイトキーまたは管理画面URLを確認

### Step 0-2: 認証チェック（whoami）

`mcp__claude-in-chrome__javascript_tool` で以下を実行:

```javascript
(async () => {
  const r = await fetch('/direct/rcms_api/mng_api/?MODE=whoami', {credentials:'include'});
  const d = await r.json();
  return JSON.stringify({status: r.status, ok: r.ok, member_id: d.member_id, name: (d.name2 || '') + ' ' + (d.name1 || ''), group_ids: d.group_ids});
})();
```

### Step 0-3: 認証失敗時の対応

401または403が返った場合:
1. ユーザーにログインが必要な旨を伝える
2. ログインURL: `{base_url}/management/login/login/`
3. ユーザーがログインするまで待機
4. ログイン後に再度認証チェック

### 操作中のセッション切れ

複数ステップの操作中に401/403が発生した場合:
1. **即座に操作を停止**
2. どこまで成功したかをユーザーに報告
3. 再認証を案内
4. 再認証後、未完了の操作から再開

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

> **確認**: サイト登録は新規サイトを作成する操作です。実行前にユーザーに確認してください。

```javascript
// mcp__claude-in-chrome__javascript_tool で実行
(async () => {
  const siteKey = '{site_key}'; // ユーザー指定または generateSiteKey() で自動生成
  const r = await fetch('/direct/rcms_api/mng_api/?model=Api&method=add_site', {
    method: 'POST',
    credentials: 'include',
    headers: {'Content-Type': 'application/json'},
    body: JSON.stringify({
      site_key: siteKey,
      company_nm: '{company_name}',
      email: '{admin_email}',
      release_level: 100
    })
  });
  const data = await r.json();
  return JSON.stringify({status: r.status, messages: data.messages, data: data.data});
})();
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

### Step 4: アーティファクトアップロード（ハイブリッド）

詳細: [references/temp-upload.md](references/temp-upload.md)

ブラウザの `javascript_tool` からはローカルファイルを読み取れないため、署名付きURL取得とファイルアップロードを分離する。

#### Step 4a: 署名付きURL取得（javascript_tool）

```javascript
// mcp__claude-in-chrome__javascript_tool で実行
(async () => {
  const r = await fetch('/direct/rcms_api/mng_api/?model=Files&method=temp_upload_url', {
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

#### Step 4b: S3にアップロード（curl / Bash）

```bash
# Bashツールで実行
curl -X PUT \
  -H "Content-Type: application/zip" \
  --data-binary @artifact.zip \
  "{presigned_url}"
```

> `{presigned_url}` はStep 4aで取得した値に置換。URLにクエリパラメータが含まれるため、必ずダブルクォートで囲む。

Step 4aで取得した `url` を次のデプロイステップで `artifact_url` として使用する。

---

### Step 5: デプロイ実行

詳細: [references/deploy.md](references/deploy.md)

> **確認**: デプロイは本番環境に影響する操作です。**実行前に必ずユーザーに確認**してください。

```javascript
// mcp__claude-in-chrome__javascript_tool で実行
(async () => {
  const r = await fetch('/direct/rcms_api/mng_api/?model=KurocoFront&method=deploy', {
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

---

## エラーハンドリング

| エラー | 原因 | 対処 |
|-------|------|------|
| 401/403 | セッション切れ/権限不足 | 再ログインを案内、権限を確認 |
| 400 site_key already exists | site_key重複 | 別のsite_keyを使用 |
| 400 artifact_url must use HTTPS | HTTP URL | HTTPS URLを使用 |
| 400 param:hash must be at least 7 characters | hash短い | 7文字以上の英数字 |
| 400 param:domain is invalid | ドメイン不正 | サイト設定のドメインを確認 |
| Network Error | タブが別ドメイン | Kurocoドメインのタブで実行しているか確認 |

---

## セキュリティ注意事項

- **Cookie値を表示・ログ出力しないこと** — セッション情報の漏洩防止
- **`document.cookie`でのトークン抽出は禁止** — HttpOnlyで取得不可かつ不要
- **変更操作は必ずユーザー確認後に実行** — サイト登録・デプロイは取り消しが困難
- **認証情報をjavascript_toolの出力に含めない** — ヘッダーやCookieの内容を返さない

## javascript_tool 使用上の注意

- 返却値は必要最小限に絞る（ID・ステータス・URL等のみ抽出）
- fetch()の生レスポンスをそのまま返さない（Cookie関連データ混入の可能性）
- レスポンスが大きい場合は必要フィールドのみ `JSON.stringify` で抽出

---

## 関連スキル

- `/kuroco-mng-api-browser` - 管理API（mng_api）の操作
- `/kuroco-frontend-integration` - フロントエンドビルド（Nuxt/Next.js）のパターン

## 関連ドキュメント

- [references/schemas.md](references/schemas.md) - パラメータリファレンス
- [references/site-registration.md](references/site-registration.md) - サイト登録API詳細
- [references/temp-upload.md](references/temp-upload.md) - 一時アップロードAPI詳細
- [references/deploy.md](references/deploy.md) - デプロイAPI詳細
