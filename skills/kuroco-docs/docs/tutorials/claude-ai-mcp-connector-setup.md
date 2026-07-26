---
title: Claude.ai での MCP コネクタの登録方法
description: Claude.ai に Kuroco MCP を接続し、Kuroco のナレッジを Claude.ai から参照できるようにする手順を説明します。
category: 外部システム連携
---

このページでは、Claude.ai に Kuroco MCP を接続する手順を説明します。

MCP を接続することで、Claude.ai 上で「Kuroco の認証設定の方法は？」などと質問するだけで、Kuroco に登録されたナレッジをもとに回答が得られるようになります。

## 用語の説明

**MCP（Model Context Protocol）とは**

AI（Claude.ai など）が外部のツールやデータに接続するための標準規格です。Kuroco は MCP サーバを提供しており、Claude.ai から Kuroco の API を直接呼び出せるようになります。

**コネクタとは**

Claude.ai で外部サービスと連携するための機能です。MCP サーバを登録することで、Claude.ai がそのサービスのツールを呼び出せるようになります。

## 前提条件

### Claude.ai のプラン

| プラン | コネクタの利用 |
|-------|--------------|
| **Free** | カスタムコネクタを **1 つまで** 追加できる |
| **Pro / Max** | 複数のカスタムコネクタを追加できる |
| **Team / Enterprise** | Organization のオーナー権限を持つメンバーが追加・管理する |

:::caution
Team / Enterprise プランの場合、オーナー権限がないとコネクタを追加できません。「コネクタ」メニューが表示されない場合は、ワークスペースのオーナーに追加を依頼してください。
:::

### Kuroco 側の準備

MCP サーバが有効になった Kuroco API エンドポイント（例: `https://{your-site}.g.kuroco.app/rcms-api/{id}/mcp`）が必要です。

MCP サーバの設定がまだの場合は、先に [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/) を参照して設定を完了させてください。

:::caution
コネクタ（OAuth）で接続する場合、対象 API のセキュリティは **動的アクセストークン**（または **Cookie**）に設定されている必要があります。セキュリティが静的アクセストークン・特権付き静的トークンの API は OAuth ではなくヘッダー認証を使用します。詳細は [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) を参照してください。
:::

## 手順 1: コネクタ画面を開く

1. Claude.ai の左サイドバーにある **「カスタマイズ」** をクリックします。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/6be7e65de22623f2babc4cb6797769da.png)

2. カスタマイズ画面が開くので、左メニューの **「コネクタ」** をクリックします。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/cb47be464cf16d82375043c907975b7d.png)

:::tip
左下のアカウントアイコン → **「設定」** → **「カスタマイズ」** → **「コネクタ」** からでも同じ画面に移動できます。
:::

## 手順 2: カスタムコネクタを追加する

1. コネクタ一覧画面の右上にある **「+」** ボタンをクリックします。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/0ebc23fe547bfc17c1a67df9919756d1.png)

2. メニューが表示されるので **「カスタムコネクタを追加」** をクリックします。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/143b0f04f42a9e1f0c0cc78870bddf88.png)

3. 「カスタムコネクタを追加」ダイアログが開きます。以下の項目を入力します。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/79a39d49afec5aa8b1c245bffb659051.png)

   | 項目 | 入力内容 | 入力例 |
   |------|---------|--------|
   | **名前** | コネクタの名前（任意） | `Kuroco` |
   | **リモート MCP サーバー URL** | Kuroco MCP エンドポイント URL | `https://{your-site}.g.kuroco.app/rcms-api/{id}/mcp` |
   | **OAuth Client ID** | 後の手順で Kuroco から発行される Client ID | （後で入力） |
   | **OAuth クライアントシークレット** | 今回の設定では不要 | （空欄のまま） |

:::caution
この時点では「追加」を押さないでください。先に Kuroco 側で OAuth の設定を行う必要があります。ダイアログはこのまま開いておくか、一度閉じて後で再度開いても問題ありません。
:::

## 手順 3: Kuroco で OAuth Authorization Server を作成する

Kuroco 管理画面にログインし、以下の手順で OAuth Authorization Server を作成します。

:::tip
認可サーバーで **クライアント ID メタデータドキュメント（URL クライアント ID）** を有効化すると、手順 4 のクライアント登録と Client ID の入力を省略して接続できます（Claude は CIMD に対応しています）。詳細は [MCP クライアント設定リファレンス](/ja/docs/reference/mcp-client-configuration/) を参照してください。このページでは、クライアントを手動登録する手順を説明します。
:::

### 3-1. OAuth Authorization Server 一覧を開く

左メニューから **「外部システム連携」→「OAuth Authorization Server」** を開きます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2d5d7952de830985aa8f3655f1a49912.png)

### 3-2. OAuth Authorization Server を追加する

右上の **「＋追加」** ボタンを押し、以下の通り設定します。

:::info
URL は自社の Kuroco ドメインに合わせて変更してください。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a255beb2f4c22cdc35842762f7054850.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/831e514a8701562735a34f6bfdf25654.png)

| 項目 | 設定値 |
|------|--------|
| 名前 | 任意（例：claude） |
| 用途 | **API** |
| 対応するグラントタイプ | **authorization_code**・**refresh_token** にチェック |
| アクセストークン有効期間 | `3600`（秒） |
| リフレッシュトークン有効期間 | `2592000`（秒） |
| 認可コード有効期間 | `60`（秒） |
| 有効 | **ON** |
| ログインページ URL | `https://{自社ドメイン}.g.kuroco-mng.app/management/login/login/` |

設定が完了したら **「追加する」** を押して保存します。

追加後、一覧画面に作成した認可サーバーが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8e489e0e68d82057342f3109a244a8b6.png)

:::tip
用途「API」の認可サーバーは 1 つにすることを推奨します。Kuroco では、初回利用時に用途「API」のデフォルト認可サーバー（**Kuroco MCP API (default)**）が自動作成されている場合があります。ChatGPT など他のサービス用の認可サーバーやデフォルト認可サーバーがすでに存在する場合は、新規作成せずその認可サーバーの「クライアントを管理」から claude 用クライアントを追加してください。
:::

## 手順 4: OAuth Authorization Server クライアントを追加する

### 4-1. クライアント一覧を開く

認可サーバー一覧画面で、作成した認可サーバーの行にある **「クライアントを管理」** を押します。

OAuth Authorization Server クライアント一覧が開くので、右上の **「＋追加」** ボタンを押します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/72ea5e9007a2c784b30ce409bd98ec53.png)

### 4-2. クライアントを追加する

以下の通り設定します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c9fb2a4be803eafa728e25124ecfe424.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/071a4fd9adb7b6880f4e4819b1d30665.png)

| 項目 | 設定値 |
|------|--------|
| クライアント名 | 任意（例：claude） |
| トークンエンドポイント認証方式 | **none（パブリッククライアント（PKCEのみ））** |
| リダイレクト URI | `https://claude.ai/api/mcp/auth_callback` |
| 対応するグラントタイプ | **authorization_code** にチェック |
| 有効 | **ON** |

**「追加する」** を押すと **クライアント ID** が自動で発行されます。クライアント一覧に表示される **クライアント ID** を手元に控えておいてください。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/74704a880c4579abd50220c8b132dd5a.png)

:::note
認証方式を `none（PKCEのみ）` に設定しているため、Claude.ai 側への入力はクライアント ID のみで問題ありません。クライアントシークレットは不要です。
:::

## 手順 5: Claude.ai にクライアント ID を入力して接続する

1. 手順 2 の「カスタムコネクタを追加」ダイアログを開きます（まだ開いている場合はそのまま）。
2. 以下を入力します。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/f86fa19be543cfba8310472375d92c97.png)

   | 項目 | 入力内容 |
   |------|---------|
   | **名前** | 任意（例：`Kuroco`） |
   | **リモート MCP サーバー URL** | `https://{your-site}.g.kuroco.app/rcms-api/{id}/mcp` |
   | **OAuth Client ID** | 手順 4 で控えたクライアント ID |
   | **OAuth クライアントシークレット** | 空欄のまま |

3. **「追加」** をクリックします。
4. コネクタ一覧に追加され、詳細画面に **「連携/連携させる」** ボタンが表示されます。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/68c4a2f7ae113871ebd0367752688b99.png)

5. **「連携/連携させる」** をクリックすると Kuroco のログイン画面が開きます。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/32f82fa0e77c35febf46990205d363b8.png)

6. Kuroco のアカウントでログインすると、アクセス許可の確認画面が表示されます。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/9a31cb0b1ac7585d53c52d60ec93497f.png)

7. 内容を確認して **「許可する」** をクリックすると認証が完了し、コネクタが接続済みの状態になります。

:::caution
ログインから「許可する」までは素早く操作してください。認可コードの有効期間（60秒）が切れると `Consent request is invalid or expired` エラーになります。その場合は Claude.ai 側から「連携/連携させる」をやり直してください。
:::

## 手順 6: 接続を確認する

### 6-1. ツール一覧の確認

コネクタ一覧で登録した Kuroco コネクタをクリックすると、利用可能なツールの一覧が表示されます。`knowledge_search` などのツール名が見えていれば接続成功です。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/579ec9edc12c37aa982b4814c3e6df96.png)

### 6-2. チャットで使ってみる

1. 新しいチャットを開きます。
2. チャット入力欄の左下 **「+」** ボタンをクリックします。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/851a2d082500f92776c8aa1e7a010dfc.png)

3. **「コネクタ」** を選択し、Kuroco コネクタを **トグル ON** にします。

   ![Image from Gyazo](https://t.gyazo.com/teams/diverta/ae50286e0805fd82dbe9bd24d651dd41.png)

4. 以下のプロンプトを送って動作を確認します。

   「Kuroco に登録されているナレッジを 1 件だけ取得して」

接続が成功していれば、`knowledge_search` ツールが呼ばれたことが表示され、回答に Kuroco から取得した内容が含まれます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/027042f32388f8cb29daa71c016c30ef.png)

## 関連ドキュメント

- [Model Context Protocol (MCP) と Kuroco の連携](/ja/docs/tutorials/expose-a-kuroco-api-with-mcp/) — Kuroco 側の MCP 設定ガイド
