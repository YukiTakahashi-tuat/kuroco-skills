---
title: MCP サーバ リファレンス
description: Kuroco が提供する 2 種類の MCP サーバ（クライアント API MCP サーバ / Admin MCP サーバ）のエンドポイント、認証方式、ツール構成をまとめたリファレンスです。
---

Kuroco は Model Context Protocol (MCP) のサーバを 2 系統提供しています。このページでは、それぞれのエンドポイントと認証方式、ツールの構成をまとめます。

| サーバ | エンドポイント | 用途 |
|------|--------------|------|
| クライアント API MCP サーバ | `/rcms-api/{id}/mcp` | Client API のエンドポイントを MCP ツールとして公開します。 |
| Admin MCP サーバ | `/direct/rcms_api/admin_mcp/` | Admin API と同等の管理操作を MCP ツールとして公開します。 |

MCP クライアント側（Claude Code、Claude Desktop、Cursor など）の設定方法は [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) を参照してください。

## クライアント API MCP サーバ

API 単位で提供される MCP サーバです（例: `https://{your-site}.g.kuroco.app/rcms-api/{id}/mcp`）。エンドポイントごとに MCP 設定（ツール名 / 入力データ定義 / ステータス）を有効化すると、そのエンドポイントが MCP ツールとして公開されます。

設定手順の詳細は [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/) を参照してください。

### 認証

接続方法は API のセキュリティ設定に従います。

| API のセキュリティ | 接続方法 |
|------------------|---------|
| None | MCP サーバの URL のみで接続できます（認証なし）。 |
| 静的トークン / 特権付き静的トークン | `X-RCMS-API-ACCESS-TOKEN` ヘッダーにトークンを設定します。ヘッダー認証に対応したクライアントが必要です。 |
| 動的アクセストークン / Cookie | OAuth 認証で接続します（OAuth Authorization Server、用途 = API）。Claude.ai のコネクタ機能などが対応しています。 |

動的アクセストークン / Cookie の場合、このMCPサーバのリソース識別子（RFC 8707 の `resource`）は MCP サーバの URL です。アクセストークンはこの識別子に拘束されます。

```
{API ドメイン}/rcms-api/{id}/mcp
```

`401` レスポンスには RFC 6750 準拠の `WWW-Authenticate` チャレンジが含まれ、`resource_metadata` で次のメタデータ文書（RFC 9728 Protected Resource Metadata）を案内します。MCP サーバの URL からメタデータ文書の URL を導出するクライアントも、同じ URL に到達します。

```
{API ドメイン}/.well-known/oauth-protected-resource/rcms-api/{id}/mcp
```

認証不要の公開エンドポイントで、MCP クライアントは事前認証なしで Authorization Server を発見できます。`/rcms-api/{id}/mcp?MODE=protected_resource_metadata` 経由でも到達可能です。

:::note
同じ API の REST エンドポイント（`/rcms-api/{id}`）は別の OAuth リソースです。MCP サーバ用に取得したトークンで REST を呼び出すことはできません（逆も同様です）。
:::

:::caution
認証なしの公開エンドポイントは本番運用では推奨されません。詳細は [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/#mcp-接続に利用する-kuroco-api-のセキュリティ) を参照してください。
:::

OAuth 認証を利用した Claude.ai コネクタの登録手順は [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/) を参照してください。

## Admin MCP サーバ

Admin API と同等の管理操作を、JSON-RPC 2.0 ベースの **MCP サーバ** として `/direct/rcms_api/admin_mcp/` から提供しています。MCP 対応クライアントは、後述するモジュールスコープ付き URL（例: `/direct/rcms_api/admin_mcp/x/all`）を登録するだけで利用でき、CLI のビルドは不要です。

### 認証

認証方式は、リクエストに含まれる資格情報によって切り替わります。

| 資格情報 | 方式 | 補足 |
|------|------|------|
| Bearer トークン（`Authorization` ヘッダ） | OAuth アクセストークン | OAuth Authorization Server（用途 = AdminMCP）が発行するアクセストークンのみを受け付けます。トークンは RFC 8707 準拠で、アクセス先のスコープ付き URL（`/x/...`）に audience 拘束されます。OAuth の認可フローを対話的に実行できない CI や無人エージェントには `client_credentials` グラントを利用します。 |
| Bearer トークンなし（管理画面ドメインからのアクセス） | 管理セッション Cookie | 管理画面と同じログインセッションを利用します。 |

`401` レスポンスには RFC 6750 準拠の `WWW-Authenticate` チャレンジが含まれ、`resource_metadata` でアクセスしたスコープ付き URL に対応するメタデータ文書（RFC 9728 Protected Resource Metadata）を案内します。

```
/.well-known/oauth-protected-resource/direct/rcms_api/admin_mcp/x/all
```

メタデータ文書はスコープ付き URL ごとに配信されます（上記は `/x/all` の例）。認証不要の公開エンドポイントで、MCP クライアントは事前認証なしで Authorization Server を発見できます。`?MODE=protected_resource_metadata` 経由でも到達可能です。

### IP アドレスによるアクセス制限

Admin MCP エンドポイントは、管理画面や KurocoFiles の IP アドレス制限の対象外です（送信元 IP アドレスが一定しないクラウド型の MCP クライアントに対応するため）。ネットワークで接続元を限定する場合は、Admin MCP 専用の許可 IP リストを有効にします。

設定箇所は [環境設定] -> [管理画面] の「Admin MCPのアクセス制限(IPアドレス)」です。[有効にする]にチェックを入れ、許可する IP アドレスを 1 行に 1 つ入力します。CIDR 表記、`#コメント`、`[[IPSETS_*]]` 定数を利用できます。設定手順は [管理画面](/ja/docs/management/management-screen/) を参照してください。

適用範囲と挙動は次のとおりです。

| 項目 | 内容 |
|------|------|
| 対象 | Admin MCP エンドポイント（`/direct/rcms_api/admin_mcp/`、モジュールスコープ付き URL と `?MODE=tools` を含む）、およびファイルアップロード用エンドポイント（`/direct/rcms_api/mcp_upload/`）。 |
| 対象の認証経路 | Bearer トークン（OAuth アクセストークン）と管理セッション Cookie の両方。 |
| 対象外 | `?MODE=protected_resource_metadata`（RFC 9728 のメタデータ配信）。認証不要の公開エンドポイントのまま維持されます。 |
| 判定タイミング | 認証よりも前に判定されます。許可されない IP アドレスからのリクエストは、トークンの正否にかかわらず `403` を返します。 |
| 拒否時のレスポンス | `403` と JSON-RPC のエラーボディ（`Access from this IP address is not allowed.`）。 |
| 無効時の挙動 | [有効にする]が OFF の場合、またはリストが空（コメント行のみの場合を含む）の場合は制限しません。既定では制限なしです。 |
| 定数の展開結果が空の場合 | 許可 IP が 1 件も得られないため、すべてのリクエストを拒否します（未定義の `[[IPSETS_*]]` を指定した場合など）。 |

:::note 管理画面の IP アドレス制限との関係
「管理画面のアクセス制限(IPアドレス)」は Admin MCP エンドポイントには適用されません。ただし、OAuth の認可コードフロー（`authorization_code`）と管理セッション Cookie の利用では、途中で管理画面のログイン・同意画面を経由するため、その画面が「管理画面のアクセス制限(IPアドレス)」の対象になります。<br/>
`client_credentials` によるトークン取得、リフレッシュトークンによる更新、および発行済みトークンでの Admin MCP 呼び出しは、「管理画面のアクセス制限(IPアドレス)」の対象外です。これらも含めて接続元を限定する場合に「Admin MCPのアクセス制限(IPアドレス)」を利用します。
:::

:::caution
この制限は、管理画面内の AI エージェント機能（[AIエージェントアシスト](/ja/docs/management/ai-agent-assist/) など）による Admin MCP へのアクセスにも適用されます。リストに含まれていない IP アドレスから管理画面を利用している管理者は、自分の IP アドレスを追加するまで、これらの機能を利用できません。<br/>
[環境設定] -> [管理画面] の画面自体はこの制限の対象外のため、設定の変更・解除は引き続き可能です。
:::

### モジュールスコープ付き MCP サーバ

`/admin_mcp/` 以降のパスセグメントで、1 つの MCP サーバ（=1 認証情報）に複数の管理モジュールをバンドルできます。GitHub MCP の `/x/<csv>/readonly` パターンに準拠しています。

```
POST /direct/rcms_api/admin_mcp/x/all                                # 全ツール
POST /direct/rcms_api/admin_mcp/x/topics_group_1,topics_group_5,member,services
POST /direct/rcms_api/admin_mcp/x/topics_group_1,topics_group_5/readonly
POST /direct/rcms_api/admin_mcp/x/topics_group                       # グループ定義 CRUD
```

:::caution
スコープ指定（`/x/...`）は必須です。ベース URL（`/direct/rcms_api/admin_mcp/`）への直接のリクエストは `400` で拒否されます。全ツールを利用する場合も `/x/all` を明示してください。
:::

認識される CSV エントリ（AI エージェント設定の「公開モジュール」と同じ識別子）:

| エントリ | 意味 |
|---------|------|
| `topics_group_<N>` | `topics_group_id = N` にスコープした topics レコード操作。各ツールの `topics_group_id` 引数は enum として制約され、許可外グループへの呼び出しは拒否されます。 |
| `topics` | グループ制約なしの同等表現。discovery 専用で、ツール呼び出しは拒否されます。 |
| `topics_group` | グループ定義の管理（`t_topics_group` の CRUD）。 |
| `services` | サービスモデル（Email、Slack など）。 |
| `<mt>` | その他任意の管理モジュール（`member`、`ec`、`batch` など）。 |

モジュール指定時の挙動:

- 書き込み系コントローラは MODE 単位（INSERT / UPDATE / DELETE）にツール分割
- レコード数がゼロのモジュールは読み取り系ツールが除外される
- 空モジュールでは INSERT のみが表示される

パスに `/readonly` を付与すると、書き込み系ツールはリストから除外されます。

### モジュール一覧（REST）

```
GET /direct/rcms_api/admin_mcp/?MODE=tools
```

レスポンス:

```json
{
  "modules": [
    {"module": "topics",   "type": "topics",     "tool_count": 8, "label": "...", "description": "..."},
    {"module": "member",   "type": "controller", "tool_count": 5, "label": "...", "description": "..."},
    {"module": "services", "type": "service",    "tool_count": 4, "label": "...", "description": "..."}
  ]
}
```

`type` は `topics`（topics レコード操作）、`topics_group_admin`（グループ定義管理）、`controller`（一般の管理モジュール）、`service`（サービスモデル）のいずれかです。各エントリにはモジュールの表示名（`label`）と説明（`description`）が含まれ、`topics` のエントリには選択可能なグループの一覧（`groups`）も含まれます。

### MCP プロトコル

HTTP POST + JSON-RPC 2.0。サポートメソッド:

| メソッド | 説明 |
|---------|------|
| `initialize` | ハンドシェイク・プロトコルバージョン交渉 |
| `notifications/initialized` | クライアント準備完了通知 |
| `ping` | 接続確認 |
| `tools/list` | 利用可能な管理ツール一覧（モジュールスコープ反映） |
| `tools/call` | 名前指定で管理ツールを実行 |
| `prompts/list` | 空の一覧を返します（プロンプトは提供していません） |
| `resources/list` | 空の一覧を返します（リソースは提供していません） |

ツール名は `{mt}-{verb}` の畳まれた形式で生成されます。コントローラ名の語尾と MODE が動詞にマッピングされます（例: `INSERT` → `create`、`_list_api` → `list`）。

| 種別 | パターン | 例 |
|------|---------|-----|
| List コントローラ（`{mt}_list_api`、MODE なし） | `{mt}-list` | `topics-list` |
| List コントローラ + MODE | `{mt}-{mode}` | `topics-accept` |
| List コントローラの一括処理 MODE（DELETE 等） | `{mt}-bulk_{mode}` | `topics-bulk_delete` |
| 用途特化型の list（`{mt}_{spec}_list_api`） | `{mt}-{spec}_list` | `topics-waiting_for_approval_list` |
| Edit コントローラ INSERT | `{mt}-create` | `topics-create` |
| Edit コントローラ UPDATE | `{mt}-update` | `topics-update` |
| Edit コントローラ DELETE | `{mt}-delete` | `topics-delete` |
| Edit コントローラ VALIDATE | `{mt}-validate` | `topics-validate` |
| サブエンティティのコントローラ（`topics_group_edit_api` など） | `{mt}-{sub}-{verb}` | `topics-group-create` |
| Fetch ヘルパー | `{mt}-fetch` | `topics-fetch` |
| topics 専用の describe ツール（ハードコード） | — | `topics-describe` |
| サービスメソッド | `{mt}-{method}` | `Email-send` |

実際のツール一覧はモジュールが公開するコントローラに依存します。スコープ URL に対して JSON-RPC の `tools/list` を発行して列挙してください。

呼び出し例:

```http
POST /direct/rcms_api/admin_mcp/x/topics_group_1
Authorization: Bearer <token>
Content-Type: application/json

{"jsonrpc":"2.0","method":"tools/call",
 "params":{"name":"topics-create",
           "arguments":{"subject":"Hello","topics_group_id":1}},
 "id":3}
```

### Admin CLI と Admin MCP の使い分け

| 用途 | 推奨 |
|------|------|
| 管理ログインを使ったローカル対話開発 | Admin CLI（`kuroco-admin`） |
| MCP ネイティブ対応クライアント（Claude Code / Claude Desktop など） | Admin MCP サーバ |
| トークンローテーションを伴う CI／無人エージェント | Admin MCP サーバ（OAuth Authorization Server、`client_credentials` グラント） |
| エンドユーザー認可フロー（委任アクセス） | Admin MCP サーバ（OAuth Authorization Server、用途 = AdminMCP） |
| シェルスクリプトや CLI パイプとの混在 | Admin CLI（`kuroco-admin`） |

Admin CLI（`kuroco-admin`）の詳細は [Kuroco Skills リファレンス](/ja/docs/reference/kuroco-skills-detail/) を参照してください。

:::caution どちらの経路も課金対象
Admin API（`/direct/rcms_api/admin_api/`）と Admin MCP（`/direct/rcms_api/admin_mcp/`）へのリクエストは、通常の API リクエストと同様に**リクエストごとの課金対象**です。意図しない書き込みトラフィックを抑えるには、モジュールスコープ付き URL と `/readonly` の活用を推奨します。
:::

:::note Client CLI
Client API に CLI ベースでアクセスする場合は、別途 Client CLI（`kuroco-client`）も利用可能です。
詳細は [Kuroco AI アーキテクチャ](/ja/docs/tutorials/kuroco-skills-overview/#kuroco-ai-アーキテクチャ) を参照してください。
:::

## 関連ドキュメント

- [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/) - クライアント API MCP サーバの設定手順
- [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) - クライアント別の接続設定
- [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/) - OAuth 認証での接続手順
- [Kuroco Skills リファレンス](/ja/docs/reference/kuroco-skills-detail/) - Admin CLI と Kuroco Skills の詳細
