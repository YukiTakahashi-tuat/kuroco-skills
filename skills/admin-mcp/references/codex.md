# Codex / ChatGPT Web・WorkからAdmin MCPへ接続する

このreferenceは、CodexまたはChatGPT Web / WorkからKuroco Admin MCPを利用する場合だけ読む。

## 接続先を選ぶ

- **ChatGPT Desktop内のCodex / Codex CLI / IDE拡張**: Codexホストへ直接接続する。この3つは同じCodex MCP設定を共有する。
- **通常のChatGPT Web / Work**: リモートMCPを含むプラグインとしてワークスペースへ登録する。ChatGPT WebはローカルのCodex MCP設定を読み込まない。

OpenAI製品の設定名や対応オプションは変化し得る。実行時点の[公式OpenAI DocsのMCPページ](https://learn.chatgpt.com/docs/extend/mcp)と、利用中のCodex CLIの`--help`を確認する。

## Codex接続前にKurocoをベータ版へ切り替える

CodexからAdmin MCPへ接続する場合は、接続設定より先に対象Kurocoサイトの利用バージョンを確認する。ベータ版でない場合は、Kuroco管理画面の現在のバージョン表示から**ベータ版**へ切り替えるようユーザーを誘導する。Claudeから接続する場合は、この切替を要求しない。

バージョン切替はサイト全体の動作に影響し得る設定変更なので、エージェントが無断で確定しない。CodexのAdmin MCP・CIMD接続に必要な機能を利用するためであると説明し、ユーザーに切替操作を依頼する。

切替完了後、Admin MCP情報ページを再確認し、次を確認してから接続へ進む。

- `Admin MCP (default)`が存在する
- CIMDが有効である
- 対象サイトのAdmin MCP URLが取得できる
- 構築内容に必要な権限上限が設定されている

## Codexホストへ直接接続

### ChatGPT Desktop

1. **Settings > MCP servers**を開く。
2. **Add server**を選ぶ。
3. 名前を入力し、**Streamable HTTP**とAdmin MCP URLを指定して保存する。
4. **Restart**を選ぶ。
5. OAuthが必要と表示されたら**Authenticate**を選ぶ。

### Codex CLI

サイト全体を構築する例:

```bash
codex mcp add kuroco --url https://<site_key>.g.kuroco.app/direct/rcms_api/admin_mcp/x/all
codex mcp login kuroco
```

最小権限で特定モジュールのみ接続する例:

```bash
codex mcp add kuroco-blog --url https://<site_key>.g.kuroco.app/direct/rcms_api/admin_mcp/x/topics_group_5
codex mcp login kuroco-blog
```

Codexは条件を満たす認可サーバーではCIMDを自動選択する。CIMDを明示的に指定したい場合は、先に`codex mcp login --help`を確認する。`--oauth-client-registration`が表示されるバージョンでのみ、次を使用する。

```bash
codex mcp login kuroco --oauth-client-registration cimd
```

CIMDが利用できる状態で、DCRや専用OAuthクライアントへ無断で切り替えない。現在のクライアントがCIMDに対応していない場合は、ChatGPT Web / Workのプラグイン経由を提示するか、手動OAuthクライアント作成の必要性と影響を説明して承認を得る。

### IDE拡張

1. 歯車メニューから**MCP servers > Add server**を開く。
2. 名前を入力し、**Streamable HTTP**とAdmin MCP URLを指定して保存する。
3. **Restart extension**を選ぶ。
4. OAuthが必要と表示されたら**Authenticate**を選ぶ。

### 接続確認

CLIでは次を実行する。

```bash
codex mcp list
```

ChatGPT Desktop、Codex CLI、IDEのコンポーザーでは`/mcp`から接続状態を確認できる。接続後に現在のタスクへツールが現れない場合は、新しいタスクを開始する。新しいタスクで`whoami`相当を実行し、接続ホスト、実効スコープ、読み書き権限、サイト固有の上限を確認する。

## ChatGPT Web / Workへプラグインとして登録

この操作は**Kuroco側にAdmin MCPを新設する操作ではない**。Kurocoに存在するAdmin MCP URLを、ChatGPT Web / Workから利用できるプラグインとして登録する。Kuroco側に`Admin MCP (default)`が存在しない場合は、先にKuroco管理画面でAdmin MCP設定を準備する。

ChatGPT DesktopのCodexからブラウザ設定へ移る場合:

1. 画面左下の所属ワークスペース名を選択し、**設定**を開く。
2. **アカウント**を選択して、ブラウザのChatGPT設定画面を開く。
3. ブラウザで設定画面が表示されたら、左上の**×**で設定を閉じる。
4. 左メニューの**プラグイン**を開く。

ブラウザのChatGPTを直接利用している場合は、プラグイン画面を開く。追加用の**＋**が表示されない場合は、ワークスペースポリシーを確認し、利用可能なら**Settings > Security and login > Developer mode**を有効にするようユーザーへ案内する。

プラグイン画面では次を行う。

1. 右上の**＋**を選び、**新規プラグイン**を開く。
2. 名前と説明を入力する。
3. 接続方法を**サーバーのURL**、認証を**OAuth**にする。
4. 対象サイトのAdmin MCP URLを入力する。サイト全体を構築する場合は`https://<site_key>.g.kuroco.app/direct/rcms_api/admin_mcp/x/all`を使う。
5. OAuthのクライアント登録方式を選べる場合は**CIMD**を選ぶ。
6. カスタムMCPサーバーの警告内容を確認する。作成・接続はワークスペースに残る設定変更なので、**確定操作の直前にユーザーの承認を得る**。
7. OAuthのログイン・同意画面はユーザーに操作してもらう。
8. 認証完了後、新しいタスクを開始し、ツールメニューから接続を追加する。
9. `whoami`相当を実行し、接続先ホスト、実効スコープ、読み書き権限を確認する。

ブラウザ操作機能が利用できる場合は画面移動と入力を支援してよい。ただし、認証情報を読み取ったり、ユーザーに代わってログイン・同意したりしない。UIの名称や位置が変わっている場合は固定座標に依存せず、「プラグイン」「新規プラグイン」「サーバーのURL」「OAuth」などの表示を探す。
