---
title: APIでレスポンスされる言語の優先順位について
description: Kurocoで多言語の設定をしている場合、APIのレスポンスは言語毎に行われます。レスポンスされる言語は以下の優先順位で決定されますのでご参照ください。
---

Kurocoで多言語の設定をしている場合、APIのレスポンスは言語毎に行われます。
レスポンスされる言語は以下の優先順位で決定されますのでご参照ください。

## レスポンスされる言語の決定順位
1. QueryStringの_lang
2. リクエストヘッダーのACCEPT-LANGUAGE
3. サイトの主言語

## レスポンスされた言語の確認
APIレスポンスヘッダーに、返されたデータの言語を示す Content-language パラメータが含まれます。  
こちらのパラメータを確認することで、どの言語がレスポンスされているかを確認可能です。

_langパラメータ：設定なし  
ブラウザ設定：英語
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3f22a12b261842f7526d77665c1085e6.png)

_langパラメータ：設定なし  
ブラウザ設定・日本語
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f3b3073943ce1b015f07b7ee0ab50f0d.png)

## 関連ドキュメント
- [ローカライズ](/ja/docs/management/localize/)
- [多言語サイトを構築する](/ja/docs/tutorials/building-a-multi-language-site/)
- [副言語について](/ja/docs/reference/secondary-language/)
- [多言語サイトを構築する際に気をつけることを教えてください](/ja/docs/faq/what-should-i-take-note-of-when-building-a-multilanguage-site/)
- [主言語のコンテンツを作らずに、副言語のコンテンツだけを作ることはできますか？](/ja/docs/faq/can-i-create-content-in-the-secondary-language-only/)
