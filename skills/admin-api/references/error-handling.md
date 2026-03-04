# エラーハンドリング・復旧

## Exit Codes

| Code | エラーコード | 意味 |
|------|------------|------|
| 0 | — | 成功 |
| 1 | INVALID_PARAM | パラメータ不正 |
| 1 | NETWORK_ERROR | ネットワーク接続エラー |
| 1 | API_ERROR | APIサーバーエラー（500等） |
| 2 | LOGIN_REQUIRED | ログインしていない |
| 2 | AUTH_ERROR | 認証失敗（401/403） |
| 2 | SESSION_EXPIRED | セッション期限切れ |

## エラーレスポンス形式（--json）

```json
{
  "success": false,
  "data": null,
  "errors": [
    { "code": "API_ERROR", "message": "Server returned 500" }
  ]
}
```

---

## エラー別対処

### Exit Code 2: 認証エラー

```bash
# セッション確認
kuroco-admin whoami --json
# → exit code 2 → 再ログイン

kuroco-admin login --url https://example.g.kuroco-mng.app
```

**復旧手順:**
1. 操作を即座に停止
2. ユーザーにセッション切れを報告（どこまで成功したか）
3. `kuroco-admin login --url <URL>` で再ログイン
4. `kuroco-admin whoami --json` で認証を確認
5. 未完了の操作から再開

### Exit Code 1: パラメータエラー（INVALID_PARAM / API_ERROR 400）

1. エラーメッセージを確認
2. `kuroco-admin help module/controller --json` でスキーマ確認
3. パラメータを修正して再実行

**よくある原因:**
- GET配列パラメータに `[]` が付いていない（`topics_group_id` → `topics_group_id[]`）
- 必須パラメータの欠落（`topics_group_id`等）
- 型の不一致（文字列を送るべきところに数値など）

### Exit Code 1: ネットワークエラー（NETWORK_ERROR）

1. `kuroco-admin whoami --json` で接続を確認
2. baseURLが正しいか確認（`~/.kuroco-admin/config.json`）
3. 1回だけ再試行

### Exit Code 1: サーバーエラー（API_ERROR 500）

1. リクエスト内容が正しいか確認（`--dry-run` でプレビュー）
2. 1回のみ再試行
3. 再現する場合はユーザーに報告

---

## APIバリデーションエラー

400エラーのレスポンスボディ:
```json
{
  "errors": [
    {"field": "subject", "message": "This field is required"},
    {"field": "topics_group_id", "message": "Invalid value"}
  ]
}
```

---

## レスポンス構造の確認

リストのプロパティ名が不明な場合、`--json` 出力のトップレベルキーを確認:

| ct | レスポンスのリストキー |
|----|---------------------|
| `topics_list` | `data.topics_list` |
| `topics_group_list` | `data.topics_group_list` |
| `member_list` | `data.member_list` |

> **原則**: プロパティ名を推測せず、レスポンスのキーを確認してから操作する。

---

## リトライ方針

| エラー種別 | リトライ |
|-----------|---------|
| 認証エラー（exit 2） | 自動リトライしない。再ログイン後に手動リトライ |
| パラメータエラー | パラメータ修正後に1回 |
| サーバーエラー（500） | 1回のみ自動リトライ |
| ネットワークエラー | 1回のみ自動リトライ |
| 連続3回以上の失敗 | 操作を停止、ユーザーに報告 |

---

## 複数ステップ操作での復旧

途中でエラーが発生した場合:
1. **即座に操作を停止**
2. どこまで成功したかをユーザーに報告
3. 認証エラーなら再ログインを案内
4. 再認証後、未完了の操作から再開

---

## デバッグ

`--verbose` フラグでHTTPリクエスト/レスポンスの詳細をstderrに出力:

```bash
kuroco-admin exec topics/topics_list --param cnt=1 --json --verbose
```

> **注意:** `--verbose` の出力にはCookie値が含まれる。デバッグ時のみ使用し、出力をユーザーと共有しないこと。
