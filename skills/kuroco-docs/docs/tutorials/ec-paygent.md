---
title: Paygentと連携するには
description: EC機能を利用した際に外部の決済サービスであるPaygentと連携する方法を説明します。
---

## 概要
EC機能を利用した際に外部の決済サービスであるPaygentと連携する方法を説明します。

## Paygent設定について  
クレジットカード決済など決済サービス（Paygent）を利用する場合は[Paygentの資料請求のページ](https://sandbox.paygent.co.jp/cgi-bin/contact_a3.cgi)から申し込みを行ってください。  
注) 銀行振込やマニュアル決済など決済サービスを利用しない決済方法のみの利用であればこちらの申し込みは不要です。

申込時の注意点は下記になります。  

|項目   |内容  |
| :--- | :--- |
|ご利用（予定）のシステム|「Kuroco」と記入をお願いします。|
|検討中の決済手段|Kurocoが対応している決済手段を選択してください。Kurocoが対応している決済手段は[店舗情報設定 利用可能な決済サービス](/ja/docs/management/ec-shopmaster-edit/#利用可能な決済サービス)を参照ください。|
|オプション申込について|「決済情報差分照会」、「決済情報差分通知」のオプション申し込みが必要になります。<br/>その際、「決済情報差分通知URL」には`(管理画面URL)/direct/ec/paygent_recv/`を指定し、「接続モジュール言語」には「PHP」を指定してください。<br/>また、「決済通知ステータス」には全てチェックを入れていただけますようお願いします。<br/>オプション申込の手続き方法はPaygentにお問い合わせください。|
|月次クレジットカード決済（継続課金）の利用|月次クレジットカード決済（継続課金）を利用の場合は、「カード情報お預かり機能」、「ファイル処理機能」、「カード情報更新機能(洗替_マニュアル)」 のオプションも合わせて必要です。<br/>また、「ファイル処理機能」の「クレジットカード決済」で「オーソリ」、「売上」、「カード情報更新（洗替）」を**利用する**に設定するようにしてください。|

お申込みが完了したら[Paygent管理画面](https://portal.paygent.co.jp/n/manage-m/login.html)の情報をKurocoの店舗情報設定画面に入力することでPaygentとの連携が行えます。  
詳細は[店舗情報設定のPaygent設定例](/ja/docs/management/ec-shopmaster-edit/#paygent設定例)をご参照ください。

## 関連ドキュメント
- [店舗情報設定](/ja/docs/management/ec-shopmaster-edit/)
- [Paygentで3Dセキュアを使用する](/ja/docs/tutorials/ec-using-3d-secure-with-paygent/)
- [管理画面よりECの設定を行う](/ja/docs/tutorials/ec-management/)
- [EC決済方法別設定](/ja/docs/reference/ec-paymet-setting/)
