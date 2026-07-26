---
title: SKU設定
category: EC
weight: 1
---

SKU設定では、SKUの雛形となる情報を設定できます。

Kurocoではコンテンツを商品として扱い、SKUをコンテンツに紐付けて管理します。
SKU設定とSKUの関係は、コンテンツ定義とコンテンツの関係に似ています。
コンテンツ定義で各コンテンツの拡張項目を設定するのと同様に、SKU設定では各SKUの拡張項目などを設定します。
SKU設定は必ず1つのコンテンツ定義に関連付けられます。


データ概念は以下のようになります。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/ff140004c5800f74139488f4719e4c14.png)

## SKU設定の確認方法
### まだSKU設定が追加されてい無い場合
[EC]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1858974bdfd209b0717e16ed7a5d4e3d.png)

ECメインメニューから[SKU設定を追加]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e7ccf54f111dab9924e5e8a28f5ddf05.png)

### 既にSKU設定が追加されている場合
[EC]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1858974bdfd209b0717e16ed7a5d4e3d.png)

ECメインメニューから[EC]をクリックし、表示されたプルダウンから[SKU設定一覧]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/24d3861b937f84b73fe7b5238d868fff.png)

SKU設定一覧のページから右上の[＋追加]をクリックするか、編集したいSKU設定の[設定]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/51926c3975ee1fa1358207d036f15e39.png)

## SKU設定の項目説明

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0a6157443bdd9883202ac7a685d6aaeb.png)

|項目   |説明  |
| :--- | :--- |
|SKU設定名|SKU設定の名前を入力します。|
|コンテンツ定義|紐づけるコンテンツ定義を選択します。|
|有料会員グループ|有料会員サイトにおける会員プランなどの商品を定義する場合はチェックを入れます。|

## SKU 拡張項目

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/c135ada3cb62965ecfe59fda4dcbec4b.png)

|項目   |説明  |
| :--- | :--- |
|ID|拡張項目のIDです。自動採番されます。|
|親項目|作成した項目に親項目を指定する場合はこちらを利用します。|
|項目名、注釈|項目の名称と注釈を入力できます。注釈には、項目についてのメモや注意書きなどを記入できます。|
|設定項目|設定項目を選択します|
|並び順(大きい方が上)|拡張項目の並び順を指定します。数が大きいものが上に表示されます。|

## 詳細設定

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/71a94df59e79d240aa169712cc01f5ad.png)

|項目   |説明  |
| :--- | :--- |
|閲覧制限|作られたSKU設定を見ることができるグループを選択します。<br/>閲覧を「許可する」設定です。|
|編集制限|SKU設定を編集できるグループを選択します。<br/>編集を「許可する」設定です。|

## 公開設定

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4b10970a648e1ffa92cb5a89c4000f89.png)

|項目   |説明  |
| :--- | :--- |
|公開にする|SKU設定を公開します。|
|非公開にする|SKU設定を非公開にします。|
|公開日指定|開始日付、終了日付を任意に指定してSKU設定を公開します。|

## 追加するボタン、更新コメント

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ff476b3fac0633f5c7fdf10413fca2cd.png)

|項目   |説明  |
| :--- | :--- |
|追加する|SKU設定の変更を反映します。|
|更新コメント|SKU設定を更新する際にコメントを残すことができます。|

## 関連ドキュメント
- [SKU設定一覧](/ja/docs/management/ec-product-group-list/)
- [SKU一覧](/ja/docs/management/ec-combination-list/)
- [商品設定](/ja/docs/management/ec-product-edit/)
- [コンテンツ定義](/ja/docs/management/content-structure-topics-group/)
- [管理画面よりECの設定を行う](/ja/docs/tutorials/ec-management/)
