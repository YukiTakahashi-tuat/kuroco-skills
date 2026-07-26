---
title: コーポレートサンプルサイトを利用する
description: コーポレートサンプルサイトを利用する
---

Kuroco構築時のテンプレートとして利用できる**コーポレートサンプルサイトを公開**しました。

コーポレートサンプルサイトには、一般的なコーポレートサイトで使われる内容のコンテンツ表示に加えて、ログイン機能もテンプレートに含まれています。    
  
Kurocoでプロジェクトをはじめる際のテンプレートとしてご利用ください。

## デモサイト

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e28bb1f6d8f2930b54205016f8739cd4.jpg)

デモサイトURL：https://dev-nuxt-corporate.g.kuroco-front.app/  
リポジトリ：https://github.com/diverta/front_nuxt_corporate

### 機能一覧

- コンテンツ管理
  - 記事一覧
  - 記事詳細
  - プレビュー
  - マスタの表示(アーカイブに利用)
  - フィルタ(日付)
- 問い合わせフォーム
  - 回答項目の動的表示
  - フォーム送信
- 会員機能
  - 登録・退会
  - ログイン・ログアウト
  - 会員情報の更新
  - パスワードリマインダー
  - 会員クラスによるコンテンツの出し分け
  - 非ログインユーザーにも会員限定コンテンツの一部を表示
  - 会員クラス変更の依頼を自動処理  
    ※デモ用に追加されています。<br/>　設定を外して、手動処理 or Stripeと連携した有料会員機能としてご利用いただけます。

### コンセプト
本サンプルサイトは以下のコンセプトで作られています。
- 機能紹介を目的とした制作事例のショーケースではなく、あくまでユーザーが編集して使うための"テンプレート"サイト
- ユーザーで編集できることが必須のため、利便性よりも読みやすいコードを優先する
- プラグイン等はできる限り入れず、欲しいプラグインはユーザー側で追加する
- CSSフレームワークはユーザーが使い慣れたものを適用できるように、テンプレート側では使わない

## 前提条件

プロジェクト開始前に、準備事項を記載します。

:::info
本プロジェクトはNuxt3を利用しています。ご自身の環境でNuxtが利用できるようにあらかじめご対応をお願いいたします。  
参考: [NuxtJS インストール 前提条件](https://nuxt.com/docs/getting-started/installation#prerequisites)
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
コーポレートサンプルサイトはサブサイトで運用します。  
メインサイトとサブサイトで別々のサイトキーになるのでそれぞれ準備してください。

無料トライアルから登録するサイトキーはメインサイトのものになります。
:::

登録したメールアドレスに登録完了のメールが届きます。メール内に記載されている管理画面URLをクリックし、ログインを行うと下記画面が表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8a370334b8d179ad7d55cf6b62756802.png)

### サブサイトの追加
サイト一覧からコーポレートサンプルサイト用のサブサイトを追加します。  

:::info
メインサイトのデフォルトは会員制サンプルサイト用の設定になっています。メインサイトのフロントエンドは未使用で構いません。  
お支払い用のクレジットカードはメインサイトで登録し、サブサイトの利用料を含めた費用がメインサイトに請求されます。  
:::

[環境設定] -> [サイト一覧]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6e62d36fc06738d5bd8bde2772e0d807.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d2275c30e4535ce3d720c21ccd054af4.png)

コピー元のサイト名を`[Template]Nuxt Corporete(Default)`に設定し、必須項目を入力して[追加する]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/10bd183ae1f78d734eb48b1e94da4f85.png)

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
### コーポレートサンプルサイトのリポジトリをcloneする

[GitHubのリポジトリ](https://github.com/diverta/front_nuxt_corporate)よりソースコードをご自身のローカルディレクトリにcloneします。ターミナルで下記実行します。

```
git clone https://github.com/diverta/front_nuxt_corporate.git
```

clone後、front_nuxt_corporateディレクトリに移動し、プロジェクトのインストールをします。

```
cd front_nuxt_corporate
npm install
```


続いて、nuxt.config.tsを開き、のruntimeconfigのkurocoApiDomainを自身のサイトのAPIドメインに変更します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/5d457b5b9b69e9820cf280f6334baad3.png)

:::tip
APIドメインはアカウント設定もしくは、エンドポイント一覧のページで確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9735780170101683329a3ce6195c4eff.png)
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
（今回は「Repository name」に「kuroco_front_nuxt_corporate」と記入しました。）

![Image from Gyazo](https://t.gyazo.com/teams/diverta/35f920071b0308c091e5368e16637ebf.png)

以上でリポジトリが完成しました。

それでは、先ほどcloneしたファイルをこちらのリポジトリにpushします。
現在はclone元の `https://github.com/diverta/front_nuxt_corporate.git`に紐づいているので、こちらを先ほど作成したリポジトリに変更します。

コマンドラインより下記実行します。

```
git remote set-url origin https://github.com/GitHubアカウント/kuroco_front_nuxt_corporate.git
```

注：
下記２点はご自身のアカウントに合わせて変更してください。  
- GitHubアカウント：ご自身のGitHubアカウント名  
- kuroco_front_nuxt_corporate：先ほど作成したリポジトリ名  

これでリモートリポジトリが変更されました。念の為コマンドラインで下記実行します。

```
git remote -v
```

すると、設定したリポジトリに変更されていることが確認できます。

```
origin  https://github.com/GitHubアカウント/kuroco_front_nuxt_corporate.git (fetch)
origin  https://github.com/GitHubアカウント/kuroco_front_nuxt_corporate.git (push)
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

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9809e851b07526aa3a82cff0bd8c7bdf.png)

「GitHubの連携対象」で下記選択し、「更新する」をクリックします。
- ワークフロー：Build and deploy
- 対象ブランチ：main

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4f83cba449c17a35d055bfb1b3df594e.png)

以上でKurocoFrontの設定が完了です。

### build.ymlファイル修正
/.github/workflow/build.yml ファイルを修正します。  
[外部システム連携] -> [GitHub]にアクセスし、Frameworkをnuxt3に設定して、「リポジトリ」のテキストエリア内をコピーします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/044a64e252e181fc475a4d4d5aecba1b.png)

/.github/workflow/build.yml を開き、コピーした内容で上書きします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8d44909461561c2260e90696208ae5ad.png)

ファイルの更新ができたら、変更をGitHubにプッシュします。GitHubActionが実行され、ビルド&デプロイが正常終了したら完了です。  

### 表示の確認 
Kuroco管理画面より、「サイトを表示」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/72216a3afc86e1b59c4548b4a1bba828.png)

すると、front_nuxt_corporate をクローンしたサイトが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e28bb1f6d8f2930b54205016f8739cd4.jpg)

## ご質問や不具合連絡について

以上でコーポレートサンプルサイトの使用準備は完了です。  

ご不明点やご質問ありましたら[お問い合わせ](https://kuroco.zendesk.com/)よりご連絡ください。  
また、コードの不具合等ありましたら[リポジトリ](https://github.com/diverta/front_nuxt_corporate)よりissueまたはPRをお願いします。

## 関連ドキュメント
- [コーポレートサンプルサイトをSSGにする](/ja/docs/tutorials/corporate-sample-site-to-ssg/)
- [GitHubからKurocoFrontへソースをデプロイする方法](/ja/docs/tutorials/connect-to-github-with-kuroco-front/)
- [会員制サンプルサイトを利用する](/ja/docs/tutorials/kuroco-sample-site/)
- [メディアサンプルサイトを利用する](/ja/docs/tutorials/kuroco-media-sample-site/)
- [サイト一覧](/ja/docs/management/site-list/)
- [Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)
