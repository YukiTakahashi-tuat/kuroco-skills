---
title: ファイルにcreditとdescriptionのmeta情報を追加する
description: ファイルにクレジットや説明のメタデータを追加するには、ファイルマネージャのKurocoFiles(メタデータ付き) ディレクトリを使用します。
---

## 概要
クレジット情報は、ファイルの作成者や所有者の著作物を正確に特定するのに役立ち、説明文は、他の人がファイルの目的や内容を理解するのを容易にします。特に著作権で保護された資料の場合、クレジット情報と説明文の記載が法的に要求される場合があります。  
ファイルにクレジットや説明のメタデータを追加するには、ファイルマネージャのKurocoFiles(メタデータ付き) ディレクトリを使用します。

## 設定方法
[ファイルマネージャー](/ja/docs/management/file-manager/)から[KurocoFiles(メタデータ付き)]ディレクトリに遷移します。  
なお、クレジットや説明文の情報は、このディレクトリにあるファイルにしか入れることができません。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f127f71c21d886f1710c996958fce61c.jpg)

追加したいファイルの上で右クリックし、「メタデータ」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6b242401af6bfdffa340e239d9fd6e22.png)

メタデータウィンドウが開くので、説明とクレジットを入力します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/70c16d4b0bc54292efdc28c1787e0c70.png)

以上です。この情報はファイルとともに保存され、ファイルの出所や目的を特定するために使用できます。

## 確認方法
設定したクレジットと説明はAPIのレスポンスに含まれます。  

### コンテンツ定義を作成する
確認のため、ファイル(ファイルマネージャーから)の項目を持つコンテンツ定義を用意します。

[コンテンツ定義一覧](/ja/docs/management/content-structure-topics-group/)の画面から[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d110338461cc1372404040efe7e58014.png)

以下の内容で設定をします。  

全般

|項目|設定|
|:--|:--|
|名前|My Content|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d0309edcb5566f09a23c038ceb2001b1.png)

項目設定

|項目|設定|
|:--|:--|
|項目名|My Image|
|項目設定|ファイル(ファイルマネージャーから)|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/16381f1fcaffca2dd282ee510fde5f64.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/8f046a24c79079908014b2874befa433.png)

設定ができたら[追加する]をクリックしてコンテンツ定義を追加します。  

### コンテンツを追加する
[コンテンツ一覧](/ja/docs/management/content-structure-topics/)の画面から[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a7178ec2a0600c86f25320ad3eca58d8.png)

以下を入力し、[追加する]をクリックします。 

|項目|値|
|:--|:--|
|タイトル|My Image|
|My Image|クレジットと説明を追加したファイル|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e19d20bd9098d06d26acfff4c6eecd50.png)

### エンドポイントを作成する
[API](/ja/docs/management/api-list/)の画面から[新しいエンドポイントの追加]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/21831b02823d8ec43ef328ba8c998ad7.png)

以下のエンドポイントを作成します。

|項目|設定内容|
| :--- | :--- |
|パス|list|
|カテゴリー|コンテンツ|
|モデル|Topics|
|オペレーション|list|
|topics_group_id|コンテンツ定義のID|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9c094bdd38abe6bb38e1ca0549832f88.jpg)

設定ができたら[追加する]をクリックしてエンドポイントを追加します。

### Swagger UIでレスポンスを確認する
対象のAPIから[Swagger UI]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d94c23921b75e396d141f8d88ec62c0a.png)

Topics::listのエンドポイントのTry it Outをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0778409cc19b8b867d73478909e50a7d.png)

[Execute]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3c8a6b9e73587aaca570da4532474de8.jpg)

ファイルのクレジットと説明のメタデータを含むレスポンスが得られます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/37d2e0973b0a98debdcec3364d95118b.png)

## 関連ドキュメント
- [ファイルマネージャー](/ja/docs/management/file-manager/)
- [KurocoFilesディレクトリとドメインの使い分けについて](/ja/docs/tutorials/kurocofiles-directories-and-domains-usage/)
- [Swagger UIを利用して、コンテンツのデータ構造を確認する](/ja/docs/tutorials/using-swagger-to-check-the-structure-of-data/)
- [ファイルマネージャーにアップロードした画像をコンテンツの拡張項目で使用できますか？](/ja/docs/faq/can-i-use-kurocofiles-images-in-additional-fields/)
