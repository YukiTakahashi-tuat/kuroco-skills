---
title: 2024.07.16 リリースノート
description: 2024年7月16日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2024年7月16日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### コンテンツ管理
- 画像(KurocoFilesにアップロード)に`webp`の利用を許可しました。
  - [コンテンツ定義で利用できる項目設定一覧 - 画像(KurocoFilesにアップロード)](/ja/docs/reference/list-of-extra-column-available-on-content/#画像kurocofilesにアップロード)

- WYSIWYGエディタに段落区切りの機能を追加しました。
  - [コンテンツ定義で利用できる項目設定一覧 - WYSIWYG](/ja/docs/reference/list-of-extra-column-available-on-content/#wysiwyg)

- WYSIWYGエディタのテーブル列幅をドラッグ操作で変更できるようになりました。

- マスタ(チェックボックス)の拡張項目が追加されました。
  - [コンテンツ定義で利用できる項目設定一覧 - マスタ(チェックボックス)](/ja/docs/reference/list-of-extra-column-available-on-content/#マスタチェックボックス)

- 選択項目のkey:valueの設定をドラッグアンドドロップで並び替えできるようになりました。

- 日付の項目に「投稿時間と秒も設定する」の設定が追加されました。

### メンバー管理
- メンバーの拡張項目設定をJSONファイルでエクスポート・インポートできるようになりました。
  - [拡張項目設定](/ja/docs/management/extra-information/#一括設定)

### API
- Topics::bulk_upsertのエンドポイントで`_async=true`を指定した場合でも`id_reference_allow_list`の利用ができるようになりました。

### カスタム処理
- rcms_hashのSmartyプラグインにbinaryのオプションが追加されました。
  - [Smartyプラグイン - rcms_hash](/ja/docs/reference/smarty-plugin/#rcms_hash)
- apiのSmartyプラグインがmTLS認証に対応しました。
  - [Smartyプラグイン - api](/ja/docs/reference/smarty-plugin/#api)
- 以下のトリガーが追加されました。
  - 回答データ更新前
  - 回答データ更新後

### その他
- Vueプラグインを適用するグループを指定できるようになりました。
  - [管理画面プラグインで利用可能なスロット一覧](/ja/docs/reference/management-plugin-slot/)
- グループ化されたコンテンツの子項目に対してVueプラグインを適用できるようになりました。
  - [管理画面プラグインで利用可能なスロット一覧](/ja/docs/reference/management-plugin-slot/)
- ECモジュールのPaygent連携によるクレジットカード決済が3Dセキュアに対応しました。

## 外部連携機能
### OAuth SP
- リダイレクトURIにクエリパラメータを許可しないIdPに対して、パスパラメータを利用できる設定を追加しました。  
  - [OAuth SP](/ja/docs/management/sso-oauth-sp/#customを利用した場合の追加設定項目)

## その他
- 暗号スイート（cipher suite）の無効化を実施いたしました。

- WYSIWYGエディタに利用しているCKeditor5のバージョンを41.3.1に更新しました。  
  こちらの影響で、imgタグに`style="aspect-ratio:xxx/xxx;"` `width="xxx" height="xxx"`が自動で追加されるようになりました。

## バグ修正
- 親子関係を持つマスタ項目で子項目のラベル名が同一の場合、管理画面の詳細検索で対象の値を検索できない不具合を修正しました。
- マスタ項目のセルを `Ctrl+C`、`Ctrl+V`で入力した場合に値が反映されない不具合を修正しました。
- カウンターの値を言語毎に変更できてしまう不具合を修正しました。
- バリデーションエラー時に複数選択チェックボックスの値が保持されない不具合を修正しました。
- OpenAI::chat_contents_searchのエンドポイントで、topics_group_idのパラメータ設定が効かない不具合を修正しました。
- データが空の"オブジェクト"になる項目をapi_internalで呼び出すと空の"配列"になる不具合を修正しました。
- WYSIWYGのフルスクリーンモードでスクロールができない不具合を修正しました。
- 繰り返し設定したHTMLの項目に、シングルコーテーションを入力すると、入力欄が表示されなくなる不具合を修正しました。
- ｢編集制限 - 回答｣の設定が制限有りの場合に、回答のステータスが更新できない不具合を修正しました。
- クレジットカードによる商品購入時に購入完了メールが届かない不具合を修正しました。
- 注文受付メール(管理者宛)(ec/Order_admin)のメールが送信されない不具合を修正しました。
- 「承認の反映日時」を指定して追加した関連情報項目を持つコンテンツが、Filterの :R() 関数で絞り込めない不具合を修正しました。
- マスタ項目に親子関係を設定していると、バッチ処理でのCSVダウンロードが失敗する不具合を修正しました。
- コンテンツが2000件以上登録されたコンテンツ定義でキーワードテンプレートを更新した場合に、キーワード文が更新されないコンテンツが発生する不具合を修正しました。
- WYSIWYG項目でli要素の内部にWYSIWYGテンプレートを挿入した場合、テンプレートが意図した箇所に挿入されない不具合を修正しました。
- 有料会員プランが複数ある場合、購入した有料会員プラン以外の未購入のプランに紐づけられたグループがユーザーから外れてしまう不具合を修正しました。

その他、細かな改修や内部処理の修正などは、掲載しない場合もございますのでご了承ください。  
また、バグの修正は正式版反映日を待たずに、先行して反映されている場合がございます。

## 関連ドキュメント
- [拡張項目設定](/ja/docs/management/extra-information/)
- [OAuth SP](/ja/docs/management/sso-oauth-sp/)
- [Paygentで3Dセキュアを使用する](/ja/docs/tutorials/ec-using-3d-secure-with-paygent/)
- [コンテンツ定義で利用できる項目設定一覧](/ja/docs/reference/list-of-extra-column-available-on-content/)
- [管理画面プラグインで利用可能なスロット一覧](/ja/docs/reference/management-plugin-slot/)
- [2024.04.17 リリースノート](/ja/docs/update/release-note-2024-04-17/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
