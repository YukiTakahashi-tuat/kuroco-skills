---
title: コンテンツカテゴリアップロード
category: コンテンツ定義
weight: 70
---

コンテンツカテゴリアップロードではCSVをアップロードしてカテゴリを一括で更新できます。

## コンテンツカテゴリアップロードの確認方法
［コンテンツ定義］をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6d477495dee779847cbef94b8f191b26.png)

カテゴリを確認したいコンテンツ定義の［カテゴリ設定］をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3a81b97d776c2046834a2ce63b723fa3.png)

コンテンツカテゴリ一覧の画面から右上の[その他]をクリックし、[アップロード]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b920b5dd92770f321052b229669faf64.png)

## コンテンツカテゴリアップロードの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/766fb20992554b609b80414fc3298b7e.png)

|項目   |説明  |
| :--- | :--- |
|CSVファイル|[ファイルを選択]をクリックしてアップロードするCSVファイルを選択します。<br/>CSVファイルのサンプルは右上の三点リーダをクリックし、[ダウンロード]から取得できます。|
|文字コード|文字コードを選択します。|
|アップロードする|アップロードしたCSVファイルの内容を反映します。|

## コンテンツカテゴリアップロード時の挙動
- 新規追加：カテゴリIDが空の場合は、新規追加になります。
- 更新：カテゴリIDが存在している場合は、更新になります。
- 削除：カテゴリIDを指定して、削除フラグに1を入れると、削除になります。

## 関連ドキュメント
- [コンテンツカテゴリ](/ja/docs/management/content-structure-topics-category/)
- [コンテンツアップロード/ダウンロード](/ja/docs/management/content-structure-topics-csv/)
- [コンテンツ定義](/ja/docs/management/content-structure-topics-group/)
- [CSVでコンテンツを一括更新する](/ja/docs/tutorials/bulk-upload-in-csv/)
- [CSVによるコンテンツのアップロードはできますか？](/ja/docs/faq/can-i-upload-topics-using-csv-files/)
