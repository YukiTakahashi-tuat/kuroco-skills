---
title: コンテンツを公開したまま、指定の日時に更新する
category: コンテンツ管理
weight: 1
---

## 概要
このチュートリアルでは、[承認ワークフロー](/ja/docs/management/workflow/)を使用して、コンテンツの更新を指定した日時に反映させる方法について説明します。  

### 学べること
指定した日時にコンテンツの更新を反映させる方法を、以下の手順で実装します。  

- [承認ワークフローを作成する](#承認ワークフローを作成する)
- [コンテンツ編集画面で「承認の反映日時」を指定して更新する](#コンテンツ編集画面で「承認の反映日時」を指定して更新する)
- [承認者が承認する](#承認者が承認する)
- [反映待ちのコンテンツを確認する](#反映待ちのコンテンツを確認する)

### 前提条件
このチュートリアルでは、「お知らせ」のコンテンツにある「期間限定キャッシュバックキャンペーンのお知らせ」というタイトルの投稿を使用することにします。  
コンテンツの作成方法の詳細については、チュートリアル「[コンテンツ定義を作成する](/ja/docs/tutorials/adding-a-topics/)」を参照してください。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d176ea11cb57c1b320b396bca26d0948.jpg)

## 承認ワークフローを作成する
[オペレーション]->[承認ワークフロー]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/aaff8286fb95f148c3d13e76d7856ea2.png)
[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6ce8dbee41777aa32351506085e02f88.png)

承認ワークフローの基本設定が表示されるので、以下のように設定して[追加する]をクリックします。  

|項目   |内容  |
| :--- | :--- |
|名前|ワークフローの名前を入力します。|
|有効／無効|[有効]にチェックを入れます。|
|コンテンツ|承認ワークフローを利用するコンテンツを選択します。(今回は[お知らせ]を設定)|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1d7865b0d8fc6b44ee86c7a3dd71798a.jpg)

続いてフロー設定が表示されるので、以下のように設定して、[更新する]をクリックします。  
各項目の説明は[承認ワークフロー](/ja/docs/management/workflow/#項目説明-2)を参照ください。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/daf85f4f27a15e6e987c103944cf366e.jpg)
## コンテンツ編集画面で「承認の反映日時」を指定して更新する
先ほど設定した[お知らせ]のコンテンツで承認ワークフローが利用できるようになっています。  
更新したいコンテンツのタイトルをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4dfb719c15320ede4e1b420be7ceab42.png)

コンテンツの内容を変更し、ワークフロー設定を下記のように設定し、[更新する]をクリックします。  

|項目   |内容  |
| :--- | :--- |
|ワークフロー|ワークフローを選択します。|
|承認の反映日時|記事の更新を反映させる日付と時刻を設定します。|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/76af9c428d2a5ea3f5a3faf90a036b94.jpg)

:::tip
選択できる時刻の間隔は以下のFAQを参考に変更できます。  
[コンテンツ公開日時の設定で、時間の選択間隔を変更できますか？](/ja/docs/faq/can-i-change-the-time-selection-interval-for-the-publication-settings/)
:::

## 承認者が承認する
対象のコンテンツ一覧のページに承認ワークフローで申請中のコンテンツが表示されるので、タイトルをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c2077e408e45b91dbb0e7130a8f9bbc4.png)

コンテンツの詳細が表示されるので、内容を確認し、[承認する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ec9736d6ec66584aa9d6943e461eeab6.png)

以上で、設定が完了です。  
設定した「承認の反映日時」に内容が更新されます。

:::tip
承認の作業は[承認ワークフロー](/ja/docs/management/workflow/)で設定したメンバーのほかに、「スーパーユーザー」や「コンテンツ（管理者）」の権限を持つグループのメンバーが行えます。  
:::

## 反映待ちのコンテンツを確認する
承認が完了し、反映待ちの状態になっているコンテンツは、コンテンツ一覧の申請中データの更新日時に`[承認完了]`の表示が付きます。  
また、[>>承認後反映待ち一覧]をクリックすると、バッチ一覧のページに遷移し、承認後反映待ちになっているコンテンツの一覧を確認できます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ebee94a9de964deda96763227a614364.png)

![Image from Gyazo](https://t.gyazo.com/teams/diverta/fd7df17832d8b6513a349d107991284d.png)

## 関連ドキュメント
- [承認ワークフロー基本設定](/ja/docs/management/workflow/#承認ワークフロー基本設定)
- [承認ワークフローフロー設定](/ja/docs/management/workflow/#承認ワークフローフロー設定)
- [コンテンツの編集](/ja/docs/management/content-structure-topics/#コンテンツの編集)
- [コンテンツ公開日時の設定で、時間の選択間隔を変更できますか？](/ja/docs/faq/can-i-change-the-time-selection-interval-for-the-publication-settings/)