# API探索・ドキュメント取得パターン

## discoverモードのレスポンス構造

### 全モジュール一覧 (`?MODE=discover`)

```json
{
  "modules": [
    {
      "mt": "topics",
      "controllers": [
        {
          "ct": "topics_list",
          "url": "/direct/rcms_api/admin_api/?mt=topics&ct=topics_list"
        },
        {
          "ct": "topics_edit",
          "url": "/direct/rcms_api/admin_api/?mt=topics&ct=topics_edit"
        }
      ]
    }
  ],
  "services": [...]
}
```

### 特定モジュール詳細 (`?MODE=discover&mt=topics`)

レスポンスは同じ構造だが、指定したモジュールのみ返る。コントローラのパラメータ詳細が含まれる。

## llms.txt概要ページの構造

URL: `/direct/rcms_api/llms/`

llms.txt は静的ファイルではなく、Kurocoがログインユーザーの権限に基づいて動的に生成する。表示されるモジュール・コントローラはユーザーの権限によって異なり、スーパーユーザーでログインすれば全APIが表示される。

内容:
- サイト名・説明
- カテゴリ別のモジュール一覧
- 各モジュールの概要と利用可能コントローラ
- 詳細ページへのリンク（`?mt=topics`）

## llms.txt詳細ページの構造

URL: `/direct/rcms_api/llms/?mt=topics`

内容:
- モジュールの説明
- コントローラ別のパラメータテーブル（名前、型、必須/任意、説明）
- OpenAPIスキーマ形式のリクエスト/レスポンス定義
- リクエスト例

## ページネーション

大量データを取得する場合:

```javascript
(async () => {
  // 1ページ目（デフォルト20件）
  const r1 = await fetch('/direct/rcms_api/admin_api/?mt=topics&ct=topics_list&topics_group_id[]=1&cnt=20&pageID=1', {credentials:'include'});
  const d1 = await r1.json();

  // 2ページ目
  const r2 = await fetch('/direct/rcms_api/admin_api/?mt=topics&ct=topics_list&topics_group_id[]=1&cnt=20&pageID=2', {credentials:'include'});
  const d2 = await r2.json();

  return JSON.stringify({page1: d1.pageInfo, page2: d2.pageInfo}, null, 2);
})();
```

レスポンスの`pageInfo`にページネーション情報が含まれる:
```json
{
  "pageInfo": {
    "totalCnt": 150,
    "perPage": 20,
    "totalPageCnt": 8,
    "pageNo": 1
  }
}
```

## モジュール関係マップ

主要な親子関係。親のIDが子の操作に必須:

```
TopicsGroup → Topics         (topics_group_id 必須)
MemberGroup → Member         (group_id 必須)
InquiryForm → InquiryMessage (inquiry_id 必須)
TagCategory → Tag            (tag_category_id 必須)
```

**操作のコツ:**
- Topics操作前にTopicsGroupのlistで利用可能なグループを確認
- Member操作前にMemberGroupで所属グループを確認
- 不明な場合はllms.txtまたはdiscoverで必須パラメータを確認
