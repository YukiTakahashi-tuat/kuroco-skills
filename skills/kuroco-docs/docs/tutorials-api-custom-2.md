# Kurocoドキュメント: チュートリアル / API・カスタム処理（2/2）

収録ページ一覧。目的のページは Grep でタイトルまたは slug を検索し、該当行から Read してください。

## 収録ページ

- カスタム処理を利用して、APIエンドポイントに独自のスタブを設定する（`setting-up-stubs-on-api-endpoints-using-custom-functions`）
- Swagger UIを利用して、コンテンツのデータ構造を確認する（`using-swagger-to-check-the-structure-of-data`）


---

# カスタム処理を利用して、APIエンドポイントに独自のスタブを設定する

> 元ページ: `tutorials/setting-up-stubs-on-api-endpoints-using-custom-functions` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/setting-up-stubs-on-api-endpoints-using-custom-functions/
> 概要: カスタム処理を使用して、APIエンドポイントに独自のスタブを設定する方法を解説します。この機能を利用すると、実際のカスタム処理を作成する前に、フロントエンド側からの動作確認が可能になります。

カスタム処理を使用して、APIエンドポイントに独自のスタブを設定する方法を解説します。  
スタブを設定すると、実際のカスタム処理を作成する前に、フロントエンド側からの動作確認が可能になります。

## スタブを利用する理由

下記のような場合、スタブを設定することで開発をスムーズに進めることができます。
- Kurocoにまだ十分にデータを入れていない
- 複雑なカスタム処理の実装が必要だが、まだ未実装である

本来であれば、バックエンドの実装完了後にフロントエンドの実装をする流れになります。
そのため、バックエンドの実装が完了するまでフロントエンド側はダミーのデータを準備してテストしなくてはいけませんでした。
また、バックエンド実装後にダミーデータの内容を修正する必要もあります。

しかしながら、スタブを利用することで想定のエンドポイントへリクエストをすることが可能となります。
ダミーデータの準備や、バックエンド実装後の修正が不要になり、開発効率が上がります。

## 事前準備

今回は[カスタム処理と紐づいたAPIエンドポイントを作成する](/ja/docs/tutorials/creating-a-custom-function-endpoint/)で作成した、下記カスタム処理とエンドポイントを利用します。

| 項目 | 内容 |
| :--- | :--- | 
|カスタム処理 | PlainCustomFunction |
|エンドポイント | /rcms-api/1/plain-custom-endpoint |

それでは、以下パターンにてカスタム処理にスタブを設定する方法を説明します。カスタム処理をそれぞれのパターンで修正して確認します。

- [シンプルな文字列を返すカスタム処理を実装する](#シンプルな文字列を返すカスタム処理を実装する)
- [JSONを返すカスタム処理を実装する](#jsonを返すカスタム処理を実装する)
- [条件付きでJSONを返すカスタム処理を実装する](#条件付きでjsonを返すカスタム処理を実装する)
- [GETクエリの内容を判定して対応したJSONを返すカスタム処理を実装する](#getクエリの内容を判定して対応したjsonを返すカスタム処理を実装する)

## シンプルな文字列を返すカスタム処理を実装する

### カスタム処理の内容
カスタム処理一覧画面より、「PlainCustomFunction」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1cdd5e7e2e08e966e1d45ae54d303d4f.png)

カスタム処理の実行内容フィールドに下記を記載し、[更新する]をクリックします。

```php
{* シンプルなダミー文字列を返します。 *}
{capture name=data}
{literal}
    response text
{/literal}
{/capture}
{assign var=data value=$smarty.capture.data}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/71d96c544053b445e38d384af60ce612.png)

### SwaggerUIにて動作確認
SwaggerUI画面より、[plain-custom-endpoint]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/408821848b40886fcbfd92b634733ac7.png)
[Try it out]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/ed40a21db9b785e925e7bdfb9a3fe25f.png)
[Execute]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/5601074a29c44c0cc14df57304ac1a71.png)
「Response body」にシンプルな文字列がレスポンスされます。  
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/3e41849347bfe3930ab29206a2fb603d.png)
## JSONを返すカスタム処理を実装する

### カスタム処理の内容
カスタム処理一覧画面より、「PlainCustomFunction」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1cdd5e7e2e08e966e1d45ae54d303d4f.png)

カスタム処理の実行内容フィールドに下記を記載し、[更新する]をクリックします。

```php
{* JSONを返します。 *}
{capture name=data}
{literal}
    {
        "key1": "val1"
    }
{/literal}
{/capture}
{assign var=data value=$smarty.capture.data|@json_decode}
```
![Image from Gyazo](https://t.gyazo.com/teams/diverta/887768d2a4d47f08046d14897562e8fa.png)

### SwaggerUIにて動作確認
SwaggerUI画面より、[plain-custom-endpoint]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/408821848b40886fcbfd92b634733ac7.png)
[Try it out]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/ed40a21db9b785e925e7bdfb9a3fe25f.png)
[Execute]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/5601074a29c44c0cc14df57304ac1a71.png)
「Response body」にJSONがレスポンスされます。  
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/8c99c3d599255449d3b3943c02b8684a.png)
## 条件付きでJSONを返すカスタム処理を実装する

### カスタム処理の内容
カスタム処理一覧画面より、「PlainCustomFunction」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1cdd5e7e2e08e966e1d45ae54d303d4f.png)

カスタム処理の実行内容フィールドに下記を記載し、[更新する]をクリックします。

```php
{* 条件を設定します。 *}
{assign var=condition value=false}

{* 条件により内容を変更しつつ返します。 *}
{capture name=data}
{if $condition}
    {literal}
        {
            "condition_value": true
        }
    {/literal}
{else}
    {literal}
        {
            "condition_value": false
        }
    {/literal}
{/if}
{/capture}

{assign var=data value=$smarty.capture.data|@json_decode}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f9d7ca55220f423bc852735e282e3422.jpg)
### SwaggerUIにて動作確認
SwaggerUI画面より、[plain-custom-endpoint]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/408821848b40886fcbfd92b634733ac7.png)
[Try it out]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/ed40a21db9b785e925e7bdfb9a3fe25f.png)
[Execute]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/5601074a29c44c0cc14df57304ac1a71.png)
「Response body」に条件を判定した結果のJSONがレスポンスされます。  
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/44ebaa40d27315e658608db4ad7be3a8.png)
## GETクエリの内容を判定して対応したJSONを返すカスタム処理を実装する

### カスタム処理の内容

カスタム処理一覧画面より、「PlainCustomFunction」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1cdd5e7e2e08e966e1d45ae54d303d4f.png)

カスタム処理の実行内容フィールドに下記を記載し、[更新する]をクリックします。

```php
{* GETパラメータにより内容を変更しつつ返します。 *}
{capture name=data}

{if $smarty.get.status == 'new'}
    {literal}
        {
            "requested_status": "NEW"
        }
    {/literal}
{elseif $smarty.get.status == 'old'}
    {literal}
        {
            "requested_status": "OLD"
        }
    {/literal}
{else}
    {literal}
        {
            "requested_status": "ANY"
        }
    {/literal}
{/if}
{/capture}

{assign var=data value=$smarty.capture.data|@json_decode}
```

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d5efc7d664efbb07fff1ede2eebae567.png)
### SwaggerUIの確認
SwaggerUI画面より、[plain-custom-endpoint]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/408821848b40886fcbfd92b634733ac7.png)
[Try it out]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/ed40a21db9b785e925e7bdfb9a3fe25f.png)
[Execute]をクリックします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/5601074a29c44c0cc14df57304ac1a71.png)
「Response body」には、`status`が存在しないリクエストの場合、`ANY`がレスポンスされることを確認できます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/8f15ec125b9345903ba1454f4f9e5090.png)
### curlにて動作確認
このカスタム処理では、GETクエリの`status`に指定された値で処理を分岐しています。  

紐づいたAPIエンドポイントと合わせると、`/rcms-api/1/plain-custom-endpoint?status=...`という形のURLへGETリクエストが送信される想定です。
しかしながら、このリクエストはSwaggerUI上からは実行できないため、curlで動作確認をします。

SwaggerUIの「Curl」に記載されている内容をコピーします。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/4d14b4b3060fa78a86f090c156ed5b5a.png)
```
curl -X 'GET' \
'https://[サイトキー].g.kuroco.app/rcms-api/1/plain-custom-endpoint' \
-H 'accept: */*'
```

ターミナルを開き、コピーしたURLを貼り付け確認します。
その際に、URL末尾に`?クエリキー名=値`を指定するとGETクエリを付加できます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/b27b4ad1dbfbb940da1b9630e5e7c83d.png)
:::tip
`status`をSwaggerUI上で指定できない理由は、[FAQ -> SwaggerUIで確認できないリクエストがあります。確認する方法はありますか？](/ja/docs/faq/how-do-i-verify-requests-that-cannot-be-verified-with-swagger-ui/)を参照してください。
:::

## 関連ドキュメント
- [カスタム処理と紐づいたAPIエンドポイントを作成する](/ja/docs/tutorials/creating-a-custom-function-endpoint/)
- [カスタム処理](/ja/docs/management/function/)
- [Swagger UIを利用して、APIのセキュリティを確認する](/ja/docs/tutorials/how-to-use-swagger-ui/)
- [カスタム処理に利用できるトリガと変数の一覧](/ja/docs/reference/trigger-variables/)


---

# Swagger UIを利用して、コンテンツのデータ構造を確認する

> 元ページ: `tutorials/using-swagger-to-check-the-structure-of-data` ｜ 公式ページ: https://kuroco.app/ja/docs/tutorials/using-swagger-to-check-the-structure-of-data/

Swagger UIを利用すると、KurocoのAPIのレスポンスを確認できます。
今回はSwagger UIを利用して、コンテンツ定義で設定した拡張項目のデータ構造を確認してみます。

### 1. コンテンツ定義を作成する 
[コンテンツ定義](/ja/docs/management/content-structure-topics-group/)のページから右上の[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7bc3399fac90126f8e7c3ae477ed3dca.png)

[コンテンツ定義編集](/ja/docs/management/content-structure-topics-group/)や[コンテンツ定義で利用できる拡張項目一覧](/ja/docs/reference/list-of-extra-column-available-on-content/)を参考に、「画像」の拡張項目を設定してコンテンツ定義を追加します。

今回は下記設定にて項目追加します。

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| 項目名 | 画像 |
| 項目設定 | 画像（KurocoFilesにアップロード） |
| 拡張子 | jpeg、jpg、png |  |

![Image from Gyazo](https://t.gyazo.com/teams/diverta/bed45c8f04f29675ac416a552ae7562a.jpg)

作成したコンテンツ定義のグループIDを控えておきます。(ここでは`7`)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/8a54874fc8f448f0b039a691b8f1f7ef.png)

### 2. 記事を作成する
[記事一覧](/ja/docs/management/content-structure-topics/)のページから右上の[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3780203e3397d238f77f5c61895f936d.png)

[記事編集](/ja/docs/management/content-structure-topics/)を参考に下記のように入力し、[追加する]をクリックして記事を作成します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4b877fd5a077b051292c2bdee5698350.png)

作成した記事のトピックスIDを控えておきます。(ここでは`3`)  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e0e6a55349eb14485ca2b09a7d181f9b.png)

### 3. エンドポイントを作成する
APIのページで[新しいエンドポイントの追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f74bf45953dabfbd888e0385842ff4b9.png)

今回は下記設定にてエンドポイントを作成します。

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| パス | test |             |
|  | 有効/無効 | 有効 |
| モデル | カテゴリー | コンテンツ |
|  | モデル | Topics |
|  | オペレーション | Details |
| topics_group_id | 作成したコンテンツ定義のグループID（ここでは7） |  |

![Image from Gyazo](https://t.gyazo.com/teams/diverta/143d2555a47b210844b7a97c792e50e3.jpg)

入力後、[追加する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a7c9a61ef4438ac9fde4f9f67b9def73.png)

### 4. Swagger UIで拡張項目の構造を確認する
APIのページで[Swagger UI]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6db88e33453e407b66a18d418a3f092f.png)

先ほど作成したエンドポイントをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/86f8e4f3eff41ccd3e0ceb665b52ab5d.png)  

[Try it out]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/fa80414c9b4975615266373b09a380ed.png)

2で確認したトピックスIDを入力して、[Execute]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/cd306ec697163fb046334b6254dfdafb.png)

Responsesの項目のDetailsを確認します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/622853db60e957d130b98c47f6e90b4e.png)

拡張項目のID=1に登録した「画像」の拡張項目については下記のデータ構造になっています。

```
"ext_1": {
  "id": "3_ext_01_0",
  "url": "https://kuroco-*****.g.kuroco-img.app/v=1659513618/files/topics/3_ext_1_0.png",
  "desc": "Kurocoロゴ",
  "url_org": "https://kuroco-*****.g.kuroco-img.app/files/topics/3_ext_1_0.png"
},
```
- 画像のURL: details.ext_1.url  
- 画像の説明: details.ext_1.desc  


同じ要領で他の拡張項目や、list形式のAPIエンドポイントのレスポンスなど、様々なデータを確認できますので、フロントエンドの構築にご活用ください。

## 関連ドキュメント
- [Swagger UIを利用して、APIのセキュリティを確認する](/ja/docs/tutorials/how-to-use-swagger-ui/)
- [エンドポイントの設定方法](/ja/docs/tutorials/configure-endpoint/)
- [コンテンツ定義](/ja/docs/management/content-structure-topics-group/)
- [コンテンツ定義で利用できる項目設定一覧](/ja/docs/reference/list-of-extra-column-available-on-content/)
