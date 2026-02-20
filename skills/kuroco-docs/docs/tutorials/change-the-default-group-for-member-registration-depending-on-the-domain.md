---
title: メンバー登録時にドメインによって所属グループを変更する
description: Member::insert のエンドポイントはセキュリティ上、default_group_id をフロントエンドから変更できません。そこで複数のエンドポイントを作成し、カスタム処理を利用して、ドメインによって利用するエンドポイントを振り分けることで機能を実装します。
---

## 概要
メンバー登録時にドメインによって所属グループを変更する機能の実装方法を説明します。
Member::insert のエンドポイントはセキュリティ上、`default_group_id`をフロントエンドから変更できません。  
そこで複数のエンドポイントを作成し、カスタム処理を利用して、ドメインによって利用するエンドポイントを振り分けることで機能を実装します。

### 学べること
以下の手順でドメインによって所属グループを変更する機能を実装します。
- [APIの設定](#apiの設定)
- [カスタム処理の作成](#カスタム処理の作成)
- [動作確認](#動作確認)

### 前提条件
このチュートリアルでは、エンドポイント及びカスタム処理の作成とSwagger UI を利用した動作の確認までを行います。  
また、所属させるグループは事前に作成済みとします。

フロントエンドへの実装は[KurocoとNuxt.jsで、新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)を参考に対応をお願いします。

## APIの設定
### APIの作成
Kuroco内部でのみ利用するエンドポイントはAPIを分けておくことをお勧めします。  
そこで、まずは内部利用のためのAPIを新規で作成します。  
Kuroco管理画面のAPIより「追加」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/22c37e75a8244f384deb5b706d4979da.png)

API作成画面が表示されるので、下記入力し「追加する」をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/44c341acced8d685e67ec1da1e85abac.png)

|項目|設定内容|
| :--- | :--- |
|タイトル|Internal|
|版|1.0|
|ディスクリプション|内部処理用のAPI|

APIが作成されました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3c04c600fc74102913e9e668ae5cca0e.png)

### セキュリティの設定
次にセキュリティの設定をします。[セキュリティ] をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6bc5cb1beb28c74ede6aeca89715a647.png)

セキュリティを[動的アクセストークン]に設定して、[保存する]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/62aaa225db5d12ee84ccc6d5a52411fe.png)

セキュリティを[動的アクセストークン]に設定後、`Login::token`のエンドポイントが無い場合、利用をお勧めされますが、内部利用のみの場合は無視して構いません。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0bb1efe099bdae8f1c0481037416a5d9.png)

### CORSの設定
次にCORSの設定をします。[CORSを設定する] をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/74cd7a36fd926dbc20b04812553072c7.png)

CORS_ALLOW_ORIGINSの [Add Origin] をクリックし、下記を追加します。

- 管理画面URL

CORS_ALLOW_METHODSの [Add Method] をクリックし、下記を追加します。

- GET  
- POST
- OPTIONS

CORS_ALLOW_CREDENTIALSの[Allow Credentials]にチェックが入っていることを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f2bc3744fe6a2ab042456fa8c635195c.png)

問題なければ [保存する] をクリックします。  

### エンドポイントの作成
次にエンドポイントを作成します。  
今回は`default_group_id`が異なる2つの`Member::insert`エンドポイントと、カスタム処理を呼び出すための`Api::request_api_post`エンドポイントを作成します。  

まずは`Member::insert`エンドポイントです。  
こちらはKuroco内部から呼び出して利用するため、InternalのAPIから[新しいエンドポイントの追加]をクリックして作成します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6bfc5c05d2cc1c6daf4740f6787a467f.png)

以下の2つを作成します。

|項目|設定内容|
| :--- | :--- |
|パス|member/insert/a|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|insert|
|default_group_id|所属するグループID(101)|
|login_ok_flg|チェックを入れる|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3042367419a44c8467410b22a22412b4.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f68d2e9407d33ebf03ab4bcfb56a4266.png)

|項目|設定内容|
| :--- | :--- |
|パス|member/insert/a|
|カテゴリー|メンバー|
|モデル|Member|
|オペレーション|insert|
|default_group_id|所属するグループID(102)|
|login_ok_flg|チェックを入れる|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/aa4a72af32e2c51dfff1becd15de79b4.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/feba7daca1586426cd5cf4e574963034.png)

次に`Api::request_api_post`エンドポイントです。  
こちらはフロントエンドから利用できるAPIに作成します。今回はDefaultのAPIを利用します。
DefaultのAPIから[新しいエンドポイントの追加]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/21831b02823d8ec43ef328ba8c998ad7.png)

|項目|設定内容|
| :--- | :--- |
|パス|member/insert|
|カテゴリー|API|
|モデル|Api|
|オペレーション|request_api_post|
|name|member_insert<br/>(後で設定するカスタム処理の識別子と一致させます。)|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/184e8c1517a103ce778e17c69a959175.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4ed53bda05a934cb2c2647ef9d8d3274.png)

以上で利用する3つのエンドが作成できました。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/8f9f2e59391bbe1e4a1afc3f799d0833.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9c5973bd9f5bb0a0e9f6853d293eb5b6.jpg)

## カスタム処理の作成
続いて、ドメインによってリクエストを送るエンドポイントを振り分けるカスタム処理を作成します。  
[オペレーション] -> [カスタム処理]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/629aadd18b2e71dc1d5dca3784fe6252.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ad5047e75ef8f43759d6a9580b6dc871.png)

以下のように入力します。

|項目|設定|
|:--|:--|
|タイトル|ドメインによって登録先を変える|
|識別子|member_insert <br/>(Api::request_apiエンドポイントのnameと一致させてください。)|
|処理|以下のコードを入力します。|

```smarty
{* POSTされたメールアドレスのドメインで登録先を変える。 *}
{* リクエスト ボディ *}
{assign_array var='body'            values=''}
{assign       var='body'    value=$smarty.post}

{* ドメインが@example.com以外の場合 *}
{if $smarty.post.email|strpos:'@example.com' === false}
    {api_internal
        var='response'
        status_var='status'
        endpoint='/rcms-api/4/member/insert/a'
        method='POST'
        queries=$body
        member_id='1'
    }
{* ドメインが@example.comの場合 *}
{else}
    {api_internal
        var='response'
        status_var='status'
        endpoint='/rcms-api/4/member/insert/b'
        method='POST'
        queries=$body
        member_id='1'
    }
{/if}

{assign var=data value=$response}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0a677414e6939a8e807015cd9221fd34.jpg)

設定ができたら[追加する]をクリックしてカスタム処理を追加します。

## 動作確認
最後に動作の確認をします。  
DefaultのAPIの[Swagger UI]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9c770e6f045b3783f004fe3f4fed8af8.png)

作成したエンドポイントの[Try it out]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/265ef85d681791193973b180d2b26a66.png)

Request bodyに以下を入力して[Execute]をクリックします。  

```json
{
  "email": "example@example.com",
  "name1":"Diverta",
  "name2":"Taro",
  "login_pwd":"********"
}
```
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f14c4d82b8d5bf1f5bc44cde8415fa02.png)

"新規追加しました"のメッセージとメンバーIDの表示を確認します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ed8eb913c2ab700a34e391027ff64c60.png)



続いて、Request bodyに以下を入力して[Execute]をクリックします。  

```json
{
  "email": "test@test.com",
  "name1":"Diverta",
  "name2":"Jiro",
  "login_pwd":"********"
}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/a28874e9dceb3638262e290625cc7b72.png)

"新規追加しました"のメッセージとメンバーIDの表示を確認します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/b8151b10336eaf5efdc3ee8b567babcc.png)

メンバー一覧ページで登録されたメンバーを確認すると、Diverta Taro と Diverta Jiro で所属するグループが異なることを確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/cd3b555b7e4b741c94241919e0e53f89.png)

以上でメンバー登録時にドメインによって所属グループを変更する機能の実装ができました。

## 関連ドキュメント
- [カスタム処理と紐づいたAPIエンドポイントを作成する](/ja/docs/tutorials/creating-a-custom-function-endpoint/)
- [カスタム処理からKurocoのAPIを呼び出せますか？](/ja/docs/faq/how-to-request-kuroco-api-from-smarty-function/)
- [KurocoとNuxt.jsで、新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)