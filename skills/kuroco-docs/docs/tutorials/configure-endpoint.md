---
title: エンドポイントの設定方法
description: Kurocoではエンドポイントを独自に複数作成することができます。このチュートリアルでは、エンドポイントの説明と、エンドポイントの作成方法を紹介します。
---

Kurocoではエンドポイントを独自に複数作成できます。  
このチュートリアルでは、エンドポイントの説明と、エンドポイントの作成方法を紹介します。

## エンドポイントとは何か
エンドポイントとは、Kurocoが外部に公開している機能を識別するURLの事です。

例えばKurocoでお知らせ記事を管理し、Webサイトにその一覧を表示したい場合、WEBサイトはKurocoからお知らせ記事一覧を取得する必要があります。

このとき、Kurocoは「このURLにアクセスされたらお知らせ記事の一覧を返す」というURLを準備しなければなりません。このURLがエンドポイントです。

### APIとエンドポイントの違い
エンドポイントに似た言葉でAPIというものがあります。  
APIとは「Application Programming Interface」の頭文字で、外部に機能を提供するインターフェースを指します。

Kuroco ではAPIという単語を、関連している複数のエンドポイントをグルーピングしたものを示す概念として定義しています。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/677112de0d92ce9c351a40b40d1aaf8b.png)
### APIをどの様に分けるべきか
KurocoではAPI単位にセキュリティの設定やCORSの設定の設定をおこないます。  
そのため、下記の様な基準でAPIを分けることを推奨します。
- 同じ外部システムから呼び出されるもの
- 認証方法が同様な複数の外部システムから呼び出されるもの

## エンドポイントの作成方法
それでは、実際にエンドポイントを作成してみましょう。  
今回は、下記にて記事グループが作成されている想定で、一覧を取得するエンドポイントを設定します。
- グループID：1
- グループ名：お知らせ

### 1. 設定方法の概要
管理画面のAPIメニューからAPI一覧画面を開きます。  
サイドメニューより、[API] -> [Default]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0528fc5ddce491cfac9ecd7631944d78.png)

[新しいエンドポイントの追加]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3fbe1a785f908f02f3966be2b7aa6423.png)

エンドポイント作成画面が表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8c3b68a3db18ce2594e47bcde1267245.png)

### 2. パス - URIを決める
パスを設定します。今回は `news` と入力します。  
有効/無効は「有効」とします。

:::tip
Kurocoでは、パスの先頭は必ず /rcms-api/X/ となります。  
X は整数が入り、APIのIDになります。
それ以降の部分をテキストフォームで記入します。  
:::

### 3. 操作対象となるコンテンツと操作を決める 
次にコンテンツを決めて行きます。「モデル」で以下を選択します。
- カテゴリー: コンテンツ
- モデル：Topics, v1
- オペレーション：list

サマリーとディスクリプションは任意となります。エンドポイントの概要を分かりやすくを書いてください。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/434a1b9d92e2f23c8bad5dc453b804d7.png)

### 4. 基本設定を設定する
エンドポイントの設定には多数の設定項目がありますが、ここでは下記２点のみ設定します。

- topics_group_id：1
- cnt：10

topics_group_id にはお知らせの記事グループIDである「1」を入力します。  
cntは１ページあたりの記事数を入力します。ここでは「10」と入力してください。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/341ab34bbad6a8f7520e8e87322e378f.png)

入力したら最下部の「追加する」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f2f52e4431535176f11d2971719ce981.png)

## 設定したエンドポイントの確認をする

設定したエンドポイントを確認します。  
API一覧画面内パンくずリストのプルダウンより [Swagger UI] をクリックします。Swagger UI画面を表示します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/642cd6bc8d579ea990af5327de23c22c.png)

Swagger UI画面が表示されるので、作成したエンドポイントをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/16ca8e6410d930d2565d778ab3dd95a9.png)

エンドポイントの情報が表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ebae5bfdff8605b72555269f59bef57c.png)

以上でエンドポイントの作成を終わります。

:::caution
エンドポイントの設定が適切にされてない場合、意図せず情報が公開されてしまう恐れがあります。
詳細な設定については、[エンドポイント設定後の注意点](/ja/docs/tutorials/points-to-note-after-endpoint-configuration/)をご確認ください。
:::

## 関連ドキュメント
- [API](/ja/docs/management/api-list/)
- [エンドポイント設定後の注意点](/ja/docs/tutorials/points-to-note-after-endpoint-configuration/)
- [Swagger UIを利用して、コンテンツのデータ構造を確認する](/ja/docs/tutorials/using-swagger-to-check-the-structure-of-data/)
- [エンドポイント 設定項目一覧](/ja/docs/reference/endpoint-settings/)
- [エンドポイント 基本設定/詳細設定一覧](/ja/docs/reference/endpoint-parameters/)
