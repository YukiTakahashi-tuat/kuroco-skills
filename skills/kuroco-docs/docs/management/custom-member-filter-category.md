---
title: カスタムメンバーフィルターカテゴリ
description: カスタムメンバーフィルターカテゴリ設定では、カスタムメンバーフィルターを利用するモジュールをカテゴリを作成して分類できます。
---

カスタムメンバーフィルターカテゴリ設定では、カスタムメンバーフィルターを利用するモジュールをカテゴリを作成して分類できます。  

## カスタムメンバーフィルターカテゴリ一覧
### 確認方法

[メンバー管理] -> [カスタムメンバーフィルター]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/bcb53cec82338ffccb79177625254bd3.png)

ページタイトルの上の[カスタムメンバーフィルター]をクリックし、表示されたプルダウンの中にある[カテゴリ設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/182ddedb37573723a595ad7ba97247c8.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/708fb7e34cbf5dbd44b4eec19ee159ba.png)

|項目   |説明  |
| :--- | :--- |
|ID|カテゴリ毎に固有のIDを表示します。|
|カテゴリ名|カテゴリ名を表示します。|
|モジュール|利用可能なモジュールを表示します。|
|並び順|数字の大きい順に並びます。|
|更新日時|最終更新日時を表示します。|
|削除する|カテゴリを削除します。|
|並び順を更新する|並び順フィールドに記載された順に並び順を変更します。数字のみ利用可能で、数が大きい方が上位表示されます。|

## カテゴリ編集
### 確認方法
[メンバー管理] -> [カスタムメンバーフィルター]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/bcb53cec82338ffccb79177625254bd3.png)

ページタイトルの上の[カスタムメンバーフィルター]をクリックし、表示されたプルダウンの中にある[カテゴリ設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/182ddedb37573723a595ad7ba97247c8.png)

編集をしたいカテゴリの[カテゴリ名]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0c12a63250c1887d0125c999d6edd6c9.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a6c5fb785fd99b97ad57a5a926033d4c.png)

|項目   |説明  |
| :--- | :--- |
|カテゴリ名|カテゴリ名を表示します。|
|モジュール|カテゴリに属するカスタムメンバーフィルターをどのモジュールで使用するか指定します。<br/>指定したモジュールがどの画面で利用可能になるかは[設定したカテゴリのモジュール指定が有効になる機能](#設定したカテゴリのモジュール指定が有効になる機能)を参照してください。|
|並び順|数字の大きい順に並びます。|
|更新する|カテゴリの編集内容を反映します。|
|削除する|カテゴリを削除します。|

### 更新履歴の確認
カテゴリ編集画面右上の「その他」をクリックし、[更新履歴]をクリックすると、カテゴリの編集履歴が一覧で確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/eeff6cc6d3c2d070abb3cfa968bec1a4.png)

#### カテゴリ編集更新履歴
![Image from Gyazo](https://t.gyazo.com/teams/diverta/56b398187e22934c22e81b286faf2e44.png)

|項目 |説明 |
| :--- | :--- |
|版|版を表示します。<br/>クリックすると対象の版の状態を確認できます。|
|更新日時|コンテンツが更新された日時を表示します。|
|更新者|コンテンツを更新したメンバー名を表示します。|
|アクション|実行した処理の種類を表示します。<br/>アクションは以下の6種類です。<br/><ul><li>新規追加</li><li>更新</li><li>削除</li><li>申請</li><li>承認</li><li>承認差し戻し</li></ul>|
|コメント|更新時に残したコメントを表示します。|
|内容|更新した内容を表示します。|

### 設定したカテゴリのモジュール指定が有効になる機能
#### コンテンツ
[コンテンツ編集](/ja/docs/management/content-structure-topics/#content-editor)画面の「詳細設定」内「APIリクエスト制限」で利用可能になります。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2ae6762ff413665ec0323bae346f0e05.png)

#### メンバー
一覧でのメンバー検索
[メンバー管理] -> [[メンバー](/ja/docs/management/member)]の「詳細検索」で利用可能です。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/077f7ac7fd8075ae8ac1bb598a4c2153.png)

#### フォーム
[チャネル] -> [WEB] -> [フォーム]より、[対象フォームの基本設定](/ja/docs/management/inquiry-basic-settings)「APIリクエスト制限」で利用可能になります。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3f0e6cd5bda057769234bc54a283b165.png)

#### API
[API] -> [エンドポイントの設定](/ja/docs/management/api-list/)の[APIリクエスト制限]で「MemberCustomSearchAuth」を選択した場合、利用可能になります。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e419187571dc84c634da109dfb42f26a.png)

#### 配信
[チャネル] -> [一括配信]より、[対象配信の基本設定](/ja/docs/management/notification-basic-settings/#existing-notification)「あて先を設定する」で利用可能になります。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/afecc7ea061f40e5a4706f6bdbc3aa6c.png)

## 関連ドキュメント
- [カスタムメンバーフィルター](/ja/docs/management/custom-member-filter/)
- [カスタムメンバーフィルターを利用する](/ja/docs/tutorials/using-custom-member-filters/)
- [カスタムメンバーフィルターで利用できるカスタム処理の変数](/ja/docs/reference/variables-for-custom-function-available-in-custom-member-filters/)
