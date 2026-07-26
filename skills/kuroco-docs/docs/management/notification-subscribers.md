---
title: 配信 購読者一覧
category: キャンペーン
weight: 66
---

配信するメールアドレスを設定します。
アドレスをひとつひとつ登録することも、CSVで一括登録（アップロード）も可能です。

## 購読者一覧画面への遷移方法
[チャネル] -> [一括配信] をクリックします。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b7e3e73f672e541124a780460b560ccc.png)

配信一覧画面のタイトルをクリックします。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/5eeeb19a4f3bc92a330faf543750e91b.png)

配信基本設定画面の「購読者」タブをクリックします。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/bfd6d16027ec5ee98f435bb67097ad8a.png)

## 配信購読者一覧　項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/890b5c7dbf92d3738c28c817d70a1544.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/993a38699062a8c319bf52ae17a6a2ea.png)

|  項目  |  説明  |
| :--- | :--- |
| メールアドレスで追加 | 購読者をメールアドレスで追加します。 |
| メンバーIDで追加 | 購読者をメンバーIDで追加します。 |
|  検索機能 | 【メンバー登録あり／メンバー登録あり／無選択】＋【メールアドレス】で、購読者を検索します。  |
|  メンバーID  |  購読者がユーザー画面から購読を登録した場合、もしくはCSVで一括登録した場合に、メンバーIDが表示されます。<br/>メンバーIDとメール アドレスが紐付けられていると、アドレスが変更された際に、自動で宛先も変更されます。  |
| キー | 購読者のキーが表示されます。 |
| 登録日時  | 購読を登録した日時が表示されます。|

## 一括処理
### 購読者削除
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7f90246100099454f72588bad3166e8a.png)

購読者一覧の左端のチェックボックスにチェックを入れて、[削除する]をクリックすると、選択した購読者を削除します。

### 購読者一覧CSVダウンロード
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2cc67d3bb422b8689c52c82fac10f57b.png)

購読者一覧画面右上の[その他]をクリックし、 [ダウンロード]をクリックすると、CSV形式で購読者一覧をダウンロードできます。

### 購読者一覧CSVアップロード
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c58ae044276702882e4723c8cd4b4b0d.png)

購読者一覧画面右上の[その他]をクリックし、 [アップロード]をクリックすると、購読者一覧のCSVアップロードページに遷移します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6beb67fa58d387303d2134272f9caa65.png)

|  項目  |  説明  |
| :--- | :--- |
|アップロード種別|CSVのデータを追加するか、現在のデータと入れ替えるか選択します。|
|ファイル設定|[ファイルを選択]をクリックしてアップロードするCSVファイルを選択します。|
|更新する|クリックすると購読者のCSVアップロードが実行されます|

## 関連ドキュメント
- [配信の購読者を登録する方法](/ja/docs/tutorials/how-to-register-subscribers-on-magazine/)
- [KurocoとNuxt.jsで配信購読者の登録・停止フォームを作成する](/ja/docs/tutorials/implement-a-magazine-subscription-unsubscription-form/)