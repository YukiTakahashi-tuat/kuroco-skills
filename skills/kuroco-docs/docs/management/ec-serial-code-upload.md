---
title: クーポンコード アップロード
category: EC
weight: 1
---

クーポンコード アップロードではクーポンコードをCSVで一括アップロードできます。

## クーポンコード アップロードの確認方法
[EC]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/1858974bdfd209b0717e16ed7a5d4e3d.png)

ECメインメニューから[クーポンコード設定]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a0addcce8c0c6d7eee23f9e66bd8dc59.png)

クーポンコード設定のページから[クーポンコード アップロード]のタブをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/fe1d608781f9e687f459c1ea1a524c8a.png)

## クーポンコード アップロードの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/21f64396a9e883200815cbfe868e6668.png)

|項目   |説明  |
| :--- | :--- |
|csvファイル|アップロードするCSVファイルを登録します。CSVファイルの雛形はクーポンコード ダウンロードからダウンロードできます。|
|クーポンコード重複時の動作|クーポンコードが重複した場合の動作を選択します。<li>全ての取り込みを停止</li><li>重複したものを無視</li><li>上書き保存</li>|
|アップロードする|クリックすると選択したCSVの情報でクーポンコードをアップロードします。|

## CSVについて
**※CSVのフォーマットは「クーポンコードダウンロード」から取得してください**  
**※「対象商品」、「数量」、「有効期限」、「最終更新日」の各項目はアップロード時には無視されます。**

|項目   |説明  |
| :--- | :--- |
|クーポンコード|対象クーポンコードです、新規登録時には既に発行されているものと重複しない文字列を指定してください。<br/>既に発行済みのコードと重複した場合は`クーポンコード重複時の動作`の選択に従って処理が行われます。<br/>尚、クーポンコードの長さはデフォルト設定では16文字です。|
|クーポンコード定義ID|対象クーポンコードの「クーポンコード定義ID」を指定してください。![Image from Gyazo](https://t.gyazo.com/teams/diverta/7502dec92b459f00b9a695700019be34.jpg?witdh=600)|
|発行日|クーポンコードを登録日付です。|

## 関連ドキュメント
- [クーポンコード ダウンロード](/ja/docs/management/ec-serial-code-download/)
- [クーポンコード設定](/ja/docs/management/ec-serial-code-group-list/)
- [クーポンコード一覧](/ja/docs/management/ec-serial-code-list/)
- [クーポンコード設定編集](/ja/docs/management/ec-serial-code-group-edit/)
