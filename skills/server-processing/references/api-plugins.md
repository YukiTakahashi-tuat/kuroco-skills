# API・データ取得プラグイン

## 目次

- [api_internal](#api_internal) - 内部API（同じKurocoサイト内）をリクエストします。
- [api_method](#api_method) - エンドポイントを作成せずにAPIメソッドを直接実行します。
- [api_mng](#api_mng) - 管理APIを内部的にリクエストします。
- [api_token](#api_token) - APIトークン（静的または動的）を取得します。
- [assign_topics_ext](#assign_topics_ext) - Extract and format extension f...
- [assign_topics_categories](#assign_topics_categories) - Retrieve categories associated...
- [assign_topics_category_list](#assign_topics_category_list) - Retrieve categories for a topi...
- [assign_tag_list](#assign_tag_list) - Retrieve tags belonging to a s...
- [assign_tag_category_list](#assign_tag_category_list) - Retrieve the list of tag categ...
- [assign_comment_list](#assign_comment_list) - Retrieve a list of comments fo...
- [assign_new_comment_list](#assign_new_comment_list) - Retrieve the most recent comme...
- [assign_favorite_cnt](#assign_favorite_cnt) - Get the total number of favori...
- [assign_my_favorite_cnt](#assign_my_favorite_cnt) - Get the current user's favorit...
- [assign_relation_topics_list](#assign_relation_topics_list) - Retrieve topics that are relat...
- [assign_relation_tag_list](#assign_relation_tag_list) - Retrieve tags associated with ...
- [assign_product_ext](#assign_product_ext) - Extract and format extension f...
- [assign_json_ld](#assign_json_ld) - Generate JSON-LD structured da...
- [assign_manifest_json](#assign_manifest_json) - Read a value from a webpack/bu...
- [assign_group_nm](#assign_group_nm) - Retrieve the display name of a...
- [assign_rcms_conf](#assign_rcms_conf) - RCMS設定値を取得します。
- [assign_help_documents](#assign_help_documents) - ヘルプドキュメントを取得します。
- [assign_date](#assign_date) - Generate arrays of date values...
- [assign_api_credential](#assign_api_credential) - API認証情報（署名、セッションID、JWT等）を生成します...

---

## api_internal

内部API（同じKurocoサイト内）をリクエストします。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| endpoint | String | Required | - | エンドポイントパス（形式: `/rcms-api/<api_id>/...`） |
| method | String | Optional | 'GET' | HTTPメソッド（GET/POST） |
| query | String | Optional | - | クエリ文字列（例: `ex=1&ex2=2`） |
| queries | Array | Optional | - | クエリ配列 |
| headers | Array | Optional | [] | リクエストヘッダー配列 |
| cache_time | Integer | Optional | 0 | キャッシュ時間（分）。GETリクエストかつmember_idなしの場合のみ有効 |
| direct | Boolean | Optional | false | ネットワーク（curl）を介さず直接実行。GETメソッドのみ対応、member_id指定不可 |
| var | String | Optional | - | レスポンスを格納する変数名 |
| status_var | String | Optional | - | 成功ステータス変数（0:失敗、1:成功） |
| http_code_var | String | Optional | - | HTTPステータスコードを格納する変数名 |
| member_id | Integer | Optional | - | 指定したメンバーIDとしてAPIを実行。動的トークン認証のAPIでのみ使用可能 |
| use_current_session | Boolean | Optional | false | 現在のセッションを引き継いでAPIリクエストを実行 |

### Return Value

指定した変数にAPIレスポンス（配列）が代入されます。status_varには成功時は1、失敗時は0が代入されます。

### Usage Example

```smarty
{* 基本的な使用例 *}
{api_internal endpoint='/rcms-api/1/sample' method='GET' query='ex=1&ex2=2' cache_time=20 var='response' status_var='status'}
{* 特定のメンバーとして実行 *}
{api_internal endpoint='/rcms-api/1/member/profile' method='GET' member_id=123 var='profile' status_var='status'}
{* 現在のセッションを使用 *}
{api_internal endpoint='/rcms-api/1/mypage' method='GET' use_current_session=true var='data' status_var='status'}
{* ダイレクトモード（GETのみ） *}
{api_internal endpoint='/rcms-api/1/public/list' method='GET' direct=true var='list' status_var='status'}
```

### Notes

- 同じKurocoサイト内のAPIを呼び出す際に使用します
- エンドポイントは `/rcms-api/<api_id>/...` の形式である必要があります
- 同じエンドポイントへの再帰呼び出しは自動的に防止されます
- `direct` オプションを使用するとネットワークを介さず直接実行できます（GETのみ、member_id指定不可）
- `member_id` で特定のメンバーとして実行する場合、APIは動的トークン認証（Dynamic Token）である必要があります
- キャッシュはGETリクエストかつmember_idなしの場合のみ有効です
- バリデーションモード（`_rcms_validate`）の場合、実際のAPIリクエストは実行されません


---

## api_method

エンドポイントを作成せずにAPIメソッドを直接実行します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Optional | - | 結果を代入する変数名 |
| model | String | Required | - | APIモデル名（例: `Topics`, `Member`） |
| method | String | Required | - | モデルメソッド名（例: `list`, `details`） |
| version | Integer | Optional | 1 | モデルバージョン |
| request_params | Array | Optional | [] | リクエストパラメータ（クエリパラメータ相当） |
| method_params | Array | Optional | [] | メソッドパラメータ（URIパラメータ相当） |

### Return Value

`var` パラメータで指定した変数にAPIメソッドの実行結果が代入されます。モデルやメソッドが見つからない場合は `errors` キーにエラーメッセージが含まれます。

### Usage Example

```smarty
{* トピックス一覧を取得 *}
{api_method var="output" model="Topics" method="list" request_params=$req_params}
{* トピックス詳細を取得（method_params は配列変数を組み立ててから渡す） *}
{assign_array var="detail_params" keys="topics_id" values="123"}
{api_method var="detail" model="Topics" method="details" method_params=$detail_params}
{* メンバー情報を取得 *}
{assign_array var="member_params" keys="member_id" values="456"}
{api_method var="member" model="Member" method="details" method_params=$member_params}
{* バージョンを指定 *}
{api_method var="output" model="Topics" method="list" version=2 request_params=$params}
{* 言語を指定してリクエスト *}
{assign_array var="req" keys="lang" values="en"}
{api_method var="output" model="Topics" method="list" request_params=$req}
```

### Notes

- `model` と `method` パラメータは必須です
- APIエンドポイントを作成せずに直接メソッドを呼び出せます
- `request_params` に `lang` パラメータを含めることで言語を指定できます
- 同一スレッド内で実行されるため、HTTPリクエストのオーバーヘッドがありません
- バリデーションモード（`_rcms_validate`）の場合、空配列が返されます


---

## api_mng

管理APIを内部的にリクエストします。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| endpoint | String | Required | - | エンドポイントパス（形式: `/management/<module>/...`） |
| method | String | Optional | 'GET' | HTTPメソッド（GET/POST） |
| query | String | Optional | - | クエリ文字列 |
| queries | Array | Optional | [] | クエリ配列 |
| headers | Array | Optional | [] | リクエストヘッダー |
| files | Array | Optional | [] | アップロードファイル |
| var | String | Optional | - | レスポンスを格納する変数名 |
| status_var | String | Optional | - | 成功ステータス変数（0:失敗、1:成功） |
| member_id | Integer | Optional | - | 指定したメンバーIDとして実行 |
| use_current_session | Boolean | Optional | false | 現在のセッションを引き継いで実行 |

### Return Value

指定した変数に管理APIのレスポンスが代入されます。status_varには成功時は1、失敗時は0が代入されます。

### Usage Example

```smarty
{* GETリクエスト *}
{api_mng endpoint='/management/topics/topics_list/' method='GET' query='topics_group_id=1' var='response' status_var='status'}
{* POSTリクエスト *}
{api_mng endpoint='/management/member/member_edit/' method='POST' queries=$post_data var='response' status_var='status'}
{* ファイルアップロード *}
{api_mng endpoint='/management/topics/topics_edit/' method='POST' queries=$data files=$upload_files var='response' status_var='status'}
{* メンバーダウンロード（特殊処理） *}
{api_mng endpoint='/management/member/member_download_all/' method='GET' var='csv_data' status_var='status'}
```

### Notes

- 管理画面用のAPIを内部から呼び出す際に使用します
- エンドポイントは `/management/<module>/<action>/` の形式（5つのパス要素）である必要があります
- `member_id` で特定のメンバーとして実行できます
- リクエストには自動的に `Accept: application/json` ヘッダーが追加されます
- 認証情報（API credentials）は自動的に追加されます
- タイムアウトは20秒に設定されています
- バリデーションモード（`_rcms_validate`）の場合、実際のリクエストは実行されません


---

## api_token

APIトークン（静的または動的）を取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | トークンを代入する変数名 |
| type | String | Required | - | トークンタイプ: `static` または `dynamic` |
| api_id | Integer | Required | - | API ID |
| expires | Integer | Optional | - | 有効期限（秒）。dynamicトークンで使用 |
| memo | String | Optional | 'Generated by Smarty api_token plugin' | メモ（staticトークンで使用） |

### Return Value

`var` パラメータで指定した変数にAPIトークン文字列が代入されます。パラメータが不正な場合は `null` が代入されます。

### Usage Example

```smarty
{* 静的トークンを取得 *}
{api_token var="static_token" type="static" api_id=1}
{* 動的トークンを取得（有効期限1時間） *}
{api_token var="dynamic_token" type="dynamic" api_id=1 expires=3600}
{* メモ付きの静的トークンを取得 *}
{api_token var="token" type="static" api_id=2 memo="Batch process token"}
```

### Notes

- `var`, `type`, `api_id` パラメータは必須です
- `type` は `static` または `dynamic` のみ有効です
- 不正なパラメータの場合、Smartyエラーがトリガーされます
- `static` トークンは永続的に有効です
- `dynamic` トークンは `expires` で指定した秒数後に無効になります
- バリデーションモード（`_rcms_validate`）の場合、`null` が代入されます


---

## assign_topics_ext

Extract and format extension field data from topics content.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result |
| id | String/Integer | Required | - | Extension field ID (e.g., '01', '02', '10') |
| ext_type | String | Required | 'value' | Type of data to extract (value, url, url_L, url_S, group, title, array, table, data, etc.) |
| ext_columns | Array | Conditional | - | Extension columns array from topics data |
| topics_id | Integer | Conditional | - | Topics ID (alternative to ext_columns) |
| row_value | Object | Optional | - | Full topics DB record object |
| ext_data | Object | Optional | - | Direct extension data to process |
| separator | String | Optional | '/' | Separator for multiple selection values |
| default | String | Optional | '' | Default value when field is empty |
| chk_open_flg | Boolean | Optional | true | Check publication status |
| parent_key | Integer | Optional | - | Parent key for hierarchical CSV master data |
| print | Boolean | Optional | false | If true, also prints the output |
| return_flg | Boolean | Optional | false | If true, assign and return value |
| lang | String | Optional | Current lang | Language code |
| height | Integer | Optional | 480 | Video player height |
| width | Integer | Optional | 360 | Video player width |

### Return Value

Extracted and formatted extension data assigned to the specified variable.

### Usage Example

```smarty
{assign_topics_ext ext_columns=$topics.ext_columns id='01' ext_type='url' var='main_image'}
{if $main_image}
  <img src="{$main_image}" alt="{$topics.subject}">
{/if}
{assign_topics_ext ext_columns=$topics.ext_columns id='02' ext_type='value' default='N/A' var='author'}
<p>Author: {$author}</p>
```

### Notes

- The id parameter corresponds to ext_col_XX fields
- Using ext_columns is more efficient than topics_id
- Multi-select values are joined with the separator


---

## assign_topics_categories

Retrieve categories associated with a specific topics group.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| group_id | Integer | Required | - | Topics group ID |
| tree_flg | Boolean | Optional | false | Return hierarchical parent-child structure |

### Return Value

Array of category objects assigned to the specified variable.

### Usage Example

```smarty
{assign_topics_categories group_id=1 var='categories'}
<select name="category_id">
  <option value="">Select Category</option>
  {foreach from=$categories item=cat}
    <option value="{$cat.topics_category_id}">{$cat.topics_category_nm}</option>
  {/foreach}
</select>
{assign_topics_categories group_id=1 tree_flg=true var='category_tree'}
```

### Notes

- Returns false if database connection is unavailable
- Only returns published categories (open_flg = 1)
- Categories are sorted by list_order field


---

## assign_topics_category_list

Retrieve categories for a topics group with multi-language support.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| topics_group_id | Integer | Required | - | Topics group ID |
| lang | String | Optional | Current lang | Language code for multi-language content |

### Return Value

Array of category objects assigned to the specified variable.

### Usage Example

```smarty
{assign_topics_category_list topics_group_id=1 var='categories'}
<nav class="category-nav">
  {foreach from=$categories item=cat}
    <a href="/topics/category/{$cat.topics_category_id}/">{$cat.topics_category_nm}</a>
  {/foreach}
</nav>
{assign_topics_category_list topics_group_id=1 lang='en' var='en_categories'}
```

### Notes

- Returns false if database connection is unavailable
- Only returns published categories (open_flg = 1)
- Supports multi-language when USE_MULTILANG is enabled


---

## assign_tag_list

Retrieve tags belonging to a specific tag category.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| category_id | Integer/String | Required | - | Tag category ID to filter by |
| order | String | Optional | 'list_order:asc' | Sort order in 'field:direction' format |

### Return Value

Array of tag objects assigned to the specified variable.

### Usage Example

```smarty
{assign_tag_list category_id=2 var='genre_tags'}
<div class="tag-cloud">
  {foreach from=$genre_tags item=tag}
    <a href="/tag/{$tag.tag_id}/" class="tag">
      {$tag.tag_nm}
      <span class="count">({$tag.open_contents_cnt})</span>
    </a>
  {/foreach}
</div>
{assign_tag_list category_id=2 order='open_contents_cnt:desc' var='popular_tags'}
```

### Notes

- Only returns published tags (open_flg = 1)
- The open_contents_cnt is useful for tag cloud weighting
- Uses Tag::getTagList() internally


---

## assign_tag_category_list

Retrieve the list of tag categories for organizing and filtering tags.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| lang | String | Optional | Current lang | Language code for multi-language support |
| tree_flg | Boolean | Optional | false | Return hierarchical parent-child structure |

### Return Value

Array of tag category objects assigned to the specified variable.

### Usage Example

```smarty
{assign_tag_category_list var='categories'}
<select name="tag_category">
  <option value="">All Categories</option>
  {foreach from=$categories item=cat}
    <option value="{$cat.tag_category_id}">{$cat.tag_category_nm}</option>
  {/foreach}
</select>
{assign_tag_category_list tree_flg=true var='category_tree'}
```

### Notes

- Returns false if database connection is unavailable
- Only returns published categories (open_flg = 1)
- Categories are sorted by list_order field


---

## assign_comment_list

Retrieve a list of comments for a specified module and module ID.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| module_type | String | Required | - | Module type (e.g., "topics", "member") |
| module_id | Integer | Required | - | ID of the content item to get comments for |
| lang | String | Optional | Current lang | Language code for multi-language support |
| cnt | Integer | Optional | - | Maximum number of comments to retrieve |

### Return Value

Array of comment objects assigned to the specified variable.

### Usage Example

```smarty
{* Get comments for a topic *}
{assign_comment_list module_id=$topics.topics_id module_type='topics' cnt=10 var='comment_list'}
{if $comment_list}
  <h3>Comments ({$comment_list|@count})</h3>
  {foreach from=$comment_list item=comment}
    <div class="comment">
      <p>{$comment.comment|escape|nl2br}</p>
      <small>{$comment.insert_date}</small>
    </div>
  {/foreach}
{/if}
```

### Notes

- Returns false if database connection is unavailable
- Returns early if system error (PAGE_NOTICE_KEY == "SYS_ERR")
- Comments are retrieved in chronological order by default
- Uses the Comment::getList() method internally
- Supports multi-language content via the lang parameter


---

## assign_new_comment_list

Retrieve the most recent comments for a specific content item.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| module_id | Integer | Required | - | ID of the content item |
| module_type | String | Optional | 'topics' | Module type (e.g., 'topics') |
| var | String | Optional | 'new_comment_list' | Variable name to store results |
| cnt | Integer | Optional | 5 | Maximum number of comments to retrieve |
| new_order_flg | Boolean | Optional | false | If true, newest first; if false, oldest first |

### Return Value

Array of comment objects assigned to the specified variable.

### Usage Example

```smarty
{assign_new_comment_list module_id=$topics.topics_id module_type='topics' cnt=5 var='comments'}
{foreach from=$comments item=comment}
  <div class="comment">
    <strong>{$comment.name1}</strong>
    <p>{$comment.comment|escape|nl2br}</p>
    <time>{$comment.insert_date|pg_dateformat:'Y/m/d H:i'}</time>
  </div>
{/foreach}
```

### Notes

- Returns false if database connection is unavailable
- Different from assign_comment_list which supports pagination
- Uses Comment::getCommentNewList() internally


---

## assign_favorite_cnt

Get the total number of favorites (likes) for a specific content item across all users.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the count |
| module_id | Integer | Required | - | ID of the content item |
| module_type | String | Optional | "topics" | Module type (e.g., "topics", "comment") |
| action_type | Integer | Optional | 0 | Action type (0 = like/favorite) |
| print_flg | Boolean/Integer | Optional | false | If true, output the count directly |

### Return Value

Integer count of total favorites assigned to the specified variable.

### Usage Example

```smarty
{* Get favorite count for a topic *}
{assign_favorite_cnt module_type='topics' module_id=$topics.topics_id var='favorite_cnt'}
<span class="likes">{$favorite_cnt} likes</span>
{* Display count directly *}
{assign_favorite_cnt module_type='topics' module_id=123 var='cnt' print_flg=1}
{* Count for a specific action type *}
{assign_favorite_cnt module_type='topics' module_id=$id action_type=1 var='bookmark_cnt'}
```

### Notes

- Returns false if database connection is unavailable
- Returns early if system error (PAGE_NOTICE_KEY == "SYS_ERR")
- Counts ALL users' favorites for the item (site-wide total)
- For current user's favorite count, use assign_my_favorite_cnt instead
- The action_type parameter allows different types of engagement tracking
- Uses Favorite::favoriteCount() internally


---

## assign_my_favorite_cnt

Get the current user's favorite count for their favorites list.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the count |
| module_type | String | Optional | 'topics' | Module type to count favorites for |
| module_id | Integer | Optional | - | Specific module ID (omit for all items) |
| action_type | Integer | Optional | 0 | Action type (0 = like/favorite) |
| topics_group_id | Integer/Array | Optional | - | Filter by topics group ID(s) |
| cookie_flg | Boolean | Optional | false | Include cookie-based favorites for guests |
| print_flg | Boolean | Optional | false | Output the count directly |

### Return Value

Integer count of the current user's favorites assigned to the specified variable.

### Usage Example

```smarty
{assign_my_favorite_cnt module_type='topics' var='my_favorites'}
<p>You have {$my_favorites} favorite articles</p>
{assign_my_favorite_cnt module_type='topics' module_id=$topics.topics_id var='is_fav'}
{if $is_fav > 0}
  <span class="favorited">Favorited</span>
{/if}
{assign_my_favorite_cnt module_type='topics' topics_group_id=5 var='news_favorites'}
```

### Notes

- Returns 0 if user has no favorites matching criteria
- When module_id is omitted, counts all user's favorites of that type
- Cookie-based favorites are useful for guest users


---

## assign_relation_topics_list

Retrieve topics that are related to a specific topic based on configured relationships.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| topics_id | Integer | Conditional | - | Source topics ID (required if relation_list not provided) |
| cnt | Integer | Required | - | Maximum number of related topics to return |
| relation_list | Array | Optional | - | Pre-defined list of related topic IDs |
| target_group_id | Integer/Array | Optional | - | Filter by topics group ID(s) |
| lang | String | Optional | Current lang | Language code for multi-language content |
| chk_open_flg | Boolean | Optional | true | Only return published topics |
| no_ext_column_flg | Boolean | Optional | false | Exclude extension columns (for performance) |
| shuffle_flg | Boolean | Optional | false | Randomize the order of results |

### Return Value

Array of related topics objects assigned to the specified variable.

### Usage Example

```smarty
{assign_relation_topics_list topics_id=$topics.topics_id cnt=5 var='related'}
{if $related}
  <h3>Related Articles</h3>
  <ul>
  {foreach from=$related item=rel}
    <li><a href="/topics/{$rel.topics_id}/">{$rel.subject}</a></li>
  {/foreach}
  </ul>
{/if}
```

### Notes

- Returns false if database connection is unavailable
- Relations are configured in the topics management admin
- Set no_ext_column_flg=true when extension data is not needed for performance


---

## assign_relation_tag_list

Retrieve tags associated with a specific content item.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| module | String | Required | - | Module name (e.g., 'topics', 'member') |
| module_id | Integer | Required | - | ID of the content item |
| tag_category_id | Integer | Optional | - | Filter by specific tag category ID |
| tag_relation_list | Array | Optional | - | Pre-fetched tag relation data array |

### Return Value

Array of tag objects assigned to the specified variable.

### Usage Example

```smarty
{assign_relation_tag_list module="topics" module_id=$topics.topics_id var="tags"}
{if $tags}
  <div class="tags">
    {foreach from=$tags item=tag}
      <a href="/tag/{$tag.tag_id}/" class="tag">{$tag.tag_nm}</a>
    {/foreach}
  </div>
{/if}
```

### Notes

- Returns false if database connection is unavailable
- Only returns published tags (open_flg = 1) by default
- Uses Tag::getTagRelation() internally


---

## assign_product_ext

Extract and format extension field data from EC (e-commerce) products.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result |
| id | String/Integer | Required | - | Extension field ID (e.g., '01', '02') |
| ext_type | String | Required | 'value' | Type of data to extract (value, url, url_L, url_S, group, title, array, table, data, etc.) |
| ext_columns | Array | Conditional | - | Extension columns array from product data |
| product_id | Integer | Conditional | - | Product ID (alternative to ext_columns) |
| row_value | Object | Optional | - | Full product DB record object |
| ext_data | Object | Optional | - | Direct extension data to process |
| separator | String | Optional | '/' | Separator for multiple selection values |
| parent_key | Integer | Optional | - | Parent key for hierarchical CSV master data |
| print | Boolean | Optional | false | If true, also prints the output |
| return_flg | Boolean | Optional | false | If true, assign and return value |
| lang | String | Optional | Current lang | Language code |
| height | Integer | Optional | 480 | Video player height |
| width | Integer | Optional | 360 | Video player width |

### Return Value

Extracted and formatted extension data assigned to the specified variable.

### Usage Example

```smarty
{assign_product_ext ext_columns=$product.ext_columns id='02' ext_type='url' var='image_url'}
<img src="{$image_url}" alt="{$product.product_nm}">
{assign_product_ext ext_columns=$product.ext_columns id='05' ext_type='value' separator=', ' var='colors'}
<p>Available colors: {$colors}</p>
```

### Notes

- Functions identically to assign_topics_ext but for product data
- The id parameter corresponds to ext_col_XX fields
- Using ext_columns parameter is more efficient than product_id


---

## assign_json_ld

Generate JSON-LD structured data for SEO and rich search results.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| type | String | Required | - | Schema.org type (BreadcrumbList, WebSite, LocalBusiness, etc.) |
| var | String | Optional | - | Variable name to assign the result |
| print | Boolean | Optional | false | Output the JSON-LD directly |
| return_flg | Boolean | Optional | false | Return the value instead of assigning |
| footpath | Array | Optional | - | Breadcrumb array for BreadcrumbList type |
| data | Array | Optional | - | Custom data array for the schema |

### Return Value

JSON-LD formatted string conforming to schema.org specifications.

### Usage Example

```smarty
{* Breadcrumb structured data *}
<script type="application/ld+json">
{assign_json_ld type="BreadcrumbList" footpath=$footpath print=1}
</script>
{* Website schema (auto-populated from site settings) *}
<script type="application/ld+json">
{assign_json_ld type="WebSite" print=1}
</script>
{* Local business with custom data *}
<script type="application/ld+json">
{assign_json_ld type="LocalBusiness" data=$LocalBusinessData print=1}
</script>
```

### Notes

- Always wrap output in <script type="application/ld+json"> tags
- Supported types: Article, NewsArticle, Book, Course, Event, LocalBusiness, Product, etc.
- The WebSite type auto-populates from site configuration
- Improves SEO with rich snippets in search results


---

## assign_manifest_json

Read a value from a webpack/build manifest JSON file by key.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| manifest | String | Required | - | URL or path to the manifest.json file |
| key | String | Required | - | Key to retrieve from the manifest |
| var | String | Optional | - | Variable name to assign the value |
| print | Boolean | Optional | false | Output the value directly |

### Return Value

The value associated with the specified key in the manifest file.

### Usage Example

```smarty
{assign_manifest_json manifest="{$smarty.const.ORIGINAL_JS_URL}/rcms-vue/manifest.json" key="rcms-vue.js" var="rcms_vue_js"}
<script src="{$rcms_vue_js}"></script>
{assign_manifest_json manifest="/files/assets/manifest.json" key="main.css" var="main_css"}
<link rel="stylesheet" href="{$main_css}">
```

### Notes

- Manifest file must be accessible via the provided URL/path
- Returns empty string if key doesn't exist in manifest
- Commonly used with webpack's WebpackManifestPlugin
- Essential for long-term caching with content-hashed filenames


---

## assign_group_nm

Retrieve the display name of a member group by its ID.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| group_id | Integer | Conditional | - | Group ID to look up (either group_id or id required) |
| id | Integer | Conditional | - | Alternative parameter name for group_id |
| var | String | Required | - | Variable name to store the group name |
| lang | String | Optional | Current lang | Language code for multi-language support |
| print_flg | Boolean | Optional | false | If true, output the name directly |

### Return Value

Group name string assigned to the specified variable.

### Usage Example

```smarty
{assign_group_nm group_id=100 var='group_name'}
<p>Group: {$group_name}</p>
{assign_group_nm id=$member.group_id var='member_group'}
{foreach from=$members item=member}
  {assign_group_nm id=$member.group_id var='grp_nm'}
  <tr>
    <td>{$member.name1}</td>
    <td>{$grp_nm}</td>
  </tr>
{/foreach}
```

### Notes

- Returns false if database connection is unavailable
- The id parameter is an alias for group_id (either works)
- Supports multi-language group names when USE_MULTILANG is enabled
- Uses Group::getNameList() internally


---

## assign_rcms_conf

RCMS設定値を取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | 結果を代入する変数名 |
| key | String | Required | - | 設定キー |

### Return Value

`var`パラメータで指定した変数に設定値が代入されます。

### Usage Example

```smarty
{assign_rcms_conf var="config_value" key="site_name"}
```

### Notes

- RCMSの設定値を取得します


---

## assign_help_documents

ヘルプドキュメントを取得します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | 結果を代入する変数名 |

### Return Value

`var`パラメータで指定した変数にヘルプドキュメントが代入されます。

### Usage Example

```smarty
{assign_help_documents var="help_docs"}
```

### Notes

- システムのヘルプドキュメントを取得します


---

## assign_date

Generate arrays of date values for use in date selection dropdowns.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | Variable name to store the result array |
| type | String | Required | - | Date part type: "year", "month", or "day" |
| from | Integer/String | Optional | 1970 | Starting year (only for type="year") |
| to | Integer/String | Optional | Current year | Ending year (only for type="year") |
| initial | String | Optional | - | Placeholder value to prepend to the array |
| reverse_flg | Boolean | Optional | false | Reverse the array order (descending) |

### Return Value

Associative array assigned to the specified variable.

### Usage Example

```smarty
{* Year dropdown from 2000 to 2025 with placeholder *}
{assign_date var=arr_year type='year' from='2000' to='2025' initial='---'}
<select name="year">
  {html_options options=$arr_year selected=$selected_year}
</select>
{* Month dropdown with placeholder *}
{assign_date var=arr_month type='month' initial='Select Month'}
{* Day dropdown *}
{assign_date var=arr_day type='day'}
{* Years in descending order (newest first) *}
{assign_date var=arr_year type='year' from='1950' to='2025' reverse_flg=true}
```

### Notes

- Month and day values are zero-padded (01-12, 01-31)
- Year values are not padded
- The initial value uses empty string as key
- Useful for building date picker forms with separate dropdowns
- The to parameter defaults to the current year from date('Y')
- Combine with Smarty's {html_options} for easy dropdown generation


---

## assign_api_credential

API認証情報（署名、セッションID、JWT等）を生成します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| var | String | Required | - | 結果を代入する変数名 |
| api_key | String | Conditional | - | APIキー（member_id未指定時は必須） |
| dg_key | String | Optional | - | DG_CODEを生成するためのキー |
| dg_id | String | Optional | - | DG_CODEを生成するためのID |
| member_id | Integer | Optional | - | 指定したメンバーIDの認証情報を生成 |
| expire | Integer | Optional | - | トークンの有効期限（秒） |
| jwt_data | Array | Optional | [] | JWTに含める追加データ |

### Return Value

`var` パラメータで指定した変数に認証情報の連想配列が代入されます。member_id指定時は session_id, X-RCMS-API-ACCESS-TOKEN, jwt を含み、api_key指定時は signature, DG_CODE, sid, jwt を含みます。

### Usage Example

```smarty
{* APIキーを使用して認証情報を生成 *}
{assign_api_credential api_key=$api_key dg_key="topics_edit_api" dg_id="0" var=credentials}
{* 特定メンバーの認証情報を生成 *}
{assign_api_credential member_id=123 expire=300 var=credentials}
{* JWTに追加データを含める *}
{assign_api_credential member_id=123 jwt_data=$custom_data var=credentials}
```

### Notes

- ログインが必要です（member_id指定時を除く）
- `member_id` を指定した場合は、そのメンバーの認証情報が生成されます
- `api_key` を指定した場合は、現在のログインユーザーの認証情報が生成されます
- 生成されたJWTには `member_id`, `credentials`, `data` が含まれます
- データベース接続がない場合やシステムエラー時は `false` を返します


---

