---
title: OpenAI Playground での MCP コネクタの登録方法
description: OpenAI の Playground に Kuroco MCP を接続し、Kuroco のデータを Playground から参照・操作できるようにする手順を説明します。
category: 外部システム連携
---

このページでは、OpenAI の Playground に Kuroco MCP を接続する手順を説明します。

MCP を接続することで、Playground 上で「プロジェクトの一覧を取得して」「ナレッジを検索して」などと質問するだけで、Kuroco のデータをもとに回答が得られるようになります。

:::caution
OpenAI Playgroundは、MCPサーバーのOAuthクライアントとして対応していません（2026年6月時点）。そのため、このページではKurocoの**特権付き静的トークン**構成での接続手順を説明します。

本番運用をOAuth IdP（動的アクセストークン）構成で構築する場合、このページの手順は本番の認証フローを再現しません。アプリケーションのコードに組み込む場合は、[OpenAI Responses APIドキュメント](https://platform.openai.com/docs/api-reference/responses)（`Authorization: Bearer <トークン>`を自前で付与してMCPを呼び出す）を参照してください。
:::

## 用語の説明

**MCP（Model Context Protocol）とは**

AI（OpenAIのモデルなど）が外部のツールやデータに接続するための標準規格です。KurocoはMCPサーバーを提供しており、PlaygroundからKurocoのAPIを直接呼び出せるようになります。

**Playgroundとは**

OpenAI Platform（`platform.openai.com`）が提供する、ブラウザ上の動作確認UIです。モデル・ツール・プロンプトを設定して、コードを書かずに挙動を確認できます。MCPサーバーは **Hosted ツール** として登録します。

**特権付き静的トークンとは**

Kuroco APIへのアクセスに使用する認証トークンです。Kuroco管理画面のSwagger UIから発行します。

## 前提条件

- Kurocoのサイトが作成済みであること
- OpenAIのアカウントがあること

MCPサーバーが有効になったKuroco APIエンドポイント（例：`https://{your-site}.g.kuroco.app/rcms-api/{id}/mcp`）が必要です。

MCPサーバーの設定がまだの場合は、先に[Model Context Protocol (MCP) と Kurocoの連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/)を参照して設定を完了させてください。

## 手順1: Kurocoで特権付き静的トークンを取得する

1. Kuroco管理画面 → [API] → 対象のAPIグループを選択します。
2. [セキュリティ]が`特権付き静的トークン`になっていることを確認します（なっていない場合は変更します）。
3. 右上の[Swagger UI]をクリックします。
4. [特権付き静的トークン]セクションの[＋生成する]をクリックします。
5. 有効期限を設定してトークンを発行し、値を控えます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/88473e15cd29131d065135cb43511737.png)

:::caution
特権付き静的トークンは外部に公開しないでください。クライアントサイドのコードやリポジトリに直接埋め込まず、環境変数やシークレットマネージャーで管理します。
:::

## 手順2: PlaygroundにMCPサーバーを追加する

1. [platform.openai.com](https://platform.openai.com/)にサインインします。最初は[Home]（ダッシュボード）が表示されます。
2. 左サイドバー（または上部ナビゲーション）の[Chat]タブをクリックします。
3. 画面中央に表示される[Create]をクリックして、新しいChatセッションを開始します。
4. 開いたセッション画面で、右側設定パネルの[Tools]セクションにある[＋Add]をクリックし、[Hosted]→[MCP server]を選択します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1621f6bdda5b5c761d8ee25db39b0df8.png)

5. [Add MCP server]ダイアログが開くので、右上の[＋Server]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2abdb1cc5644290b4659e322c75365be.png)

6. [Connect to MCP Server]フォームに以下を入力します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9dd216c353a4f1cab4785bc8a583094b.png)

| 項目 | 入力内容 |
|------|---------|
| **URL** | `https://{your-site}.g.kuroco.app/rcms-api/{id}/mcp` |
| **Label** | `kuroco`（任意の識別名） |
| **Description** | 任意（省略可） |
| **Authentication** | `Access token / API key`を選択し、手順1で取得した特権付き静的トークンを入力します |

7. [Connect]をクリックします。
8. 接続に成功すると、ツール一覧と[Approval]の設定画面が表示されるので、[Add]をクリックして完了します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/07cf6679982be9bb7d54be79d02a8a49.png)

## 手順3: 接続を確認する

MCPサーバーの接続が完了したら、Playground画面右側のチャット欄から指示を出して動作を確認します。

以下のようなプロンプトを入力します。

```text
接続したAPIに登録されているデータの一覧を取得してください
```

Playgroundが Kuroco の MCP ツールを呼び出す際は、以下の流れで処理されます。

1. Playgroundが質問の内容から適切なMCPツール（例：`knowledge_search`）を選択します。
2. デフォルト設定（毎回承認）では、ツールを実行する前に確認ダイアログが表示されます。[Approve]をクリックして実行を許可します。

![Image from Gyazo](https://diverta.gyazo.com/11504d7c7ff831581ec3c970cfc4eb62/raw)

3. PlaygroundがKuroco MCPサーバーにリクエストを送り、データを取得します。
4. 取得したデータをもとに回答が生成され、チャット画面に表示されます。

![Image from Gyazo](https://diverta.gyazo.com/9b0c4775d8f2353ed01951d488998cff/raw)

:::tip
承認なしで自動実行したい場合は、MCPサーバー追加時の[Approval]設定を[Never require approval]に変更します。ただし書き込み操作（コンテンツ作成・更新など）を含む場合は、意図しないデータ変更を防ぐため、毎回承認のままにしておくことを推奨します。
:::

接続が成功していれば、実行されたツール名が表示され、回答にKurocoから取得した内容が含まれます。

## 利用できるツール

接続後にPlaygroundに表示されるツールは、Kuroco側で各エンドポイントのMCP設定の[ツール名]に設定した名前です。表示されるツールの一覧は、MCPを有効化したエンドポイントの構成によって異なります。

たとえば、[Model Context Protocol (MCP) と Kurocoの連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/)の手順どおりに設定した場合は、以下のツールが表示されます。

| ツール名 | 操作 |
|---------|------|
| `search_topics_by_subject` | コンテンツを件名で検索する |
| `create_blog_post` | コンテンツを作成する |
| `update_blog_post` | コンテンツを更新する |

## トラブルシューティング

| 症状 | 確認箇所 |
|------|---------|
| `access forbidden`が返る | 特権付き静的トークンが正しくコピーされているか、対象APIグループでMCPサーバーが有効化されているか（手順1）、トークンに対象APIグループへのアクセス権限があるかを確認します |
| ツールが表示されない | サーバーURLが正しいか（末尾に`/mcp`が必要）を確認し、Playgroundを再読み込みして再接続を試みます |
| `OAuth Bearer token required` / `401 Unauthorized`が返る | 対象APIグループの[セキュリティ]設定が`特権付き静的トークン`になっているか確認します。`OAuth IdP`になっている場合、PlaygroundはOAuthクライアントとして未対応のため接続できません。`特権付き静的トークン`に切り替えてください |

## 関連ドキュメント

- [Model Context Protocol (MCP) と Kurocoの連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/) — Kuroco側のMCP設定ガイド
- [MCPクライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) — Static Tokenを含む認証設定の詳細

## 要確認

<!-- 公開前に削除してください -->

- ソース資料（workspace-intern PR #478）にはChatGPT版ドキュメント（OAuth接続、workspace-intern PR #481でマージ済み）への相互リンクがあったが、front_kuroco_document_site側にはまだ反映されていないため、公開中のリンクとして張れない。ChatGPT版のfront側反映が完了次第、このページと相互リンクを追加することを推奨する
