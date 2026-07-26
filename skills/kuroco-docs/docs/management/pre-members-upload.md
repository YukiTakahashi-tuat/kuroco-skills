---
title: 仮メンバーアップロード
category: メンバー管理
weight: 1
---

仮メンバーアップロードではcsvファイルをアップロードして、仮メンバーの情報を一括更新できます。

## 仮メンバーアップロードの確認方法
[メンバー管理] -> [メンバー]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9f723805eaeba337a44d33e3dddf6b9b.png)

ページタイトル「メンバー一覧」の上の[メンバー]をクリックし、表示されたプルダウンメニューから、[仮メンバー一覧]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d10649491e3a189749f0fe88210c807c.png)

仮メンバー一覧のページから[アップロード]のタブをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d0bc8cde9d206c4b7c131b4aa613f6b5.png)

## 仮メンバーアップロードの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/8cea88b0b6955389cf49b79f6b0b9860.png)

|項目   |説明  |
| :--- | :--- |
|ファイル設定|[ファイルを選択]をクリックしてアップロードするCSVファイルを選択します。<br/>CSVファイルの内容は[仮メンバーアップロードのCSVファイルについて](#仮メンバーアップロードのcsvファイルについて)をご確認ください。|
|アップロードする|アップロードしたCSVファイルの内容を反映します。|
|バッチ処理でアップロードする|アップロードしたCSVファイルの内容をバッチ処理で実行し、反映します。件数が多い場合にはこちらをご利用ください。|

## 仮メンバーアップロードのCSVファイルについて
仮メンバーアップロード用のCSVファイルは下記のように作成します。  
![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/8b9a6af41673f15a001caa8055800b84.png)

|項目   |説明  |
| :--- | :--- |
|仮メンバーID|新規追加：仮メンバーIDが空の場合は、新規追加になります。<br/>更新：仮メンバーIDが存在している場合は、更新になります。|
|provisional_name|仮メンバーの名前になります。|
|E-mail|仮メンバーのE-mailになります。ext_infoのemailのエイリアスです。|
|有効期限|仮メンバーの有効期限になります。<br/>空の場合は登録から24時間後が有効期限として設定されます。|
|ext_info|ext_infoに登録したい内容は1行目に名前を入力し、各行に値を入力します。|

### 登録される内容
上記のCSVファイルをアップロードすると下記のように登録されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4688f04b6513cbcf3b458da92e82b9f1.png)

## 関連ドキュメント
- [仮メンバー](/ja/docs/management/pre-members/)
- [メンバーアップロード](/ja/docs/management/member-upload/)
- [メンバー](/ja/docs/management/member/)
- [会員登録画面に仮登録機能を実装する](/ja/docs/tutorials/setting-up-pre-member-registration-form/)
