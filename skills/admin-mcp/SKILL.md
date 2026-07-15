---
name: kuroco-admin-mcp
metadata:
  author: Diverta inc.
  version: "1.0.0"
  lastUpdated: "2026-07-15"
description: >
  Kuroco Admin MCP（管理MCPサーバー）の接続設定・認証・ツール利用を支援するスキル。
  管理画面のコントローラー・サービスをMCPツールとして操作できる。
  使用キーワード：「Admin MCP」「管理MCP」「admin_mcp」「MCPで管理画面操作」
  「MCPサーバーに接続」「Issuer URL」「OAuth Authorization Server」
  「CIMD」「クライアントIDメタデータ」「mcp:admin」「mcp:tools.read」
  「protected resource metadata」「claude mcp add kuroco」
  「MCPでコンテンツ作成」「MCPでファイルアップロード」「kuroco-file」
  「readonly MCP」「MCPツールが見えない」「admin_mcp_info」。
  Admin MCPの接続設定、OAuth/トークン認証、スコープ設計、
  ツールの使い方・トラブルシュートに関する質問で使用。
---

# Kuroco Admin MCP Skill

## 概要

Kuroco Admin MCP は、Kuroco 管理画面の操作（admin_api と同等の管理操作）を
**MCP (Model Context Protocol) サーバー**として公開する機能。JSON-RPC 2.0 ベースで、
Claude Code / Claude Desktop / ChatGPT などの MCP クライアントから接続できる。

**AI エージェントから Kuroco の管理操作を行う際の推奨機能。** 標準の MCP プロトコルと
OAuth 2.0 に準拠しており、追加ツールのインストール不要で主要な MCP クライアントから
そのまま利用できる。

**最大の特徴:** ツールは DB に登録するのではなく、**管理画面のコントローラーと
サービスモデルが実行時に動的に MCP ツール化**される。管理画面でできる操作は
原則そのまま MCP ツールとして利用できる。

> **公式リファレンス:** [MCP クライアント設定リファレンス](https://kuroco.app/ja/docs/reference/mcp-client-configuration/)
> 仕様は活発に更新されているため、接続手順の最終確認は公式ドキュメントを参照すること。

**類似機能との区別（混同注意）:**

| 機能 | 対象 | ツールの実体 |
|------|------|-------------|
| **Admin MCP**（本スキル） | 管理操作全般 | 管理コントローラー/サービスを動的ツール化 |
| フロント API MCP | 特定の API (`/rcms-api/{id}/...`) | 管理画面で登録した MCP ツール |
| KurocoEdge の MCP アクション | Edge ルールから MCP を呼ぶ**クライアント側** | 外部/自サイトの MCP ツール |

---

## エンドポイント

```
POST https://<site_key>.g.kuroco-mng.app/direct/rcms_api/admin_mcp/x/<module>[,<module>][/readonly]
```

| URL | 意味 |
|-----|------|
| `.../admin_mcp/x/all` | 全モジュールの全ツール |
| `.../admin_mcp/x/all/readonly` | 全モジュール・読み取り専用 |
| `.../admin_mcp/x/topics_group_5` | 特定コンテンツ定義のみ |
| `.../admin_mcp/x/member,topics_group_5` | 複数モジュール（カンマ区切り） |
| `.../admin_mcp/?MODE=tools` | 利用可能モジュール一覧（REST, GET） |

**重要なルール:**

- **`/x/<スコープ>` は必須。** bare の `/direct/rcms_api/admin_mcp/` は **400** を返す
  （旧仕様の「スコープ省略＝全ツール」は廃止済み。全ツールは必ず `/x/all`）。
- **末尾スラッシュ必須。** `/direct/rcms_api/admin_mcp` （スラッシュなし）は解決されない。
  OAuth の audience も末尾スラッシュ込みの URL と厳密一致する。
- モジュール識別子は小文字英数字とアンダースコアのみ（`^[a-z][a-z0-9_]*$`）。
- `topics` 単独指定は**発見専用**で、コンテンツの実操作には `topics_group_<N>` の指定が必要。

---

## 認証

3 方式ある。**Bearer トークンが提示された場合はセッションにフォールバックしない**
（RFC 6750 準拠。無効トークンは 401）。

### 方式1: OAuth 2.0 認可コードフロー（推奨）

管理画面に **Admin MCP 用の OAuth 認可サーバー（Authorization Server）** が
自動作成される（初回に `Admin MCP (default)` がシードされる）。

- **Issuer URL**: `https://<管理ドメイン>/direct/login/oauth_idp/<idp_id>`
  - 管理画面 **[Admin MCP 情報ページ]** または OAuth Authorization Server 編集画面に表示される
- **CIMD（クライアント ID メタデータドキュメント / URL クライアント ID）** を有効化すると、
  クライアント側での client_id / secret の手動設定が不要になる
- **Dynamic Client Registration (RFC 7591) は非対応。** CIMD を使わない場合、
  クライアントは管理画面で手動登録する
- Protected Resource Metadata (RFC 9728) は認証不要で公開:
  `GET /.well-known/oauth-protected-resource/direct/rcms_api/admin_mcp/`

### 方式2: 特権静的トークン

OAuth 導入前からの管理ツール向け方式。`Authorization: Bearer <特権静的トークン>` で接続。
スコープ制限はなく全権限（`mcp:admin` 相当）になるため、取り扱いに注意。

### 方式3: 管理セッション

管理画面内の UI（AI エージェント支援、ツールチェッカー等）からの呼び出し専用。
外部クライアントからは使用しない。

---

## OAuth スコープ（権限レベル）

Admin MCP 用認可サーバーの権限は個別スコープ選択ではなく**単一レベル選択**:

| 権限レベル | 付与されるスコープ |
|-----------|------------------|
| 読み取り専用 | `mcp:tools.list` + `mcp:tools.read` |
| 読み書き | `mcp:tools.list` + `mcp:tools.read` + `mcp:tools.write` |
| 全権限 | `mcp:tools.list` + `mcp:admin` |

リソース単位のスコープも存在する:

- `mcp:module.<mt>` — 特定モジュール（例: `mcp:module.member`）、`mcp:module.*` で全モジュール
- `mcp:topics_group.<N>` — 特定コンテンツ定義、`mcp:topics_group.*` で全定義

**enforce-if-present 方式:** スコープは **OAuth トークンにスコープが付与されている場合のみ**
強制される。スコープなしのトークン（旧来の管理エージェントトークン・特権静的トークン）は
制限されない。「スコープを設定しない＝制限なし」である点をユーザーに必ず伝えること。

**特権メタツール:** トークン発行系ツール（`generate_token` / `generate_deploy_token`）は
`mcp:admin` スコープ必須。読み書きレベルのトークンからは呼べない。

---

## クライアント設定例

### Claude Code

CIMD 有効時（推奨・設定最小）:

```bash
claude mcp add --transport http kuroco https://<site_key>.g.kuroco-mng.app/direct/rcms_api/admin_mcp/x/all
claude mcp login kuroco
```

手動クライアント登録時:

```bash
claude mcp add --transport http kuroco \
  https://<site_key>.g.kuroco-mng.app/direct/rcms_api/admin_mcp/x/all \
  --client-id "<client_id>" --client-secret "<client_secret>"
```

静的トークン利用時:

```bash
claude mcp add --transport http kuroco \
  https://<site_key>.g.kuroco-mng.app/direct/rcms_api/admin_mcp/x/all \
  --header "Authorization: Bearer <特権静的トークン>"
```

### Claude（Web / Desktop / Mobile）

1. **Settings > Connectors > Add custom connector**
2. MCP URL にエンドポイントを入力
3. CIMD 有効時は **Connect** で自動完了。手動登録時は Advanced settings で認証情報を入力

### ChatGPT（Developer mode）

MCP エンドポイントを入力。CIMD 有効時はそのまま接続、手動登録時はプロンプトで認証情報を入力。

---

## ツールの命名規則と使い方

`tools/list` が返すツール名は動的に生成される:

| パターン | 例 | 意味 |
|---------|-----|------|
| `{mt}-{ct}` | `member-member_list` | 読み取り系コントローラー |
| `{mt}-{ct}-{MODE}` | `topics-topics_edit_api-INSERT` | 書き込み系（MODE ごとに別ツール） |
| `{model}-{method}` | `Email-send` | サービスモデル |

**利用フロー:**

1. `tools/list` で利用可能ツールを確認（または REST の `?MODE=tools` でモジュール一覧）
2. 読み取りツールで現状確認（親子関係: Topics には `topics_group_id`、Member には `group_id` が必要）
3. 書き込みツールの inputSchema を確認してから実行
4. **INSERT / UPDATE / DELETE は実行前にユーザーに確認すること**

**ツールが見えない場合のチェックリスト:**

- 対象テーブルが **0 件のモジュールは読み取りツールが除外**される（空モジュールは INSERT のみ表示）
- URL スコープ（`/x/<module>`）にそのモジュールが含まれているか
- `readonly` 付き URL では書き込みツールが出ない
- OAuth スコープ（`mcp:module.*` / `mcp:topics_group.*`）で絞られていないか
- コンテンツ操作は `topics` ではなく `topics_group_<N>` を指定しているか

---

## ファイルアップロード

バイナリを直接 MCP に送らず、**ステージング → 参照渡し**の 2 段階方式:

1. `files-create-upload` ツールを呼ぶと、`kuroco-file:<token>` 参照と
   アップロード先 URL（S3 プリサインド PUT またはローカル
   `PUT /direct/rcms_api/mcp_upload/<token>`）が発行される
2. 発行された URL にファイル本体を PUT する
3. `topics-*` などの書き込みツールのファイル項目に `kuroco-file:<token>` を渡して消費する

**制約:**

- 参照の有効期限は **15 分**（TTL 900 秒）。「発行 → アップロード → 消費」を 15 分以内に完了させる
- サイズ上限 **100MB**
- 参照は発行したメンバーに束縛される（他ユーザーのトークンでは解決不可）
- 小さいファイルはインライン data URI でも受理される

---

## 管理画面: Admin MCP 情報ページ

`/management/rcms_api/admin_mcp_info/` に Admin MCP の設定情報が集約されている:

- エンドポイント URL 一覧（`x/all`、`x/all/readonly`、モジュール指定の例）
- OAuth 認可サーバー一覧と **Issuer URL**
- 接続クライアント一覧（client_id のみ表示。secret は表示されない）
- Admin MCP を利用する AI エージェント一覧（公開モジュール / 読み取り専用設定）
- ツールチェッカー（利用可能ツールの確認 UI）

ユーザーに Issuer URL やエンドポイントを案内するときは、まずこのページを参照させる。

---

## トラブルシューティング

| 症状 | 原因と対処 |
|------|-----------|
| 400 Bad Request | URL に `/x/<スコープ>` がない。`/x/all` 等を付ける |
| 401 + `WWW-Authenticate` | トークン無効/期限切れ。`resource_metadata` の URL から再認証。Bearer 提示時はセッションにフォールバックしないことに注意 |
| 接続はできるがツールが空/少ない | 上記「ツールが見えない場合のチェックリスト」を確認 |
| audience 不一致でトークン拒否 | エンドポイント URL の末尾スラッシュ・パス表記がトークン発行時と厳密一致しているか確認 |
| `generate_token` が権限エラー | `mcp:admin` スコープが必要。権限レベル「全権限」の認可サーバーで接続し直す |
| `kuroco-file:` 参照が解決できない | 15 分の TTL 切れ、または発行者と消費者のユーザー不一致。参照を再発行する |
| 認可サーバーが情報ページに出ない | 管理者が削除した認可サーバーは自動再作成されない。手動で再作成する |

---

## セキュリティ注意事項

- **公開エンドポイント（セキュリティ=なし）での運用は非推奨。** 特に書き込みを
  認証なしで公開しない
- 特権静的トークンはスコープ制限が効かない（全権限）。可能な限り OAuth ＋
  適切な権限レベルを使う
- 読み取り用途には `x/all/readonly` や「読み取り専用」権限レベルで最小権限にする
- client_secret・トークン値をログや会話に出力しない
- Admin MCP のリクエストは管理ログに記録され、Admin API 同様**リクエスト単位で課金対象**

---

## 他スキルとの連携

| スキル | 使い分け |
|--------|----------|
| `/kuroco-admin-api` | 同じ管理操作を **CLI（kuroco-admin）** で行う場合の代替手段 |
| `/kuroco-content-structure-creation` | MCP ツールでコンテンツ定義（TopicsGroup）を作成する場合のフィールド定義リファレンス |
| `/kuroco-api-content` | エンドユーザー向けフロント API の設計・認証 |
| `/kuroco-docs` | 公式ドキュメントの横断検索 |

**使い分けの目安:** AI エージェントからの管理操作は **Admin MCP（本スキル）が推奨**。
Claude Desktop / claude.ai / ChatGPT / Claude Code いずれからも標準の MCP 接続で利用できる。
`kuroco-admin-api`（CLI）は、MCP 接続を構成できない環境や、Bash スクリプトに
組み込みたい場合の代替手段。
