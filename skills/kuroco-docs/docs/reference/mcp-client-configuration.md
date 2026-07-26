---
title: MCP クライアント設定リファレンス
description: Kuroco の MCP エンドポイントを主要な MCP クライアントへ接続するための設定手順です。
---

このページでは、**OAuth 2.0** を使って MCP クライアントを Kuroco に接続する方法を説明します。

設定は次の 3 ステップで完了します。

1. [対応クライアント](#対応クライアント)の表で、使用するクライアントの対応状況を確認します。クライアント名のリンクから、そのクライアントの設定手順へ直接移動できます。
2. [Kuroco 側の設定](#kuroco-側の設定)を行います。ほとんどの場合、デフォルトの認可サーバーで CIMD を有効化するだけで済みます。
3. 各クライアントの設定手順に従って Kuroco に接続します。

リクエストヘッダー（`X-RCMS-API-ACCESS-TOKEN`）による認証にも対応していますが — [認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照してください — OAuth の利用を推奨します。

OAuth 接続を設定する前に、Kuroco 管理画面に表示される **発行元 (Issuer) URL** を確認します。Issuer URL は認可サーバーを識別する URL です。MCP クライアントに **Issuer URL** または **OAuth Issuer** の入力欄がある場合は、この URL を入力します。確認場所と URL の例は[発行元 (Issuer) URL を確認する](#発行元-issuer-url-を確認する)を参照してください。

## 対応クライアント

クライアント名のリンクから、各クライアントの設定手順へ移動できます。

### チャットベースのクライアント

| クライアント | OAuth サポート | CIMD | クライアントの手動登録 | ヘッダー認証 |
|--------|---------------|------|------------------------------|------------|
| [Jan](#jan) | ❌ | ❌ | ❌ | ✅ |
| [Claude（Web / Desktop / Mobile）](#claudeweb--desktop--mobile) | ✅ | ✅ | ✅ | ❌ |
| [ChatGPT（Developer mode）](#chatgpt-appsdeveloper-mode) | ✅ | ✅ | ✅ | ❌ |
| [Slackbot](#slackbot) | ✅ | ❌ | ✅ | ❌ |

### コーディングアシスタント

| クライアント | OAuth サポート | CIMD | クライアントの手動登録 | ヘッダー認証 |
|--------|---------------|------|------------------------------|------------|
| [Claude Code](#claude-code) | ✅ | ✅ | ✅ | ✅ |
| [Codex CLI](#codex-cli) | ✅ | ❌ | ✅ | ✅ |
| [Cursor](#cursor) | ✅ | ❌ | ✅ | ✅ |
| [GitHub Copilot Chat（VS Code）](#github-copilot-chatvs-code) | ✅ | ✅ | ✅ | ✅ |
| [GitHub Copilot coding agent](#github-copilot-coding-agent) | ❌ | ❌ | ❌ | ✅ |

### カスタム実装

| クライアント | OAuth サポート | CIMD | クライアントの手動登録 | ヘッダー認証 |
|--------|---------------|------|------------------------------|------------|
| [Python / TypeScript / その他のカスタム MCP クライアント](#python--typescript--その他) | ✅ | クライアントの実装に依存 | ✅ | ✅ |

**補足:**
- CIMD は IETF のドラフト仕様（`draft-ietf-oauth-client-id-metadata-document`）です。各クライアントでの対応は最近始まったばかりで変化し続けているため、本番環境で利用する前に各ベンダーの最新ドキュメントで再確認してください。
- 「クライアントの手動登録」とは、ユーザーが事前登録済みの `client_id`／`client_secret` を設定できることを指します。この選択肢がないクライアントは、CIMD または RFC 7591 DCR に対応した認可サーバーに対してのみ OAuth を利用できます。
- 「ヘッダー認証」とは、リクエストヘッダー（`X-RCMS-API-ACCESS-TOKEN`）にアクセストークンを設定して認証できることを指します。設定手順は [認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照してください。

## Kuroco の OAuth クライアント登録サポート

MCP クライアントが Kuroco に対して認可コードフローを開始するには、事前に `client_id`（コンフィデンシャルクライアントの場合は `client_secret` も）が必要です。Kuroco では、これを取得する方法を 2 通り用意しています。

1. **CIMD（クライアント ID メタデータドキュメント）** — `client_id` 自体が HTTPS の URL であり、そのクライアントを説明する小さな JSON ドキュメント（`redirect_uris`、`client_name` など）を返します。Kuroco は初回利用時にこのドキュメントを取得・検証するため、クライアントごとの管理画面操作は不要です。Claude、Claude Code、ChatGPT、GitHub Copilot Chat はこの方式を利用します。**CIMD は MCP のクライアント登録方式として現在デフォルトかつ推奨の方式です** — [MCP の認可仕様](https://modelcontextprotocol.io/specification/draft/basic/authorization/client-registration#dynamic-client-registration) の最新ドラフトでは、旧来の動的クライアント登録（DCR）は非推奨と明記されています。
2. **クライアントの手動登録** — 管理者が Kuroco 管理画面でクライアントを事前登録し、発行された `client_id`（該当する場合は `client_secret` も）を MCP クライアントの設定担当者に渡します。CIMD に対応していないクライアント（例：Cursor）や、クライアントを明示的に管理したい場合に利用します。

Kuroco は OAuth の動的クライアント登録（RFC 7591 の `POST /register` フロー）を**実装していません**。これは上記の非推奨化に沿った対応です。RFC 7591 の DCR のみに対応し、手動設定の手段を持たないクライアントは、Kuroco に対して OAuth を完了できません。

## リソース識別子とスコープ付きエンドポイント

Kuroco は MCP の要件に従い、クライアントが RFC 8707 の `resource` パラメータとして **MCP サーバーの正規 URI** を送ることと、サーバーが自身向けに発行されたトークンのみを受け付けることを前提としています。つまり、**クライアントに設定した MCP サーバー URL がリソース識別子であり、トークンはその URL に紐付きます。**

これが特に重要になるのは、URL にエンドポイントのスコープ指定セグメントを持つ **Admin MCP** です。

```text
https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/all
https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/topics_group_1,member/readonly
```

これらの URL はそれぞれ**別個の OAuth リソース**です。`x/topics_group_1,member/readonly` で取得したトークンを `x/all` に対して使うと `401` で拒否されるため、URL を絞ることは実際に認可範囲を絞ることになります（ツール一覧のフィルタにとどまりません）。実務上の注意点は次のとおりです。

- 付与したい**スコープ付き URL そのもの**をクライアントに設定してください。ベースとなる `/direct/rcms_api/admin_mcp/` は MCP エンドポイントではなく `400` を返します（スコープ指定は必須です）。
- リソース／オーディエンスを明示的に設定する項目があるクライアント（Codex の `oauth_resource`、独自 SDK クライアント等）では、同じスコープ付き URL を設定するか、未設定にしてディスカバリに任せてください。
- スコープを変更すると URL が変わるため、クライアントは再認可が必要になり、新しいトークンを受け取ります。
- スコープ付き URL ごとに専用の Protected Resource Metadata ドキュメントが配信されます（例：`/.well-known/oauth-protected-resource/direct/rcms_api/admin_mcp/x/all`）。サーバー URL からメタデータ URL を導出するクライアントはそのまま解決でき、`401` チャレンジの `resource_metadata` を読むクライアントも同じ URL に到達します。

コンテンツ API MCP でも同じ原則が適用されます。リソース識別子は MCP サーバー URL です。

```text
https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp
```

Protected Resource Metadata ドキュメントもこの URL に対応する `/.well-known/oauth-protected-resource/rcms-api/{api_id}/mcp` で配信されるため、`401` チャレンジの `resource_metadata` を読むクライアントと、設定済みの MCP サーバー URL からメタデータ URL を導出するクライアントは同じ URL に到達します。リソース／オーディエンスを明示的に設定する項目があるクライアントでは、この MCP サーバー URL を設定するか、未設定にしてディスカバリに任せてください。同じ API の REST エンドポイント（`/rcms-api/{api_id}`）は別の OAuth リソースであり、MCP 用に取得したトークンでは呼び出せません。

## Kuroco 側の設定

OAuth ログインは、セキュリティが **動的アクセストークン** または **Cookie** に設定されている API で発生します。セキュリティが **静的アクセストークン**・**特権付き静的トークン** の API は OAuth ではなく、`X-RCMS-API-ACCESS-TOKEN` ヘッダーによるトークン認証を使用します（[認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照）。公開エンドポイント（セキュリティ = `なし`）の場合、MCP サーバーをクライアントに追加する手順自体は同じですが、認証するものがないため OAuth ログインの手順は発生しません。

:::caution
公開エンドポイントの使用は推奨しません。認証が不要なため URL が知られれば誰でも API にアクセスでき、リクエストの発信元も追跡できません。公開エンドポイントを使用する場合は、読み取り専用のエンドポイントに限定し、公開しても問題のないデータのみを対象にしてください。書き込みエンドポイントを認証なしで公開することは避けてください。
:::

Kuroco の OAuth は、トークンを発行する **認可サーバー** と、その配下に任意で作成する 1 つ以上の **登録済みクライアント** を中心に構成されています。最初に発行元 (Issuer) URL を確認し、続いて 2 通りの方法から設定方法を選択します。

### 発行元 (Issuer) URL を確認する

OAuth 接続では、Kuroco 管理画面に表示される **発行元 (Issuer) URL** が認可サーバーを識別する URL です。URL は次の形式です。

```text
https://your_site_key.g.kuroco-mng.app/direct/login/oauth_idp/{idpid}
```

この URL は形式を示す例です。URL を手動で組み立てず、OAuth Authorization Server 編集画面（`/management/external/memberregist_sso_oauth_idp_edit/`）に表示される値をそのまま使用します。Admin MCP の場合は、Admin MCP 設定画面（`/management/rcms_api/admin_mcp_info/`）でも確認できます。

MCP クライアントに **Issuer URL** または **OAuth Issuer** の入力欄がある場合は、この URL を入力します。入力欄がなく OAuth の自動検出に対応しているクライアントでは、MCP サーバー URL を登録すると認可サーバーの情報が検出されます。その場合も、検出された認可サーバーが意図した接続先かを、管理画面の **発行元 (Issuer) URL** と照合します。

**MCP サーバー URL** または **Server URL** の入力を求められた場合は、Issuer URL ではなく、利用する MCP サーバーの URL を入力します。MCP サーバー URL の形式は [MCP サーバ リファレンス](/ja/docs/reference/mcp-server/) を参照してください。

**Client ID** または **Client Secret** の入力を求められた場合は、[クライアントを手動登録する方法](#クライアントを手動登録する方法)を利用する場合のみ、OAuth Authorization Server クライアントの保存時に発行された値を入力します。CIMD を利用する場合は入力しません。

### CIMD（クライアント ID メタデータドキュメント）を使う方法

Kuroco では、初めて必要になったタイミングで **Admin MCP (default)**（管理系 MCP エンドポイント用）と **Kuroco MCP API (default)**（`/rcms-api/{api_id}/mcp` で公開されるコンテンツ API 用）という 2 つのデフォルト認可サーバーが自動的に作成されます。ほとんどの場合は、これらのデフォルト認可サーバーのどちらかを編集し、CIMD が未有効であれば有効化するだけで済みます。新しいカスタム認可サーバーの作成は、コンテンツ API ごとに異なるスコープ／グラントタイプで個別の認可サーバーを用意したい場合など、より高度な構成が必要な場合にのみ必要です。

#### デフォルトの認可サーバーを使う

管理画面で **外部システム連携 > ID連携 > OAuth Authorization Server** を開きます。

公開したいエンドポイントに対応するデフォルトの認可サーバー（**Admin MCP (default)** または **Kuroco MCP API (default)**）を開き、**クライアント ID メタデータドキュメント（URL クライアント ID）** が未有効であれば有効化します。

#### 新しいカスタム認可サーバーを作成する

同じ一覧画面から **追加** をクリックし、以下を設定します。

| 項目 | 説明 |
|-------|-------------|
| **名前** | この認可サーバーを識別するための自由入力ラベルです。 |
| **用途** | この認可サーバーが保護する対象です。`API`（`/rcms-api/{api_id}/mcp` で公開されるコンテンツ API）、`Management`、`AdminMCP`（管理系 MCP エンドポイント、`/direct/rcms_api/admin_mcp/...`）から選択します。**作成後は変更できません。** `Management`／`AdminMCP` について、サイト全体で有効化できる認可サーバーはそれぞれ 1 つのみです。 |
| **クライアント ID メタデータドキュメント（URL クライアント ID）** | **これが CIMD の有効／無効を切り替えるスイッチです。** 有効にすると、クライアントはメタデータ URL 自体を `client_id` として認証できるようになります（例：Claude Code、ChatGPT）。 |
| **対応するグラントタイプ** | `authorization_code`、`refresh_token`、`client_credentials` のうち、クライアントに必要なものを選択します。 |
| **許可するスコープ** | この用途向けのスコープカタログです。`AdminMCP` の場合、個々のスコープはチェックボックスとして表示されません。代わりに、後述するクライアントごとの単一の権限レベル選択（**読み取り専用**／**読み書き**／**全権限**）に応じて、保存時にスコープが自動的に割り当てられます（読み取り専用 = `mcp:tools.read`、読み書き = `mcp:tools.read` + `mcp:tools.write`、全権限 = `mcp:admin`。ツール一覧取得用の `mcp:tools.list` はいずれのレベルでも自動的に付与されます）。 |
| **アクセストークン有効期間** / **リフレッシュトークン有効期間** / **認可コード有効期間** | トークンの有効期間を秒単位で指定します（デフォルト：3600 / 2592000 / 60）。 |

**用途** は作成時に選択する必要があり、後から変更できません。

作成後、`API` 用途の認可サーバーは API 構成一覧（`/management/rcms_api/api_list/`）から特定のコンテンツ API に割り当てられます。対象 API の **MCP設定** タブを開き、**OAuth Authorization Server** のドロップダウンから選択してください。

対象の認可サーバーで CIMD を有効化すれば、CIMD に対応したクライアント側では追加の設定は不要です。そのまま各クライアントの **CIMD** の節に進んでください。

:::note CIMD クライアントは管理画面のクライアント一覧に追加されません
CIMD で接続するクライアントは、認可のたびにクライアント自身のメタデータ文書から解決されるため、Kuroco 側にクライアントとして登録されず、管理画面のクライアント一覧にも表示されません。認可サーバーで CIMD を有効化すると、サイト管理者がクライアントを個別に登録しなくても、利用者が各自のログインと同意画面での承認だけで接続できるようになります。接続できる範囲は、ログインした本人の権限と、トークンに紐付くリソース（MCP サーバー URL）・スコープに制限されます。

クライアントを 1 件ずつ登録・管理したい場合は、CIMD を有効化せず [クライアントを手動登録する方法](#クライアントを手動登録する方法) を利用してください。
:::

### クライアントを手動登録する方法

以下の各クライアントの **クライアントの手動登録** の節で client_id／secret を直接設定するよう案内されている場合（例：**Cursor**）に利用します。

対象の認可サーバーの配下にある **外部システム連携 > ID連携 > OAuth Authorization Server > クライアント** を開きます。

以下を設定します。

| 項目 | 説明 |
|-------|-------------|
| **クライアント名** | 自由入力のラベルです（例：「Cursor」）。 |
| **トークンエンドポイント認証方式** | PKCE を使うパブリッククライアント（デスクトップアプリなど、Cursor に推奨）の場合は `none`、シークレットを保持できるコンフィデンシャルクライアントの場合は `client_secret_basic` または `client_secret_post` を選択します。 |
| **リダイレクト URI** | 同意後に MCP クライアントがリダイレクトする、正確なコールバック URL を 1 行に 1 つずつ指定します。この値は MCP クライアント側で固定されているため、そのクライアントのドキュメントや設定画面で正しい値を確認してください。`authorization_code` を選択したグラントタイプに含める場合は必須です。 |
| **対応するグラントタイプ** | 通常は `authorization_code` + `refresh_token` です。`client_credentials` を使う場合は、`none` 以外の認証方式と、紐付けるサービスメンバーが必要です。 |
| **許可するスコープ** | 用途のスコープカタログと、親の認可サーバーの **許可するスコープ** の積集合から選択します。`AdminMCP` の認可サーバーの場合、これは個別のスコープ選択ではなく、単一の権限レベル選択（**読み取り専用** / **読み書き** / **全権限**）になります。 |
| **有効** | クライアントを有効化します。 |

保存すると、Kuroco が **クライアント ID** を自動生成します。**トークンエンドポイント認証方式** が `none` 以外の場合は **クライアントシークレット** も生成され、**その場で一度だけ** 表示されます。以降は再表示できないため、すぐに控えてください。紛失した場合は編集画面の「シークレットを再生成」を使用します。

発行された **クライアント ID**（該当する場合は **クライアントシークレット** も）と、認可サーバーのメタデータ URL に記載されたトークン／認可エンドポイントを、MCP クライアントの設定担当者に渡してください。

#### 認可サーバーのメタデータ URL

OAuth Authorization Server 編集画面（`/management/external/memberregist_sso_oauth_idp_edit/`）には、認可サーバー固有の **メタデータ URL** が表示されます。「Authorization URL」や「Token URL」の入力を求められた場合は、メタデータ URL の JSON ドキュメントに記載された `authorization_endpoint` と `token_endpoint` の値を入力します。このドキュメントには、`issuer`、対応するグラントタイプ、スコープも記載されています。

## client_credentials でトークンを取得する

CI や常駐サービスなど、ブラウザでの対話的な認可を実行できない環境向けのグラントです。ユーザーの同意画面を経由せず、クライアント自身の資格情報でアクセストークンを取得します。

### クライアント側の対応状況

主要な MCP クライアントは、いずれも `client_credentials` グラント自体を実行する機能を持ちません。トークンの取得は利用者側（スクリプトや CI のジョブ）で行い、クライアントには取得済みのアクセストークンを `Authorization: Bearer` ヘッダーとして設定します。クライアントから見ると、これは固定のリクエストヘッダーであり、トークンの更新や再取得は行われません。

| クライアント | `client_credentials` の実行 | 取得済みトークンの受け渡し |
|------|:---:|------|
| Claude Code | ✕ | ○ `--header "Authorization: Bearer ..."`（`.mcp.json` の値は `${VAR}` 形式の環境変数展開に対応） |
| OpenAI Responses API の MCP ツール | ✕ | ○ ツール定義の `authorization` にトークンを指定 |
| ChatGPT / OpenAI Playground のコネクタ | ✕ | ✕ |
| GitHub Copilot coding agent | ✕ | ○ `headers` に Bearer ヘッダーを指定 |

:::note
対話的に利用するクライアントで `client_credentials` を使う場合、トークンの自動更新は行われません（後述のとおりリフレッシュトークンは発行されません）。有効期限が切れたら取得し直してヘッダーを設定し直す必要があるため、常用する用途には向きません。対話的なクライアントでは `authorization_code` を利用してください。
:::

### Kuroco 側の設定

`client_credentials` を使うクライアントは、CIMD ではなく[クライアントを手動登録する方法](#クライアントを手動登録する方法)で登録します（CIMD のクライアントはシークレットを持たないため利用できません）。次の条件をすべて満たす必要があります。

| 設定箇所 | 必要な値 |
|------|------|
| 認可サーバーの **対応するグラントタイプ** | `client_credentials` を含める |
| クライアントの **対応するグラントタイプ** | `client_credentials` を含める |
| クライアントの **トークンエンドポイント認証方式** | `client_secret_basic` または `client_secret_post`（`none` は不可） |
| クライアントの **サービスメンバー** | トークンの主体となるメンバーを指定する |
| クライアントの **対象リソース**（`AdminMCP` の場合） | 接続するスコープ付き URL を完全一致で指定する（必須） |
| クライアントの **対象APIのMCPサーバ**（`API` の場合） | 接続する MCP サーバーを選択する |

### トークンを取得する

トークンエンドポイントの URL は、認可サーバーのメタデータドキュメントの `token_endpoint` を参照してください（[認可サーバーのメタデータ URL](#認可サーバーのメタデータ-url)）。

```bash
curl -s -X POST "https://your_site_key.g.kuroco.app/direct/login/oauth_idp/{idp_id}/token" \
  -u "{client_id}:{client_secret}" \
  -d "grant_type=client_credentials" \
  -d "resource=https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/all"
```

- `resource`（RFC 8707）は必須です。クライアントの **対象リソース** と完全に一致する値を指定します。
- `-u` は `client_secret_basic` の場合の指定です。`client_secret_post` の場合は `-d "client_id=..." -d "client_secret=..."` を使用します。
- `scope` は省略できます。省略した場合はクライアントに設定された権限レベル（`AdminMCP` の場合は **読み取り専用** / **読み書き** / **全権限**）に応じたスコープが付与されます。

:::caution
`client_credentials` ではリフレッシュトークンは発行されません。アクセストークンの有効期限（認可サーバーの **アクセストークン有効期間**、デフォルト 3600 秒）が切れた場合は、同じリクエストでトークンを取得し直してください。
:::

主なエラーレスポンス:

| `error` | 主な原因 |
|------|------|
| `unauthorized_client` | 認可サーバーまたはクライアントの **対応するグラントタイプ** に `client_credentials` が含まれていない／**トークンエンドポイント認証方式** が `none` になっている |
| `invalid_client` | クライアントに **サービスメンバー** が設定されていない／クライアント認証に失敗している |
| `invalid_target` | `resource` パラメータを送っていない／クライアントの **対象リソース** と一致しない |
| `invalid_scope` | 要求したスコープが認可サーバーまたはクライアントの許可範囲を超えている |

### クライアントに設定する

取得したアクセストークンを `Authorization: Bearer` ヘッダーとして渡します。Claude Code の例:

```bash
export KUROCO_MCP_TOKEN="取得したアクセストークン"

claude mcp add --transport http kuroco-admin \
  https://your_site_key.g.kuroco.app/direct/rcms_api/admin_mcp/x/all \
  --header "Authorization: Bearer ${KUROCO_MCP_TOKEN}"
```

MCP サーバーの URL は、トークン取得時に指定した `resource` と同じ URL にしてください。異なる URL を指定すると、トークンのオーディエンスが一致せず `401` で拒否されます。

:::note
これは OAuth の Bearer トークンを渡す方法であり、`X-RCMS-API-ACCESS-TOKEN` ヘッダーによる[認証ヘッダー](/ja/docs/reference/mcp-client-configuration-authentication-header/)の方式とは異なります。静的アクセストークン・特権付き静的トークンによるヘッダー認証はコンテンツ API の MCP サーバー（`/rcms-api/{api_id}/mcp`）専用で、Admin MCP では利用できません。
:::

## チャットベースのクライアント

### Jan

Jan はヘッダー認証で Kuroco に接続できます。MCP 連携はサーバー URL と静的なヘッダー／環境変数の設定に対応しており、[認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) の設定方法を利用してください。なお、OAuth の認可コードフロー、CIMD、クライアントの手動登録はいずれもサポートしていません。

### Claude（Web / Desktop / Mobile）

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化した上で、以下を行います。

1. **Settings > Connectors** を開きます。
2. **Add custom connector** をクリックします。
3. リモート MCP URL（例：`https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp`）を入力します。
4. **Connect** をクリックすると、Kuroco の認可サーバーに対する OAuth 同意画面がブラウザで開きます。追加の設定は不要です。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Claude のコネクタのコールバックに一致するリダイレクト URI を指定して Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、以下を行います。

1. **Settings > Connectors** を開きます。
2. **Add custom connector** をクリックします。
3. リモート MCP URL を入力します。
4. **Advanced settings** を展開し、Kuroco が発行した `client_id`／`client_secret` を入力します。
5. **Connect** をクリックして OAuth 同意フローを完了します。

OAuth 認証を利用した Kuroco コネクタの登録手順は [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/) を参照してください。

公式ドキュメント:
- [Building custom connectors: authentication](https://claude.com/docs/connectors/building/authentication)
- [Getting started with custom connectors using remote MCP](https://support.claude.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp)

### ChatGPT Apps（Developer mode）

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化した上で、以下を行います。

1. ワークスペース／ユーザーロールで Developer mode を有効化します。
2. **Apps > Create** を開きます。
3. MCP エンドポイントを入力すると、追加の設定なしに接続が完了します。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、以下を行います。

1. ワークスペース／ユーザーロールで Developer mode を有効化します。
2. **Apps > Create** を開きます。
3. MCP エンドポイントを入力します。
4. プロンプトが表示されたら、手動登録した `client_id`／`client_secret` を入力します。

公式ドキュメント:
- [Developer mode, and MCP apps in ChatGPT (beta)](https://help.openai.com/en/articles/12584461-developer-mode-apps-and-full-mcp-connectors-in-chatgpt-beta)

### Slackbot

Slackbot は CIMD に対応していません。OAuth で Kuroco に接続する唯一の方法は、クライアントの手動登録です。

#### CIMD

Slackbot では未対応です。

#### クライアントの手動登録

以下の設定で Kuroco にクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。
- **リダイレクト URI**: `https://oauth2.slack.com/external/auth/callback`
- **トークンエンドポイント認証方式**: `client_secret_post`

続いて、Slack 側で以下を行います。

1. [api.slack.com/apps](https://api.slack.com/apps) で Slack アプリを新規作成します。
2. アプリ設定の **MCP Servers** セクションを開き、**Add MCP Server** をクリックします。
3. **Name** と Kuroco MCP エンドポイントの **URL** を入力し、**Auth** に **Manual OAuth** を設定します。
4. Kuroco が発行した **Client ID** と **Client Secret** を入力します。**Authorization URL** と **Token request URL** は認可サーバーのメタデータ URL から取得します。**Use PKCE (Proof Key for Code Exchange)** を有効化し、残りの項目は空欄のままにします。

追加が完了すると、Slack の任意の会話で Slackbot から MCP サーバーのツールを利用できるようになります。

## コーディングアシスタント

### Claude Code

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化します。Claude Code は CIMD 対応を自動検出し、自身がホストするクライアントメタデータドキュメント（`https://claude.ai/oauth/claude-code-client-metadata`）を利用するため、Kuroco 側での追加設定は不要です。

```bash
claude mcp add --transport http kuroco https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp
claude mcp login kuroco
```

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、発行された資格情報を直接指定します。

```bash
claude mcp add --transport http kuroco https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp \
  --client-id "your-client-id" --client-secret "your-client-secret"
claude mcp login kuroco
```

公式ドキュメント:
- [Claude Code MCP](https://docs.claude.com/en/docs/claude-code/mcp)

### Codex CLI

Codex CLI は、`~/.codex/config.toml` の `[mcp_servers.<name>.oauth]` に事前登録した `client_id` を設定することで OAuth に対応しています。CIMD には対応しておらず、`client_secret` を設定する手段もないため、Kuroco 側では PKCE を利用する**パブリッククライアント**として登録する必要があります。

#### CIMD

Codex CLI は CIMD に対応していません。

#### クライアントの手動登録

Kuroco でクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。設定値は次のとおりです。

- **Token Endpoint Auth Method**: `none` — Codex は client_secret を保存できず、PKCE で認証します。
- **リダイレクトURI**: Codex は `http://127.0.0.1:{ポート}/callback/{サーバー固有ID}` 形式のループバックリダイレクト URI を生成します。ポートはログインごとにランダムですが、Kuroco はループバックのリダイレクト URI をポート無視で照合し（RFC 8252）、パス部分は MCP サーバー URL ごとに固定なので、URI の登録は一度だけで済みます。正確な値を確認するには、下記の `config.toml` 設定を済ませたうえで `codex mcp login kuroco` を一度実行します。初回は Kuroco のエラーページ（「redirect_uri does not match a registered URI」）で止まるので、ブラウザのアドレスバーに表示されている認可 URL の `redirect_uri` クエリパラメータをコピーし、クライアントのリダイレクト URI として登録してから再度ログインしてください。

次に `~/.codex/config.toml` を設定します。

```toml
[mcp_servers.kuroco]
url = "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp"

[mcp_servers.kuroco.oauth]
client_id = "your-oauth-client-id"
```

ログインします。

```bash
codex mcp login kuroco
```

任意項目の `scopes` と `oauth_resource` は通常は省略できます。省略した場合、Kuroco はクライアントに許可されたスコープと認可サーバーのデフォルトリソースを適用します。`oauth_resource` を設定する場合は `url` と同じ URL を指定してください（MCP サーバー URL がリソース識別子です。[リソース識別子とスコープ付きエンドポイント](#リソース識別子とスコープ付きエンドポイント) を参照）。

公式ドキュメント:
- [Model Context Protocol – Codex](https://developers.openai.com/codex/mcp)

### Cursor

Cursor はデフォルトで RFC 7591 の DCR を実行しますが、Kuroco はこれを実装しておらず、CIMD にも対応していません。OAuth で Kuroco に接続する唯一の方法は、クライアントの手動登録です。

#### CIMD

Cursor では未対応です。

#### クライアントの手動登録

Cursor の固定コールバック URL を `redirect_uris` に設定して、Kuroco にクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。
- Web: `https://www.cursor.com/agents/mcp/oauth/callback`
- Desktop: `cursor://anysphere.cursor-mcp/oauth/callback`

続いて `mcp.json` を直接設定します。

```json
{
  "mcpServers": {
    "kuroco": {
      "url": "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp",
      "auth": {
        "CLIENT_ID": "your-oauth-client-id",
        "CLIENT_SECRET": "your-oauth-client-secret",
        "scopes": ["your", "selected", "scopes"]
      }
    }
  }
}
```

公式ドキュメント:
- [Cursor MCP docs](https://docs.cursor.com/context/mcp)

### GitHub Copilot Chat（VS Code）

VS Code の MCP クライアントは、まず CIMD を試み、次に DCR（Kuroco は未対応）を試み、どちらも利用できない場合に `client_id`／`client_secret` の手動入力を求めます。

#### CIMD

対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化します。サーバー URL のみを設定します。

```json
{
  "servers": {
    "kuroco": {
      "type": "http",
      "url": "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp"
    }
  }
}
```

`oauth` ブロックは不要です — Kuroco からの `401` と `WWW-Authenticate` レスポンスをきっかけにネゴシエーションが開始されます。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録します（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）。VS Code はサーバー追加時に `client_id`／`client_secret` の入力を対話的に求めます。保存済みの資格情報はその後 **Accounts メニュー > Manage Trusted MCP Servers** から管理できます。

公式ドキュメント:
- [Using MCP with GitHub Copilot](https://docs.github.com/copilot/how-tos/context/model-context-protocol)
- [VS Code MCP configuration reference](https://code.visualstudio.com/docs/copilot/reference/mcp-configuration)

### GitHub Copilot coding agent

coding agent はリモート MCP サーバーに対する OAuth をサポートしていません — GitHub のドキュメントにも明記されており、CIMD・クライアントの手動登録のいずれも対象外です。代わりに `COPILOT_MCP_` プレフィックス付きのリポジトリシークレットと、静的な Bearer ヘッダーを使用します。

```json
{
  "mcpServers": {
    "kuroco": {
      "type": "http",
      "url": "https://your_site_key.g.kuroco.app/rcms-api/{api_id}/mcp",
      "headers": {
        "Authorization": "Bearer $COPILOT_MCP_KUROCO_TOKEN"
      }
    }
  }
}
```

この方式を使うには、対象 API のセキュリティを OAuth ではなく **静的アクセストークン** または **特権付き静的トークン**（[認証ヘッダーによる MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration-authentication-header/) を参照）に設定する必要があります。

公式ドキュメント:
- [Extending Copilot coding agent with MCP](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/coding-agent/extend-coding-agent-with-mcp)

## カスタム実装

### Python / TypeScript / その他

公式の MCP SDK が提供する OAuth クライアントのサポートを利用してください（多くの SDK が PKCE 付き認可コードフローを実装しており、任意の `client_id` を指定できます）。

#### CIMD

クライアントが CIMD に対応している場合は、HTTPS の URL に小さな JSON ドキュメントをホストし、その URL を `client_id` として使用します。対象の Kuroco の認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化してください。

#### クライアントの手動登録

クライアントの手動登録を利用する場合は、Kuroco にクライアントを登録し（[クライアントを手動登録する方法](#クライアントを手動登録する方法) を参照）、発行された `client_id`／`client_secret` と、認可サーバーのメタデータ URL に記載された認可／トークンエンドポイントをクライアントに設定してください。

Kuroco は RFC 7591 の DCR を実装していないため、`POST /register` に依存するカスタムクライアントは Kuroco に対して動作しません。

## 関連ドキュメント
- [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/)
- [Claude.ai での MCP コネクタの登録方法](/ja/docs/tutorials/claude-ai-mcp-connector-setup/)
- [静的アクセストークンによるAPIアクセス制限の方法](/ja/docs/tutorials/restricting-api-access-with-statictoken/)
- [API セキュリティ](/ja/docs/management/api-security/)
