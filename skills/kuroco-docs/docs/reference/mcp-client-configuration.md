---
title: MCP クライアント設定リファレンス
description: Kuroco の MCP エンドポイントを主要な MCP クライアントへ接続するための設定手順です。
---

このページでは、Kuroco の MCP クライアント設定をまとめています。
すべての例で `https://your-kuroco-domain.com/mcp` を実際の Kuroco MCP エンドポイントに置き換えてください。

実装全体のチュートリアルは以下を参照してください。
[Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/)。

## 対応クライアント

### チャットベースのクライアント

| クライアント | MCP サポート | Kuroco に接続可能 | 実装タイプ | ヘッダー認証のサポート |
|--------|-------------|-------------------|-------------------|----------------------|
| Jan | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| Claude Desktop | ✅ | ✅ | 完全（読み取り/書き込み） | ❌ |
| Microsoft Copilot Studio | ✅ | ✅ | 完全（読み取り/書き込み） | ❌ |
| ChatGPT | ✅ | ✅ | 制限付き（読み取りのみ）* | ❌ |

### コーディングアシスタント

| クライアント | MCP サポート | Kuroco に接続可能 | 実装タイプ | ヘッダー認証のサポート |
|--------|-------------|-------------------|-------------------|----------------------|
| Claude Code | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| Codex CLI | ✅ | ❌ | ローカルのみ | ❌ |
| Cursor | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |

### カスタム実装

| クライアント | MCP サポート | Kuroco に接続可能 | 実装タイプ | ヘッダー認証のサポート |
|--------|-------------|-------------------|-------------------|----------------------|
| Python MCP Server | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| TypeScript MCP Server | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |
| その他のカスタムクライアント | ✅ | ✅ | 完全（読み取り/書き込み） | ✅ |

**実装タイプ:**
- **完全（読み取り/書き込み）**: データ取得と変更の両方に対応した完全な MCP サポート
- **制限付き（読み取りのみ）**: データ取得と検索操作のみに制限された MCP サポート
- **ローカルのみ**: リモート MCP 非対応

**注意:**
- *ChatGPT: 現在、Deep Research モードを通じて読み取り専用操作をサポートしています。Enterprise、Education、Team、Plus ユーザーが利用できます。

## MCP 接続に利用する Kuroco API のセキュリティ

### 公開エンドポイント

Kuroco 側で API のセキュリティを **なし** に設定し、対象エンドポイントで MCP を有効化します。クライアントには MCP サーバーの URL を渡すだけで接続できます。トークンやヘッダーの設定は不要です。

**ヘッダー認証のサポート** が ❌ のクライアントはこの設定のみ利用できます。

:::caution
公開エンドポイントの使用は推奨しません。認証が不要なため URL が知られれば誰でも API にアクセスでき、リクエストの発信元も追跡できません。公開エンドポイントを使用する場合は、読み取り専用のエンドポイントに限定し、公開しても問題のないデータのみを対象にしてください。書き込みエンドポイントを認証なしで公開することは避けてください。
:::

### 認証ありエンドポイント

**ヘッダー認証のサポート** が ✅ のクライアントは、アクセストークンで保護されたエンドポイントにも接続できます。これにより、公開エンドポイント以外での読み取り・書き込み操作が可能になります。セキュリティには特権付き静的トークンの使用を推奨します。

認証を設定するには：
1. セキュリティを特権付き静的トークンに設定した API の Swagger UI を開きます。
2. ページ右上の **Generate** をクリックし、必要な情報を入力してトークンを生成します。
3. 生成されたトークンをコピーし、MCP クライアントの設定でリクエストヘッダーに指定します。

ヘッダー名は `X-RCMS-API-ACCESS-TOKEN` です。具体的な設定方法は各クライアントの設定手順を参照してください。

## チャットベースのクライアント

### Jan

Jan は **Settings -> MCP Servers** から MCP サーバーを設定できます。

公式ドキュメント:
- [Using MCP in Jan](https://jan.ai/docs/mcp)

### Claude（Web / Desktop / Mobile）

Claude と Claude Desktop で remote MCP のカスタムコネクタを利用できます。
アカウントに追加したコネクタはモバイルでも利用できます。

1. **Settings > Connectors** を開きます。
2. **Add custom connector** をクリックします。
3. MCP URL に `https://your-kuroco-domain.com/mcp` を入力します。

公式ドキュメント:
- [Getting started with custom connectors using remote MCP](https://support.claude.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp)
- [Pre-built web connectors using remote MCP](https://support.claude.com/en/articles/11176164-pre-built-web-connectors-using-remote-mcp)

### Microsoft Copilot Studio

Copilot Studio は streamable HTTP の MCP に対応しています。
認証なしエンドポイント: サポートされています（オンボーディング画面で `Authentication type: None` を選択）。

1. 対象エージェントで **Tools** を開きます。
2. **Add a tool** をクリックします。
3. **Model Context Protocol** を選択します。
4. MCP サーバー URL を接続します。
5. 公開エンドポイントの場合は `Authentication type: None` を選択します。

公式ドキュメント:
- [Connect your agent to an existing MCP server](https://learn.microsoft.com/en-us/microsoft-copilot-studio/mcp-add-existing-server-to-agent)
- [Add tools and resources from MCP server](https://learn.microsoft.com/en-us/microsoft-copilot-studio/mcp-add-components-to-agent)

### ChatGPT Apps（Developer mode）

ChatGPT では Developer mode のカスタム Apps として MCP を利用します。

主な挙動:
- Business / Enterprise(Edu) では、書き込みを含む full MCP がベータ提供されています。
- Pro は Developer mode で read/fetch 権限の MCP を利用できます。
- Deep research は custom apps の read/fetch のみ対応です。
- Agent mode は custom apps を利用しません。

設定手順:
1. ワークスペース / ユーザーで Developer mode を有効化します。
2. **Apps -> Create** を開きます。
3. MCP エンドポイントとメタデータを登録します。

公式ドキュメント:
- [Developer mode, and MCP apps in ChatGPT (beta)](https://help.openai.com/en/articles/12584461-developer-mode-apps-and-full-mcp-connectors-in-chatgpt-beta)

## コーディングアシスタント

### Claude Code

基本設定（公開エンドポイント）:

```bash
claude mcp add --transport http kuroco https://your-kuroco-domain.com/mcp
claude mcp list
```

認証ありエンドポイント（`--header` は URL の**後ろ**に指定する必要があります）:

```bash
claude mcp add --transport http kuroco https://your-kuroco-domain.com/mcp --header "X-RCMS-API-ACCESS-TOKEN: your-token"
```

プロジェクトスコープで共有する場合:

```bash
claude mcp add --scope project --transport http kuroco https://your-kuroco-domain.com/mcp
claude mcp add --scope project --transport http kuroco https://your-kuroco-domain.com/mcp --header "X-RCMS-API-ACCESS-TOKEN: your-token"
```

公式ドキュメント:
- [Claude Code MCP](https://docs.claude.com/en/docs/claude-code/mcp)

### Codex CLI

remote MCP は次で登録できます。

```bash
codex mcp add kuroco --url https://your-kuroco-domain.com/mcp
codex mcp list
```

公式ドキュメント:
- [Docs MCP quickstart (Codex section)](https://developers.openai.com/resources/docs-mcp)

### Cursor

`mcp.json` 例:

```json
{
  "mcpServers": {
    "kuroco": {
      "url": "https://your-kuroco-domain.com/mcp"
    }
  }
}
```

公式ドキュメント:
- [Cursor MCP docs](https://docs.cursor.com/context/mcp)

### Zed

`settings.json` 例:

```json
{
  "context_servers": {
    "kuroco": {
      "url": "https://your-kuroco-domain.com/mcp"
    }
  }
}
```

公式ドキュメント:
- [Zed MCP docs](https://zed.dev/docs/ai/mcp)

### GitHub Copilot Chat（VS Code）

VS Code の MCP 設定（`mcp.json`）で接続できます。
認証なしエンドポイント: URL のみで設定可能です。

```json
{
  "servers": {
    "kuroco": {
      "type": "http",
      "url": "https://your-kuroco-domain.com/mcp"
    }
  }
}
```

公式ドキュメント:
- [Using MCP with GitHub Copilot](https://docs.github.com/copilot/how-tos/context/model-context-protocol)
- [VS Code MCP configuration reference](https://code.visualstudio.com/docs/copilot/reference/mcp-configuration)

### GitHub Copilot coding agent

Copilot coding agent はリポジトリ設定で MCP ツールを利用できます。
認証なしエンドポイント: サポートされています。

Kuroco 連携時の要点:
- Kuroco MCP は HTTP のツール呼び出しを提供するため、coding agent の利用モデルと一致します。

公式ドキュメント:
- [MCP and Copilot coding agent](https://docs.github.com/en/copilot/concepts/coding-agent/mcp-and-coding-agent)
- [Extending Copilot coding agent with MCP](https://docs.github.com/en/copilot/customizing-copilot/extending-copilot-coding-agent-with-mcp)

## カスタム実装

### Python / TypeScript / その他

- Python: 公式 MCP Python SDK で HTTP サーバーを公開し、クライアントへ登録します。
- TypeScript: HTTP トランスポート対応の MCP SDK でサーバーを公開し、クライアントへ登録します。
- その他言語: HTTP MCP サーバーを実装し、クライアントから `https://your-kuroco-domain.com/mcp` を参照させます。
