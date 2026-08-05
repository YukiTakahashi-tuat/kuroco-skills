# 調査に使う Admin MCP ツール リファレンス

正確な引数は各ツールの `inputSchema`（`tools/list`）が正。ここには
スキーマに現れない**返却値のフォーマット**と**制約**をまとめる。

---

## usage-get（module: `site`）

利用状況（費用・利用量）を取得する。

**引数**

| 引数 | 説明 |
|------|------|
| `ym` | 対象年月 `YYYY-MM`（省略時は当月） |
| `chart_begin_ym` / `chart_end_ym` | 月次系列の範囲 `YYYY-MM`（省略時は直近6ヶ月〜当月） |
| `encoding` | `utf8` / `sjis`（CSV 出力時のみ意味を持つ） |

CSV が必要なら別ツール `usage-export`（同じ引数）が一時ダウンロードリンクを返す。

**site_id は指定できない。** MCP エンドポイントは接続中のサイトに束縛されている。
他環境（dev/stg）の数字が必要なら、その環境の Admin MCP に接続して取得する。

**返却**

| キー | 内容 |
|------|------|
| `cost_site` | 接続中サイトの `ym` 月の費目別コスト（`disp_nm` / `value`）。合計を含む。**機械可読なキーは持たない** |
| `cost_all_sites` | 親サイト配下の**全環境合計**。接続先が親サイトのときのみ返る |
| `cost_monthly` | 費目別の月次系列（`key` / `disp_nm` / `data[]`）。`data` は `chart_begin_ym` から順に並ぶ |
| `cost_daily` | 費目別の日次系列（同じ構造、`ym` の月） |
| `usage_list` | 日別の生カウント行＋末尾に合計行 |

`usage_list` / `cost_daily` は**当日を含まない**（前日まで）。`cost_site` / `cost_monthly` は
月の集計値なので、進行中の月は途中経過になる。

`usage_list` の主なカラム: `date` / `cached_api_count` / `api_count` / `api_traffic` /
`api_execution` / `admin_count` / `admin_execution_time` / `front_traffic` / `img_traffic` /
`mail_count` / `openai_unit` / `batch_execution_time` / `ai_agent_execution_time` /
`db_bytes` / `files_bytes` / `front_bytes` / `log_bytes` / `backup_bytes`。

費目キー（`cost_monthly[].key`）と利用状況項目の対応は `cost-model.md` を参照。

---

## api_analytics-list（module: `logs`）

API アクセスログを**エンドポイント単位に集計**して返す。傾向分析はまずこれを使う。

**引数**

| 引数 | 説明 |
|------|------|
| `timestamp_start` / `timestamp_end` | **必須**。`YYYY-MM-DD HH:MM`（秒は内部で補完）。**1回の範囲は最大35日** |
| `filter` | フィルタ式。単なるキーワードは URL 部分一致として扱われる |
| `filters` | `{"filter": "...", "order": "..."}` を JSON 文字列にしたもの（`filter` + `sort` の代替） |
| `sort` | `hit` / `execution_time` / `execution_time_additional` / `body_size` |
| `desc` | `true` で降順 |
| `perPage`（既定100） / `pageID` | ページング。**`cnt` ではない** |

`columns` は**無い**（列の絞り込みはできない）。
logs モジュールでは CSV ダウンロードとログ削除が MCP に公開されていないため、
`api_analytics-export` のようなツールは存在しない（管理画面から行う）。

**返却行（グループ化: メソッド × api_id × api_uri_id × cache_status × status）**

| フィールド | 内容・フォーマット |
|-----------|------------------|
| `api_id` | **API タイトルに解決済み**（`/direct/` 系はリクエスト種別名） |
| `api_uri_id` | **`/rcms-api/{api_id}/{api_uri}` に解決済み**（`/direct/` 系はパス接頭辞） |
| `request` | HTTP メソッド |
| `cache_status` | `HIT` / `MISS` / `PASS` / `ERROR` |
| `status` | HTTP ステータス |
| `hit` | 件数 |
| `execution_time` | 平均実行時間。`"426 ms"` の文字列。**`cache_status = HIT` の行は `" - "`** |
| `execution_time_additional` | 300ms 超過分の合計 = コンピューティング課金の実体。同じく HIT 行は `" - "` |
| `body_size` | 平均レスポンスサイズ。`"15.61 KB"` の文字列 |

既定の並びは `hit desc, execution_time desc, body_size desc`。

**フィルタは生の値に対して効く。** 表示が API タイトルでも条件は `api_id = 3`、
サイズはバイト数で書く。使えるカラム: `api_id` / `request` / `api_uri_id` /
`cache_status` / `status` / `hit` / `execution_time` / `execution_time_additional` / `body_size`。

**12時間制限もレート制限も無い**（生ログツールとの最大の違い）。

---

## api_log-list（module: `logs`）

API アクセスログの**生ログ**（1行 = 1リクエスト）。

**引数**

| 引数 | 説明 |
|------|------|
| `timestamp_start` / `timestamp_end` | **必須**。`YYYY-MM-DD HH:MM`。**直近12時間以内の範囲のみ** |
| `filter` / `filters` | api_analytics と同じ形式。キーワードは URL に対する部分一致 |
| `sort` / `desc` | ソート可能: `timestamp`（既定 desc）・`execution_time`・`body_size` |
| `cnt` / `pageID` | ページング。**`perPage` ではない** |
| `columns` | 返す列を絞る（ログ行は横に広いので必ず使う） |

**5秒に1回のレート制限**（BigQuery コストガード）。超えるとエラーになるので間隔を空ける。
DELETE / CSV ダウンロードは MCP に公開されていない。

**主なカラム**

`timestamp` / `cache_status` / `request`(メソッド) / `status` / `response` /
`uri`(データセット上は `url`) / `client_ip` / `api_access_token`（先頭16文字に切詰め） /
`execution_time` / `body_size` / `request_referer` / `request_user_agent` /
`request_accept` / `geo_city` / `geo_region` / `geo_country_code` / `io_info` /
`request_id`（CDN側の識別子） / `rcms_request_id`（アプリ側の識別子）。

同系のログツール（同じ制約・同じ引数）:
`front_log-list`（KurocoFront アクセス）、`img_log-list`（画像配信）、
`edge_log-list`（KurocoEdge）、`api_request_log-list`、`batch_log-list`、
`custom_log-list`、`rcms_log-list`、`admin_log-list`。

---

## api-list_api / api-list_uri（module: `rcms_api`）

エンドポイント定義とキャッシュ設定の確認。

```json
// tool: api-list_api（引数なし）
{}
```
```json
// tool: api-list_uri
{ "api_id": <対象APIのID> }
```

`api` リソースのツールは 1 MODE = 1 ツールで、**MODE はサーバー側で自動的に付与される**。
引数に `MODE` を書く必要はない（書いても無視される）。

`api-list_uri` の各 `uri_data` には**設定と直近8日間の実績が同居している**:

| フィールド | 内容 |
|-----------|------|
| `api_uri_id` / `api_uri` / `http_method` | エンドポイントの識別 |
| `model_classpath` / `model_method` | 例: `Topics` / `list` |
| `cache_settings` | JSON。`maxage`（秒。未設定または 0 はキャッシュ無効）、`cache_by_group` |
| `rate_settings` | `limit_req` / `limit_slot` |
| `api_count` | 直近8日間の非キャッシュリクエスト数。`"1,234hits"` 形式、実績なしは `"-"` |
| `cached_api_count` | 直近8日間のキャッシュ済みリクエスト数。同上 |
| `body_avg` | 直近8日間の平均レスポンスサイズ（`"15.61 KB"`） |
| `exec_avg` | 直近8日間の平均実行時間（`"426ms"`） |

`cached_api_count ÷ (api_count + cached_api_count)` がそのエンドポイントの
**直近8日間のキャッシュ比率**。管理画面「エンドポイント一覧」の
「7日間の利用状況」と同じ数字である。

**同じ `api` リソースの書き込み系ツール**（`api-upsert_api` / `api-upsert_uri` /
`api-delete_api` / `api-delete_uri` / `api-cdn_cache_purge` / `api-annotation_cache_purge`）は
接続スコープに `rcms_api` があれば見える。調査中に誤って呼ばないこと。

- `api-upsert_api` は `security` / `cors`（`origins` / `methods` / `headers` /
  `exposeHeaders` / `maxAge` / `allowCredentials`）/ `ip_whitelist` を受け付ける
- **`api-upsert_uri` は `cache_settings` を受け付けない**（スキーマ外の引数は拒否される）。
  キャッシュ期間の変更は管理画面で行う

---

## フィルタ式の書き方

Kuroco のフィルタ DSL と同じ（`/kuroco-api-content` の `references/filter-query.md` が詳しい）。

```
cache_status = 'MISS'
status = 400 and cache_status = 'PASS'
body_size > 100000
uri contains '/rcms-api/2/'
request_user_agent contains 'bot'
geo_country_code != 'JP'
```

- 文字列はシングルクォート、`and` / `or` / 括弧が使える
- カラム名は**短縮名**（`url` ではなく `uri`）
- 値は生の値（バイト数・ミリ秒・数値 ID）
