---
title: 拡張項目設定
description: メンバーの拡張項目を設定では、標準の項目以外の項目をメンバーの情報に追加できます。
---

メンバーの拡張項目設定では、標準の項目以外の項目をメンバーの情報に追加できます。

## 拡張項目設定の確認方法
[メンバー管理] -> [メンバー]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9f723805eaeba337a44d33e3dddf6b9b.png)

ページタイトル「メンバー一覧」の上の[メンバー]をクリックし、表示されたプルダウンメニューから、[メンバー詳細設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1c4153ee44a6727c9da745e24ccd561b.png)

その他の設定の[登録されるメンバーの拡張項目を設定する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e108df69780d992ab342c29294a6119d.png)

## 拡張項目設定の項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/52a18c3a2737b0e2bb47321a3ec03ff7.png)

|項目   |説明  |
| :--- | :--- |
|項目名(必須)|項目名を入力します。<br/>入力した項目名はメンバー編集画面の[プロフィール情報]タブに表示されます|
|識別子(必須/半角英数字)|識別子を入力します。|
|設定|入力形態を選択します。<br/>単一選択などの選択形式の選択肢は、`[キー]::[値](改行)`の形式で入力します。<br/>例：単一選択<br/>0::受け取る<br/>1::受け取らない|
|入力制限|入力制限を設定します。|
|並び順|表示順を入力します。値の大きい方が上に並びます。|

## 一括設定
![Image from Gyazo](https://t.gyazo.com/teams/diverta/665b852d0795d0e09b5c9065af6d8a2a.png)

一括設定ではメンバーの拡張項目の設定をJSONファイルでエクスポート・インポートできます。

## ボタンの説明
[更新する]のボタンをクリックすると、拡張項目設定の変更内容が反映されます。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/929635c0373b14ad3107420e442707cc.png)

## 関連ドキュメント
- [メンバー詳細設定で利用できる拡張項目一覧](/ja/docs/reference/list-of-extra-column-available-on-member-field-settings/)