# API探索・ドキュメント取得パターン

## discoverモードのレスポンス構造

### 全モデル一覧 (`?MODE=discover`)

```json
{
  "models": [
    {
      "module": "topics",
      "model": "Topics",
      "version": 1,
      "category": "Content",
      "methods": [
        {
          "name": "list",
          "http_method": "GET",
          "method_params": [],
          "query_params": [
            {"name": "topics_group_id", "type": "array[int]", "required": true},
            {"name": "cnt", "type": "int", "required": false},
            {"name": "pageID", "type": "int", "required": false}
          ]
        },
        {
          "name": "insert",
          "http_method": "POST",
          "method_params": [],
          "query_params": []
        }
      ]
    }
  ]
}
```

### 特定モデル詳細 (`?MODE=discover&MODEL=Topics`)

レスポンスは同じ構造だが、指定したモデルのみ返る。メソッドのパラメータ詳細が含まれる。

## llms.txt概要ページの構造

URL: `/direct/rcms_api/llms/`

内容:
- サイト名・説明
- カテゴリ別のモデル一覧
- 各モデルの概要と利用可能メソッド
- 詳細ページへのリンク（`?model=ModelName`）

## llms.txt詳細ページの構造

URL: `/direct/rcms_api/llms/?model=Topics`

内容:
- モデルの説明
- メソッド別のパラメータテーブル（名前、型、必須/任意、説明）
- OpenAPIスキーマ形式のリクエスト/レスポンス定義
- リクエスト例

## ページネーション

大量データを取得する場合:

```javascript
// 1ページ目（デフォルト20件）
const r1 = await fetch('/direct/rcms_api/mng_api/?model=Topics&method=list&topics_group_id[]=1&cnt=20&pageID=1', {credentials:'include'});
const d1 = await r1.json();

// 2ページ目
const r2 = await fetch('/direct/rcms_api/mng_api/?model=Topics&method=list&topics_group_id[]=1&cnt=20&pageID=2', {credentials:'include'});
const d2 = await r2.json();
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

## モデル関係マップ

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
- 不明な場合はdiscoverで必須パラメータを確認
