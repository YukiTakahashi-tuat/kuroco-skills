---
title: メディアサンプルサイトを利用する
description: メディアサンプルサイトを利用する
---

Kuroco構築時のテンプレートとして利用できる**メディアサンプルサイトを公開**しました。

メディアサンプルサイトには、一般的なメディアサイトで使われる内容のコンテンツ表示に加えて、ログイン機能もテンプレートに含まれています。    
  
Kurocoでプロジェクトをはじめる際のテンプレートとしてご利用ください。

## デモサイト

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2cd369a6adce3d7c8c0b311a20c75fea.jpg)

デモサイトURL：https://dev-next-media.g.kuroco-front.app/  
リポジトリ：https://github.com/diverta/front_next_media

### 機能一覧

- コンテンツ管理
  - 記事一覧
  - 記事詳細
  - ランキング表示
  - 特集記事
  <!--- プレビュー-->
  - カテゴリ検索
  - タグ検索
  - キーワード検索
- 問い合わせフォーム
  - 回答項目の動的表示
  - フォーム送信
- 会員機能
  - 登録・退会
  - ログイン・ログアウト
  - 会員情報の更新
  - パスワードリマインダー
  - 会員限定記事
  - お気に入り

### コンセプト
本サンプルサイトは以下のコンセプトで作られています。
- Next.jsのAppルーターを使用した実装例として提示する
- ユーザーが編集して使うためのテンプレートサイトであるが、ある程度フロントエンドフレームワークの利用に慣れたユーザーを対象とする
- プラグイン等はできる限り入れず、欲しいプラグインはユーザー側で追加する
- CSSフレームワークはユーザーが使い慣れたものを適用できるように、テンプレート側では使わない

## 前提条件

プロジェクト開始前に、準備事項を記載します。

:::info
本プロジェクトはNext.jsを利用しています。ご自身の環境でNextが利用できるようにあらかじめご対応をお願いいたします。  
参考: [Next.js インストール](https://nextjs.org/docs/getting-started/installation)
:::

:::info
プロジェクトをデプロイするためGitHubにソースをpushします。あらかじめGitHubのアカウント作成をお願いします。  
参考: [GitHub Docs クイックスタート](https://docs.github.com/ja/github/getting-started-with-github/quickstart)
:::

## バックエンドの準備をする
### Kurocoの登録
まずはKurocoのアカウント登録します。[無料トライアル](https://kuroco.app/ja/free_trial/)より必要項目を記入し、「登録する」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a80b767e116713164250606ff2b4ca58.png)

:::caution
メディアサンプルサイトはサブサイトで運用します。  
メインサイトとサブサイトで別々のサイトキーになるのでそれぞれ準備してください。

無料トライアルから登録するサイトキーはメインサイトのものになります。
:::

登録したメールアドレスに登録完了のメールが届きます。メール内に記載されている管理画面URLをクリックし、ログインを行うと下記画面が表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8a370334b8d179ad7d55cf6b62756802.png)

### サブサイトの追加
サイト一覧からメディアサンプルサイト用のサブサイトを追加します。  

:::info
メインサイトのデフォルトは会員制サンプルサイト用の設定になっています。メインサイトのフロントエンドは未使用で構いません。  
お支払い用のクレジットカードはメインサイトで登録し、サブサイトの利用料を含めた費用がメインサイトに請求されます。  
:::

[環境設定] -> [サイト一覧]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6e62d36fc06738d5bd8bde2772e0d807.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d2275c30e4535ce3d720c21ccd054af4.png)

コピー元のサイト名を`[Template]Next Media(Default)`に設定し、必須項目を入力して[追加する]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e45ad95c7c3b91bd0484fb4a57986cdd.png)

サブサイトの登録完了のメールが届いたらログインをしてコンテンツを確認します。  

:::note
以降、Kuroco管理画面の説明はすべてサブサイトのものになります。
:::

### CORSの設定
API画面より、CORSを設定します。
[API] -> [Default]をクリックし、「CORSを設定する」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4de3b09b0972d5ed0b7ebef45817c7f8.png)

CORS_ALLOW_ORIGINSの「Add Origin」をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/88f828d364b4bca60cfae2883f65a08d.png)

フィールドが追加されるので、`http://localhost:3000`を追加し「保存する」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/468ab5e5c4cc677ed1eefa81595e3f8d.png)

以上でCORSの設定完了です。

## フロントエンドの準備をする
### メディアサンプルサイトのリポジトリをcloneする

[GitHubのリポジトリ](https://github.com/diverta/front_next_media)よりソースコードをご自身のローカルディレクトリにcloneします。ターミナルで下記実行します。

```
git clone https://github.com/diverta/front_next_media.git
```

clone後、front_next_mediaディレクトリに移動し、プロジェクトのインストールをします。

```
cd front_next_media
npm install
```


続いて、.envファイルを開き、NEXT_PUBLIC_BASE_URLを自身のサイトのAPIドメインに変更します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4f11c948de7bc7c98711c2cd076a0a33.jpg)

:::tip
APIドメインはアカウント設定もしくは、エンドポイント一覧のページで確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1ef33e4c5272798ad24dea7fbe6c4acf.png)
:::

準備ができたら以下をコマンドラインで実行し、ローカルでの表示を確認します。  

```
npm run dev
```

`http://localhost:3000` にアクセスするとサイトが表示されます。


### GitHubにリポジトリを作成しファイルをpushする

次に、先ほどcloneしたリポジトリをご自身のリポジトリにpushします。  
GitHubにログインし、[Repositories] -> [New]をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/77864b81ba1d3d0f46cd49aa456b83dd.png)

リポジトリ作成画面が表示されるので、必要事項を記入し「Create repository」をクリックします。  
（今回は「Repository name」に「kuroco_front_next_media」と記入しました。）

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e22bbd381e9fe1b2fc33a7b7e5dce509.png)

以上でリポジトリが完成しました。

それでは、先ほどcloneしたファイルをこちらのリポジトリにpushします。
現在はclone元の `https://github.com/diverta/front_next_media.git`に紐づいているので、こちらを先ほど作成したリポジトリに変更します。

コマンドラインより下記実行します。

```
git remote set-url origin https://github.com/GitHubアカウント/kuroco_front_next_media.git
```

注：
下記２点はご自身のアカウントに合わせて変更してください。  
- GitHubアカウント：ご自身のGitHubアカウント名  
- kuroco_front_next_media：先ほど作成したリポジトリ名  

これでリモートリポジトリが変更されました。念の為コマンドラインで下記実行します。

```
git remote -v
```

すると、設定したリポジトリに変更されていることが確認できます。

```
origin  https://github.com/GitHubアカウント/kuroco_front_next_media.git (fetch)
origin  https://github.com/GitHubアカウント/kuroco_front_next_media.git (push)
```

それではファイルを作成したGitHubリポジトリにpushします。
下記実行してください。

```
git push -u origin main
```

GitHubのリポジトリを確認すると、ファイルがpushされていることが確認できます。

:::tip
注: pushでエラーになる場合の対応方法  
今回のサンプルサイトでは、ファイルにGitHubActions用のymlファイルが含まれます。  
そのため、GitHubの設定によってはエラー表示される可能性がございます。エラーが表示された場合は、[FAQ -> GitHubリポジトリにpushした際、エラーが表示されます。エラー解決方法を教えてください。](/ja/docs/faq/i-get-an-error-message-when-i-push-to-the-github-repository/)を参考に対応をお願いします。  
:::

以上でフロントエンドの準備は完了です。次に、ご自分のKurocoと接続する方法を説明します。

## KurocoとGitHubを連携してデプロイする
### KurocoFrontの設定
KurocoFrontを利用し、Kurocoと先程cloneしたGitHubリポジトリを連携します。

[外部システム連携] -> [GitHub] をクリックし、KurocoFrontを表示します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7553b3e477fd07848ee5a61724007648.png)
「GitHubリポジトリと接続する」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e41debef535542ae805cda392baec9a7.png)
GitHubへログインが求められますので、ログインをします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/214c1957e75be4de2ea7bc01d10499ab.png)
ログインするとGitHubの画面が表示されます。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/d42942104b7b668e7d80c44696db4429.png)
「Repository access」より接続するリポジトリを選択します。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/afef17946cbde0c9d11433dcb08564a4.png)
:::tip
リポジトリ接続設定は後から変更が可能です。１つのアカウントで複数のKurocoを利用する場合は、KurocoのGitHub Appsは1つですので、ここで複数のリポジトリを選択することになります。
:::

:::tip 
接続できるリポジトリは管理者権限を持っているリポジトリのみになりますので、ご注意ください。
:::

リポジトリを選択したら、「Save」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e2495975946bf105a99c9ebccf9e267b.png)

再度Kurocoへのログインを求められますので、ログインをします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/4d89886433dac6ad24ebcc40cdc7ce90.png)

接続が完了すると、KurocoFrontの画面に遷移します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/20469ed06d8b1171c8ec9e6a69a491d5.png)

「リポジトリ」でcloneしたリポジトリを選択し、「更新する」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1ade800fb58a8d2ff5764fcce4ab7f4f.png)

「GitHubの連携対象」で下記選択し、「更新する」をクリックします。
- ワークフロー：Build and deploy
- 対象ブランチ：main

![Image from Gyazo](https://t.gyazo.com/teams/diverta/58540e6b239f1e7a6eaeda5c523acd3f.png)

以上でKurocoFrontの設定が完了です。

### build.ymlファイル修正
/.github/workflow/build.yml ファイルを修正します。  
[外部システム連携] -> [GitHub]にアクセスし、Frameworkをnextに設定して、「リポジトリ」のテキストエリア内をコピーします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2e613775632e46a9a6436e12b78be302.png)

/.github/workflow/build.yml を開き、コピーした内容で上書きします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3827d2d89b67ff31acf01ef200037c62.png)

ファイルの更新ができたら、変更をGitHubにプッシュします。GitHubActionが実行され、ビルド&デプロイが正常終了したら完了です。  

### 表示の確認 
Kuroco管理画面より、「サイトを表示」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/72216a3afc86e1b59c4548b4a1bba828.png)

すると、front_next_media をクローンしたサイトが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2cd369a6adce3d7c8c0b311a20c75fea.jpg)

## コンテンツを追加する
メディアサンプルサイトでは、サイトトップの記事一覧と、記事詳細がSSGの構成で作られています。  
これは、デプロイ時にAPIリクエストを送り、最新の記事を取得している事を意味します。

ユーザーのアクセス時には事前に取得したコンテンツを表示できるため、APIリクエスト数の低減とパフォーマンスの向上が可能ですが、Kuroco側でコンテンツの追加・更新をしても、再デプロイを実施しないと追加したコンテンツは表示されません。  

Kurocoではコンテンツの追加・更新に連動してGitHub Actionsを実行し、デプロイを実施する機能をもっていますので、こちらを有効にしてコンテンツを追加します。  

コンテンツ一覧から[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/800c75b5da4b48f124435f609661c424.png)

任意のコンテンツを入力したら[Github Actions ワークフロー]を有効にしてコンテンツを追加します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ff4991ee751737910a5a35fce4b37a6e.png)

:::tip
コンテンツ毎に設定が記憶されますので、2回目以降はデフォルトで有効にチェックが入った状態になります。
::: 

コンテンツの追加と同時にGitHub Actionsが実行されることが分かります。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c2149a1953d1e274ee53cc38cc8e49e4.png)

デプロイが完了するとフロントエンドにも表示されます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/08670f76d7f222a3822e800558a9e06e.png)

フロントエンドを構築する際にはコンテンツが頻繁に変わらない、かつSEOが重要なページはSSG、リアルタイムでのデータ更新が必要なページやユーザーによって表示されるコンテンツが異なるページはCSRにするなど、プロジェクトの要件に応じてSSGとCSRを適切に併用してください。

## ご質問や不具合連絡について

以上でメディアサンプルサイトの使用準備は完了です。  

ご不明点やご質問ありましたら[お問い合わせ](https://kuroco.zendesk.com/)よりご連絡ください。  
また、コードの不具合等ありましたら[リポジトリ](https://github.com/diverta/front_next_media)よりissueまたはPRをお願いします。

## 関連ドキュメント
- [GitHubからKurocoFrontへソースをデプロイする方法](/ja/docs/tutorials/connect-to-github-with-kuroco-front/)
- [コーポレートサンプルサイトを利用する](/ja/docs/tutorials/kuroco-corporate-sample-site/)
- [会員制サンプルサイトを利用する](/ja/docs/tutorials/kuroco-sample-site/)
- [サイト一覧](/ja/docs/management/site-list/)
- [Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)
