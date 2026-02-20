---
title: Twitterと連携し、コンテンツ投稿時にTwitterへ自動投稿する
description: KurocoではTwitterと連携することで、コンテンツ投稿後にTwitterへ自動投稿したり、APIを実行しTwitterに投稿する等、Twitter自動投稿機能が実装できます。
---

KurocoではTwitterと連携することで、コンテンツ投稿後にTwitterへ自動投稿したり、APIを実行しTwitterに投稿する等、Twitter自動投稿機能が実装できます。

本チュートリアルでは、KurocoとTwitterの連携方法と、コンテンツ投稿時にTwitterへ自動投稿する方法を記載します。

:::caution
Twitter側の仕様の変更により、Twitter API KEYの取得方法は本チュートリアルと異なる場合がございます。詳細は[Twitter Developer Platform](https://developer.twitter.com/)で最新情報をご確認ください。
:::

## Twitterの設定
### Twitterアカウントを作成する
KurocoとTwitterを連携する場合、Twitterアカウントを取得していることが前提となります。まだアカウントを持っていない場合は[Twitter sign up](https://twitter.com/i/flow/signup)よりアカウント作成をお願いします。

:::info
Twitterへの登録方法は、[Twitterヘルプセンター](https://help.twitter.com/ja/using-Twitter/create-Twitter-account)をご確認ください。
:::

### Twitterデベロッパーサイトよりアプリ作成する
次に、TwitterデベロッパーサイトよりTwitter APIキーを取得します。[Twitterデベロッパーサイト](https://developer.twitter.com/en)にアクセスし、[Sign up]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/baa9ec46d8a441379d3588f7c5b99761.jpg)
名前や国等、エッセンシャルアクセスのためのいくつかの情報を記載し、[Next]をクリックします。
今回の場合「What's your use case?」には「Exploring API」を選択して下さい。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/66db34a37075af4c4710d7946faf53e5.png)
利用規約を確認し、チェックを入れ[Submit]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ca6667112870b681f8dba67f391c3310.png)
Twitterアカウントに登録しているメールアドレス宛に、メールが送信されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/460a0fabef489e59e8c0dd38ab8e42e1.png)
メールを確認し、[Confirm your email]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c7ebae312d0be0efe5d6f912f84103b5.png)
「App name」に任意の名前を記入し、[Get keys]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/19332084bdbb60975a1f2d5066d2718c.png)
API keyが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/67e5c6c4879ceb7ed0368d1acb4de50d.png)
Keyは後ほどコピーするのでここではコピーしなくて大丈夫です。[Skip to dashboard]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/73064a3d456c6648bbc34c1af7fff823.png)
ポップアップで「Did you save your Keys and Tokens?」と表示されるので、確認し[Yes, I saved them]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6716395d439902a2485f6a67340e4a87.png)
ダッシュボード画面へと遷移します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ab54ae8bbcc5ec24656adec94c583982.png)
サイドバーより[Projects & Apps]をクリックすると、先ほど作成したアプリが追加されています。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7d146cdbbcc81e164249ff6aec23480e.png)
以上でアプリ作成完了です。

### アプリの権限設定をする
初期設定では、アプリの権限が「Read Only」なので、権限を「Read and Write」に修正します。  
User authentication settingsの[Set up]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/445dddcfd2d844cd1c5f506802635fe9.png)
「OAuth 1.0a」をオンにします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/57d24b00ec817bee2489787bf98e01da.png)

「App permissions」より「Read and write」を選択します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d5a0867d3fba3cad0e76c9e0ca770e61.png)

「GENERAL AUTHENTICATION SETTINGS」に下記を記載し、[Save]をクリックします。

| 項目 | 記載例 | 説明 |
| --- | --- | --- |
| Callback URI / Redirect URL | `https://example.com/twitter-to-kuroco` | 連携後のコールバックURLを記入して下さい。|
| Website URL | `https://example.com` | サイトURLを記入して下さい。|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a8c600b42d534029c6822c462381da5d.jpg)
:::info
Callback URLについては、Twitter Developer -> [Callback URLs](https://developer.twitter.com/ja/docs/basics/apps/guides/callback-urls)をご確認ください。
:::

### API Key and Secretを再発行する
次にTwitter APIキーを再発行します。

[Keys and tokens]タブをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a8aa2f39d23c9aeae5e41ba84a838955.png)
「API Key and Secret」の[Regenerate]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9cebfc1041ee1f801e2aef563112ffc5.png)
ポップアップで確認画面が表示されるので、[Yes, regenerate]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1ca91862f8b5ca2a83595820a92bbe05.png)

API Key とAPI Key Secretが発行されます。内容をコピーし、[Yes, I saved them]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2e64e85b951798ada1c6c09dbe965db7.png)
### Access Token and Secretを発行する
次に、Access Token and Secretを発行します。[Keys and tokens]タブをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a8aa2f39d23c9aeae5e41ba84a838955.png)
「Access Token and Secret」の[Generate]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a261a74cb8578b533b6f94280a150495.png)
Access Token とAccess Token Secretが発行されます。内容をコピーし、[Yes, I saved them]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ec367e9a059df2f7e61dd21d79b7ac3c.png)
以上です。

## Kurocoの設定
次に、先ほど取得したTwitterのKeyをKurocoに設定します。

### Twitter Keyの設定

Kuroco管理画面より、[外部システム連携] -> [Twitter]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e6b914205955d2946265bdfeb794c702.png)
先ほどコピーした情報を記入し、[更新する]をクリックします。

| 項目 | 記載例 |
| --- | --- |
| 有効にする | チェックを入れます。 |
| API Key | コピーしたAPI Keyを記入します。 |
| API Key Secret | コピーしたAPI Key Secretを記入します。 |
| Access Token | コピーしたAccess Tokenを記入します。 |
| Access Token Secret | コピーしたAccess Token Secretを記入します。 |

![Image from Gyazo](https://t.gyazo.com/teams/diverta/084627d7e697ebeac99f833560426ce3.png)
Twitter Keyが登録されました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/276c105369946b832c7e44f61cdf461c.png)
### コンテンツ定義の設定
次に、Twitterと連携するコンテンツ定義を設定します。
今回は既存の「お知らせ」というコンテンツ定義とTwitterと連携します。連携にはコンテンツ定義のIDが必要になるので、管理画面よりIDを確認します。

Kuroco管理画面より、[コンテンツ定義]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e497ee665329f34fdc13bc7cb80f72e1.png)

コンテンツ定義一覧画面より、「お知らせ」のIDを確認します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c2149cad3a35822c6384596de1c52fd7.png)

お知らせのIDは`1`と確認できました。IDは後ほど利用するので、コピーしておいて下さい。

### カスタム処理の作成
次に、カスタム処理を作成します。  
Kuroco管理画面より、[オペレーション] -> [カスタム処理]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/96f7457b084c67218e6f2f9ca9229d14.png)

カスタム処理一覧画面より[追加]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8f288d261631bd959404496ab3231794.png)

カスタム処理を下記設定にて作成します。

| 項目 | 記載例 |
| --- | --- |
|タイトル|Twitter自動投稿|
|識別子|kuroco_to_twitter|
|これを使ったコンポーネント|トリガー：コンテンツの追加後<br/>テキストフィールド：1|
|処理|下記ソースコードの内容を記載してください。|

```php [実行内容]
{assign var=url value="`$smarty.const.ROOT_URL`/article/`$topicsData.slug`"}
{twitter_post_message var=res text="記事の更新をしました！`$url`"}
```
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6a869d404cbfdd4166cce38bd26f0a97.png)
入力後、[追加する]をクリックしカスタム処理を保存します。

## 動作確認
最後に動作を確認します。
コンテンツ定義「お知らせ」のコンテンツを投稿すると、Twitterにカスタム処理で設定した内容が投稿されます。
