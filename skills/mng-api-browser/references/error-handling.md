# エラーハンドリング・復旧

## HTTPステータスコード別対処

### 401 Unauthorized / 403 Forbidden

**原因:** セッションCookieが無効（未ログイン、セッション期限切れ、権限不足）

**復旧手順:**
1. 操作を即座に停止
2. ユーザーに状況を報告（どこまで成功したか）
3. ログインURLを案内: `{base_url}/management/login/login/`
4. ユーザーがログインしたことを確認
5. 認証チェックを再実行
6. 成功したら、未完了の操作を再開

### 400 Bad Request

**原因:** 不正なパラメータ（型の不一致、必須パラメータ不足、不正な値）

**復旧手順:**
1. レスポンスボディのエラーメッセージを確認
2. llms.txt詳細でパラメータ仕様を確認:
   ```javascript
   const r = await fetch('/direct/rcms_api/llms/?model=ModelName', {credentials:'include'});
   const text = await r.text();
   text;
   ```
3. パラメータを修正して再送信

**よくある原因:**
- GET配列パラメータに`[]`が付いていない（`topics_group_id` → `topics_group_id[]`）
- 必須パラメータの欠落（`topics_group_id`など）
- 型の不一致（文字列を送るべきところに数値など）

### 404 Not Found

**原因:** モデルまたはメソッドが存在しない

**復旧手順:**
1. discoverで利用可能なモデル一覧を確認
2. モデル名・メソッド名のスペルを確認（大文字小文字含む）
3. 正しいモデル/メソッドを使用して再実行

### 500 Internal Server Error

**原因:** サーバー側エラー

**復旧手順:**
1. リクエスト内容が正しいか確認
2. 1回だけ再試行
3. 再現する場合はユーザーに報告し、管理画面GUIでの操作を提案

### Network Error / TypeError: Failed to fetch

**原因:** タブのオリジンがKurocoドメインと一致しない

**復旧手順:**
1. `tabs_context_mcp`で現在のタブのURLを確認
2. Kurocoドメイン（`*.g.kuroco-mng.app`）のタブで実行しているか確認
3. 別ドメインの場合は正しいタブに切り替え、またはKurocoタブを新規作成

## セッション期限切れの検出

複数ステップの操作中は各レスポンスのステータスを確認:

```javascript
const r = await fetch(url, {credentials:'include'});
if (r.status === 401 || r.status === 403) {
  JSON.stringify({error: 'session_expired', status: r.status});
} else {
  const data = await r.json();
  JSON.stringify(data, null, 2);
}
```

## APIバリデーションエラーのフォーマット

400エラーのレスポンスボディ:
```json
{
  "errors": [
    {"field": "subject", "message": "This field is required"},
    {"field": "topics_group_id", "message": "Invalid value"}
  ]
}
```

## javascript_toolの出力制限への対処

`javascript_tool`にはレスポンスサイズの制限がある。大きなレスポンスの場合:

**方法1: 必要なフィールドのみ抽出**
```javascript
const data = await r.json();
JSON.stringify(data.list?.map(t => ({id: t.topics_id, subject: t.subject})), null, 2);
```

**方法2: 件数を制限**
```javascript
// cntパラメータで取得件数を制限
const r = await fetch('...&cnt=5', {credentials:'include'});
```

**方法3: 部分取得**
```javascript
const text = await r.text();
text.substring(0, 5000); // 先頭5000文字のみ
```

## リトライの方針

- **認証エラー（401/403）:** 自動リトライしない。ユーザーの再ログインを待つ
- **バリデーションエラー（400）:** パラメータ修正後に1回リトライ
- **サーバーエラー（500）:** 1回のみ自動リトライ
- **ネットワークエラー:** タブ確認後に1回リトライ
- **連続3回以上の失敗:** 操作を停止し、ユーザーに報告
