---
title: タグ
category: コンテンツ
weight: 60
---

タグでは、作成したタグの一覧の確認・追加・更新ができます。

## タグ一覧
### 確認方法
[コンテンツ] -> [タグ]をクリックします。   
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b6f66c1cc9d73f7ec8cb3b5ba8d3b94a.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d8fe05565a7f2bd9c76cb90fbf63223a.png)

|項目  |説明  |
| :--- | :--- |
|検索|登録済みのタグを検索できます。[詳細検索]をクリックすると、カテゴリ・公開状況・表示件数の選択欄が表示されます。条件を入力し、[検索する]をクリックすると、タグの絞り込みが可能です。|
|ダウンロードする|登録されているタグ情報をダウンロードします。|
|公開|公開、非公開のいずれかを表示します。<br/>![fetched from Gyazo](https://t.gyazo.com/teams/diverta/04844a6327ba668f74880a0f10682489.png)：公開<br/>![fetched from Gyazo](https://t.gyazo.com/teams/diverta/b483e6f928fc3319266dad8bc633f086.png)：非公開|
|ID|タグ作成時に自動で採番されます。|
|カテゴリ|編集画面で選択されたカテゴリを表示します。|
|タイトル|タグ名を表示します。|
|更新日時|最後に更新された日時を表示します。|
|関連する公開コンテンツ数|タグが紐付けられているコンテンツのうち、公開されているコンテンツの数を表示します。|
|関連する全コンテンツ数|タグが紐付けられているコンテンツの総数を表示します。|
|並び順|数の大きな順に並びます。一覧画面で入力して、画面下の[並び順を更新する]をクリックすると、一覧画面上で並び順だけ変更することができます。|

### 一括処理ボタン
![Image from Gyazo](https://t.gyazo.com/teams/diverta/588bc35ef45d430a48edbd5d5c005a78.jpg)

一覧の左端のチェックボックスにチェックを入れて、下記いずれかをクリックすると、選択したタグに対して一括で処理を行います。

|項目   |説明  |
| :--- | :--- |
|公開にする|タグを公開にします。|
|非公開にする|タグを非公開にします。|
|削除する|タグを削除します。|
|並び順を更新する|並び順フィールドに記載された順に並び順を変更します。数字のみ利用可能で、数が大きい方が上位表示されます。|。

### ダウンロード
ダウンロードするボタンを押すとダウンロード設定モーダルが開きます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ea160b09759686c317cff26f974154d9.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/36f881b2ad317696419e4bb2cb7151ee.png)

| 項目 | 説明 |
| :--- | :--- |
| 生成されるCSVの行数 |ダウンロードされるデータの件数が表示されます。|
| 文字コード | ダウンロードする文字コードを指定します。 |
| キャンセル | モーダルを閉じます。 |
| CSVをダウンロードする | 設定した内容でダウンロードします。 |

## タグの編集
### 編集方法
[コンテンツ] -> [タグ]をクリックします。   
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b6f66c1cc9d73f7ec8cb3b5ba8d3b94a.png)

タグ一覧ページから編集をしたいタグの[タイトル]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/dad0e3befb46d59d546a6379dbeaf51e.png)

### 項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/5b109bcd5a9180e063d6521dbe180568.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/bbb1e3d3311cf077f5bf3f92bea42b84.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/78493727155920ddb5349fe84ca0f407.png)

|項目  |説明  |
| :--- | :--- |
|タイトル|タグ名を入力します。|
|カテゴリ|タグのカテゴリを選択します。詳しくは後述の「タグカテゴリ」をご参照ください。|
|並び順|入力すると数の大きな順に並びます。|
|関連する公開コンテンツ数|タグが紐付けられているコンテンツのうち、公開されているコンテンツの数を表示します。|
|関連する全コンテンツ数|タグが紐付けられているコンテンツの総数を表示します。|
|項目１～１０|APIで取得できます。|

### 公開設定
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a904f58e602063d85b5cfbb1f178f35a.png)

|項目   |説明  |
| :--- | :--- |
|ダウンロードする|登録されているコンテンツカテゴリ情報をダウンロードします。|
|公開にする|カテゴリを公開します。|
|非公開にする|カテゴリを非公開にします。|
|公開日指定|開始日付、終了日付を任意に指定してカテゴリを公開します。|

### 承認ワークフロー設定
承認ワークフローの承認対象コンテンツにタグを指定すると表示されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d1d58f5a2b61a83bc7a24544950d538f.png)

|項目   |説明  |
| :--- | :--- |
|ワークフロー|承認ワークフローを選択します。|
|承認の反映日時|承認が反映される日時を設定します。|
|タグ|関連する承認ワークフローのタグを選択します。<br/>承認ワークフローのタグは「タグを追加する」ボタンで追加、または承認ワークフロータグ一覧画面で追加や削除ができます。|

### 各ボタン/更新コメント
![Image from Gyazo](https://t.gyazo.com/teams/diverta/418dd62976d9bc318dbb72877797bd0e.png)

|項目   |説明  |
| :--- | :--- |
|更新する|タグの変更を反映します。|
|途中保存する|編集中の内容を反映せずに途中保存します。|
|削除する|表示しているタグを削除します。|
|更新コメント|更新時にコメントを残すことができます。|

### 更新履歴の確認
タグ編集画面右上の[その他]をクリックし、[更新履歴]をクリックすると、編集履歴が一覧で確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c1c2ccbb7c869982586b63e5910b91c3.png)

#### タグ編集更新履歴
![Image from Gyazo](https://t.gyazo.com/teams/diverta/89febc0eedaeda3f31e2c295410c90ab.png)

|項目 |説明 |
| :--- | :--- |
|版|版を表示します。<br/>クリックすると対象の版の状態を確認できます。|
|更新日時|コンテンツが更新された日時を表示します。|
|更新者|コンテンツを更新したメンバー名を表示します。|
|アクション|実行した処理の種類を表示します。<br/>アクションは以下の6種類です。<br/><ul><li>新規追加</li><li>更新</li><li>削除</li><li>申請</li><li>承認</li><li>承認差し戻し</li></ul>|
|コメント|更新時に残したコメントを表示します。|
|内容|更新した内容を表示します。|

## 関連ドキュメント
- [タグカテゴリ](/ja/docs/management/tag-category/)
- [タグ一覧](/ja/docs/management/tag-list/)
- [タグアップロード](/ja/docs/management/tag-upload/)
- [承認ワークフロー](/ja/docs/management/workflow/)
- [タグ名にスペースを含めたい](/ja/docs/faq/can-i-use-spaces-in-tag-names/)
- [APIのレスポンスをタグカテゴリで絞り込みたい](/ja/docs/faq/filtering-api-responses-by-tag-category/)
