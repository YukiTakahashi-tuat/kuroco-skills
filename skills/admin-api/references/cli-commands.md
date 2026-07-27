# CLI コマンドリファレンス

## グローバルオプション

| オプション | 説明 |
|-----------|------|
| `--json` | JSON形式で出力（AI agent・パイプ処理向け） |
| `--verbose` | HTTPリクエスト/レスポンスの詳細をstderrに出力 |

---

## login

認証してセッションを保存。

```bash
kuroco-admin login --url https://example.g.kuroco-mng.app
```

**オプション:**
- `--url <url>` (必須): Kuroco管理画面のURL

**動作:**
1. メールアドレスとパスワードを対話的に入力
2. `/management/login/login/` にPOST
3. セッションCookieを `~/.kuroco-admin/cookies.txt` に保存（mode 0o600）
4. 設定を `~/.kuroco-admin/config.json` に保存（mode 0o600）
5. `whoami` で認証を確認

---

## whoami

現在のセッション情報を表示。

```bash
kuroco-admin whoami --json
```

**レスポンス:**
```json
{
  "success": true,
  "data": {
    "member_id": 123,
    "name1": "太郎",
    "name2": "山田",
    "group_ids": [1, 2],
    "expiresAt": "2026-03-05T00:00:00+09:00",
    "status": "ok"
  },
  "errors": []
}
```

---

## discover

利用可能なモジュール・コントローラ・サービスを一覧。

```bash
# 全モジュール
kuroco-admin discover --json

# 特定モジュールのみ
kuroco-admin discover --mt topics --json
```

**オプション:**
- `--mt <module>` (任意): モジュールでフィルタ

**レスポンス:**
```json
{
  "success": true,
  "data": {
    "modules": [
      {
        "mt": "topics",
        "controllers": [
          { "ct": "topics_list", "url": "..." },
          { "ct": "topics_edit", "url": "..." }
        ]
      }
    ],
    "services": [...]
  },
  "errors": []
}
```

---

## help (schema)

コントローラ/サービスのスキーマ取得。

```bash
# コントローラのスキーマ
kuroco-admin help topics/topics_edit --json

# サービスのスキーマ
kuroco-admin help Email/send --json
```

**引数:**
- `[target]`: `module/controller` 形式（例: `topics/topics_edit`）。大文字開始の `Model/method` 形式（例: `Email/send`）はサービスのスキーマ取得に使用。

> **注意:** `exec` でのAPI実行では常に `mt/ct` 形式（小文字）を使用すること。`model/method` 形式はHTMLが返却される場合がある。`help`（スキーマ取得）ではどちらの形式も安全に使用可能。

**レスポンス:**
JSON Schema形式で `data.request.properties` にフィールド定義、`data.request.required` に必須フィールドが含まれる。

**ext_colを含むスキーマ:**

`help` コマンドは追加パラメータを受け付けないため、ext_colが必要な場合は `exec` で代用:

```bash
kuroco-admin exec --mt topics --ct topics_edit --param action=schema --param topics_group_id=99 --json
```

> **メタエンドポイントの dispatch は `action` パラメータ**（`whoami` / `discover` / `schema` / `zod_schema` / `advise`）。
> `MODE` はコントローラ操作（INSERT/UPDATE/DELETE、および `action=schema` 時の oneOf 絞り込み）専用で、
> dispatch には使えない（2026-05 に `MODE` から `action` へ改名済み）。

---

## exec

APIを実行。

```bash
# GET（ショートハンド）
kuroco-admin exec topics/topics_list --json --columns topics_id,subject

# GET（個別指定）
kuroco-admin exec --mt topics --ct topics_list --param cnt=10 --json

# POST（作成）
kuroco-admin exec topics/topics_edit_api --MODE INSERT --data '{"subject":"新規"}' --json

# dry-run
kuroco-admin exec topics/topics_edit_api --MODE INSERT --data '{"subject":"テスト"}' --dry-run
```

**オプション:**

| オプション | 説明 |
|-----------|------|
| `[target]` | `module/controller` 形式（`--mt`/`--ct` の代わり） |
| `--mt <module>` | モジュール名 |
| `--ct <controller>` | コントローラ名 |
| `--MODE <mode>` | INSERT / UPDATE / DELETE |
| `--columns <cols>` | レスポンスカラム（カンマ区切り） |
| `--data <json>` | POSTリクエストボディ（JSON文字列） |
| `--param <key=value>` | クエリパラメータ（複数指定可） |
| `--dry-run` | リクエスト内容をプレビュー（実行しない） |

**HTTPメソッド自動判定:**
- `--MODE` または `--data` 指定 → POST
- それ以外 → GET

**target形式の自動判別:**
- 小文字開始 → コントローラ（例: `topics/topics_list`）
- 大文字開始 → サービス（例: `Email/send`、PHP側で自動検出）

---

## advise

やりたいことからAPI手順をAIが提案。

```bash
kuroco-admin advise "記事を新しく作成したい" --json
```

**引数:**
- `<query>` (必須): 自然言語でやりたいこと

**レスポンスの `steps`:**

| フィールド | 生成元 | 説明 |
|-----------|--------|------|
| `endpoint` | システム自動生成 | 正確なAPI URL |
| `api_spec` | システム自動生成 | APIパラメータ仕様 |
| `summary` | AI生成 | 手順の概要 |
| `description` | AI生成 | 詳細説明 |
| `body_example` | AI生成 | リクエストボディ例 |

---

## 設定ファイル

| ファイル | 内容 | パーミッション |
|---------|------|--------------|
| `~/.kuroco-admin/config.json` | `{"baseUrl": "https://example.g.kuroco-mng.app"}` | 0o600 |
| `~/.kuroco-admin/cookies.txt` | セッションCookie（改行区切り） | 0o600 |
