---
title: SCIM SP
category: キャンペーン
weight: 1
---

SCIM SPではサイトに登録されたSCIM SP設定の一覧の確認・追加・更新ができます。

## SCIM SP一覧
### 確認方法
[外部システム連携] -> [ID連携] -> [SCIM SP]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0bb7f32569b64579b5e066f6d7826945.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d6ed381aca973dec6eebe78dc9a13879.png)

|項目   |説明  |
| :--- | :--- |
|有効|SCIM SPの有効状態を確認できます。<br/>![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/4b30584bb33c116421c1795f6bd0ceef.png)：有効<br/>![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/9527261cd42b8bba3cb67821e783fa04.png)：無効|
|SCIM SP ID|自動で採番されるIDを表示します。|
|SCIM SP ID|SCIM SPの名前を表示します。|
|タイプ|SCIM SPのタイプを表示します。|
|更新日時|最終更新日時を表示します。|


## SCIM SPの編集
### 編集方法
[外部システム連携] -> [ID連携] -> [SCIM SP]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0bb7f32569b64579b5e066f6d7826945.png)

SCIM SP一覧ページから編集をしたいSCIM SP設定のIDもしくは名前をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/190c55dd36d3c939882bfc4a9684cf44.png)

### 項目説明
#### SSO SCIM SP編集
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a05a2b9aae60b6d44879c5aaec7c249a.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/99e252096696b9e609df62e2d84aabbb.png)

|項目   |説明  |
| :--- | :--- |
|有効にする|有効にチェックを入れると、現在の設定が有効になり、チェックを外すと、無効になります。（同時に有効にできる SCIM SP は1つだけです。）|
|名前|SCIM SPの名前を入力します。|
|SCIM SP Endpoint URI|SCIM IdP に設定する外部システムのエンドポイント URI|
|タイプ|SCIM機能で利用するサービス名。<br/>※現在はMicrosoft Entra IDのみ対応しています。|
|シークレットキー|マイクロソフトから取得した秘密鍵を入力します。|
|登録時にセットされるグループ|自動で登録されたメンバーの所属するグループを設定します。|
|Internal Key to Store External ID|外部システムの持つ独自のメンバーID形式やデータを保存する拡張項目を設定できます。（メールアドレス/name1/name2/ニックネームを含むテキストフィールドが指定できます）|
|Member attribute mapping|メンバー属性を外部システムにマッピングする設定です。（詳細は以下のセクションで説明します）|
|更新する|入力した内容を反映します。|
|削除する|SCIM SPの設定を削除します。|

Member attribute mappingでは、最大20個のメンバー属性を外部システムにマッピングできます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/aaf95341abfb6271b2fea86256ff14d4.png)

|項目   |説明  |
| :-- | :-- |
| 外部属性キー | 外部APIを通じて外部システムから渡されるデータを含むキーです。（この値は外部システムのドキュメントを参照する必要があります） |
| 内部属性キー | この値をKurocoに保存する列のキーです。（現在はテキストフィールドのみ使用可能で、特別なユースケースとしてメールアドレスやname1/name2/ニックネームを含むことができます） |

## 関連ドキュメント
- [Microsoft Entra IDを使用してSCIMプロビジョニングを実装する](/ja/docs/tutorials/implementing-scim-provisioning-with-microsoft-entra-id/)
- [SAML SP](/ja/docs/management/sso-saml-sp/)
- [IDaaS SP](/ja/docs/management/sso-idaas-sp/)
- [グループ](/ja/docs/management/group/)
