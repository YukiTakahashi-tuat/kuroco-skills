---
title: フォーム項目設定
category: キャンペーン
weight: 93
---

フォーム項目設定ではフォームで入力する項目の設定ができます。

## フォーム項目設定の確認方法
[チャネル] -> [WEB] -> [フォーム]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/75a19c3ed4da661b3cf6cc5d46cee513.png)

編集したいフォームの[タイトル]をクリックします。 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f68fa638bc405db1a3425d539026cbd3.png)

フォーム基本設定ページからタブ[項目設定]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/fa0ffd92f013ba2aa6a3f396ceedd076.png)

## フォーム項目設定 項目説明

### フォーム内容

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9f227e005e206149491933a9cfffad53.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7310ad8e1d905fb212c841065241715d.png)

| 項目 | 説明 |
| :--- | :--- |
|タイトル|フォームに表示するタイトルです。|
|必須属性|任意：入力（選択）しなくても、エラーになりません。<br/>必須：入力（選択）していないと、エラーを表示します。<br/>利用しない：フォームで、非表示にします。|
|回答形態／入力制限|回答形態を選択します。<br/>[設定]のリンクから選択項目、拡張子、入力項目等の設定ができます。<br/>※ 詳細な記述方法は次のセクションで説明します。
|並び順(大きい方が上)|項目の並び順を指定できます。数値の大きい順に並びます。|
|識別子|項目の識別子です。自動で設定されます。|
|クリア|該当する項目の設定をクリアします。|

### 回答形態の設定方法
[設定]のリンクをクリックすると、選択した回答形態に対応した入力ページが表示されます。  
例：改行なし短文（テキストボックス）、改行ありの長文（テキストエリア）  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/51ffb16fba04e123ce99bd5c9fe8516a.png)

例：単一選択(ラジオボタン)、単一選択(セレクトボックス)、複数選択(チェックボックス) 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/32d3064d2dab280af0b73de750ea869c.jpg)  

### 例：日付フォーマット

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f17a2431fbb9d224d5563f1a7c2e8eb0.png)

### 例：ファイル(KurocoFiles)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1deafbc04d468d64554a3c5cbce9696d.png)

### 例：マトリックス

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8a08868b41a779f74fd54628d7c4fbb9.png)

### カテゴリ編集
フォームに表示する、カテゴリを設定します。  
「配信先」にメールアドレスを入力することで、フォームのカテゴリによる通知メールの配信先を変更できます。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/30968a09f470e18fe2a45552d9e5e701.png)

| 項目 | 説明 |
| :--- | :--- |
|ID|カテゴリを追加時に自動で採番されます。|
|カテゴリ|カテゴリ名を入力します。|
|配信先メールアドレス|カテゴリ毎に通知アドレスを設定します。複数のアドレスを設定する場合は、一つのアドレスを設定後に改行（Enterキー）して設定します。|
|並び順|数値が大きい順に並びます。|
|削除|チェックボックスにチェックを入れて、最下部の[更新する]をクリックするとカテゴリの削除ができます。|

## ボタンの説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/b6878a27ce14694241210d86994b1a7b.png)

| 項目 | 説明 |
| :--- | :--- |
| [更新する] ボタン | 設定内容を保存します。|
| [ダウンロードする] ボタン | CSV形式でデータをダウンロードします。 |

### アップロード
CSV形式のファイルをアップロードして、項目設定の内容を一括更新できます。  
CSVファイルの内容については[更新する]横の[ダウンロードする]ボタンからダウンロードしたファイルで確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/922142902f61e42b43307e0e9011d368.png)

### 項目設定更新履歴の確認
フォーム編集画面右上の[その他]をクリックし、[項目設定更新履歴]をクリックすると、項目設定の編集履歴が一覧で確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/3580d6a2bae2b36377a7a1e656857680.png)

#### カテゴリ編集更新履歴
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6c8b4b52b11bf1514b783f01cf8c9aed.png)

|項目 |説明 |
| :--- | :--- |
|版|版を表示します。<br/>クリックすると対象の版の状態を確認できます。|
|更新日時|コンテンツが更新された日時を表示します。|
|更新者|コンテンツを更新したメンバー名を表示します。|
|アクション|実行した処理の種類を表示します。<br/>アクションは以下の6種類です。<br/><ul><li>新規追加</li><li>更新</li><li>削除</li><li>申請</li><li>承認</li><li>承認差し戻し</li></ul>|
|コメント|更新時に残したコメントを表示します。|
|内容|更新した内容を表示します。|

## 関連ドキュメント
- [フォーム定義で利用できるフォーム項目一覧](/ja/docs/reference/form-field-list/)
- [KurocoとNuxt.jsで、フォーム画面を構築する](/ja/docs/tutorials/setting-up-inquiry-forms/)
- [フォーム項目の選択肢によって管理者宛通知の宛先を変えることはできますか？](/ja/docs/faq/how-can-i-change-the-destination-of-the-email-recipients-depending-on-the-item-choices/)