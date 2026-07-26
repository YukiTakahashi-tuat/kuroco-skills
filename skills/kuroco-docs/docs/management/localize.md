---
title: ローカライズ
category: アカウント設定
weight: 1
---

ここでは、多言語・タイムゾーン・日付フォーマットの設定ができます。

## ローカライズの確認方法
[環境設定] -> [ローカライズ]をクリックします。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a9737d2b18c03dd08d3c60c7c3eab386.png)

## ローカライズの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f93b656e31bbb1f12c3762a99a4b40cc.jpg)

|項目   |説明  |
| :--- | :--- |
|多言語設定|サイトの主言語、副言語を設定できます。<br/>多言語設定をしたいときは、「有効にする」をONにし、主言語と副言語を選択します。|
|タイムゾーン|タイムゾーンを選択できます。|
|日付フォーマット|日付フォーマットを選択できます。<br/>表示の例は[日付フォーマットと表示](#日付フォーマットと表示)を参照してください。|
|[更新する]ボタン|設定内容を保存します。|

:::caution
副言語が存在する場合、主言語は変更できません。  
主言語を変更したい場合は一度副言語を全て解除して更新してください。主言語が変更できるようになります。  

ただし、主言語に登録済みのコンテンツは、変更前に登録していた副言語のコンテンツに入れ代わりません。主言語と副言語を入れ替えたい場合は事前にCSVでコンテンツをダウンロードしておくことをお勧めします。
:::

## 日付フォーマットと表示

|管理画面の表示言語|日付フォーマット|表示|
|:--|:--|:--|
| JA   | M dd, yyyy   | 11月 22, 2023 (水) |
| JA   | yyyy/mm/dd   | 2023/11/22 (水)    |
| JA   | dd-M-yyyy    | 22-11月-2023 (水)  |
| JA   | dd-mm-yyyy   | 22-11-2023 (水)    |
| EN   | M dd, yyyy   | Nov 22, 2023 (Wed) |
| EN   | yyyy/mm/dd   | 2023/11/22 (Wed)   |
| EN   | dd-M-yyyy    | 22-Nov-2023 (Wed)  |
| EN   | dd-mm-yyyy   | 22-11-2023 (Wed)   |

## 関連ドキュメント
- [KurocoとNuxt.jsで、多言語サイトを構築する](/ja/docs/tutorials/building-a-multi-language-site/)
- [プレビュー機能で副言語の場合に_langのパラメータを付与できますか?](/ja/docs/faq/can-i-add-a-_lang-parameter-for-sub-language-in-the-preview-function/)