---
title: デフォルトのバッチ処理 一覧
category: batch
---

Kurocoでは以下のバッチ処理がデフォルトで用意されています。バッチ処理が実行されると従量課金のコンピューティングが課金されます。  
実行内容をまとめておりますので従量課金のマネジメントの参考にしてください。  

:::info
実行前のバッチや定期実行のバッチは、[バッチ処理](/ja/docs/management/batch/)画面で確認できます。
:::

## EC
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|ec_process_download|ダウンロード商品の注文があれば、15分毎|ダウンロード商品の売上処理を行い、該当商品のダウンロードに必要な一連の処理を行います。|
|ec_auto_sale_regular|定期購読商品の注文があれば、15分毎|定期購読商品の売上処理を行います。|
|ec_order_expire_cancel|毎日午前3時|支払い期限切れの注文のキャンセルを行います。|
|ec_regular_delivery_download|定期購入ダウンロード商品の注文があれば、毎日午前2時|定期購入ダウンロード商品の売上処理を行います。|
|ec_fix_point|EC > ポイント設定表示後、確定出来る仮ポイントがあれば、毎日午前1時|仮ポイントを確定状態にする。|
|ec_expire_point|EC > ポイント設定表示後、ポイント期限切れのポイントがあれば、毎日午前1時|ポイントを期限切れにする。|

## API
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|cache_update|[APIのメニューリスト](/ja/docs/management/api-list/#メニューリスト)表示後、毎日午前5時<br/>それ以外にもAPIの設定変更時、API設定のキャッシュクリアするボタン押下時<br/> ![Image from Gyazo](https://t.gyazo.com/teams/diverta/f78dcd8665ec2a1c2550e0342d5af836.jpg)にも即時実行されます|API設定キャッシュのクリアを行います。|
|api_exec|APIが非同期でリクエストされた時(非同期呼び出しが許可されているAPIでのみ可能です)<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/5348bee079d6260c03a1ad0479a16a2b.png)|指定されたバッチ処理を実行します。|

## コンテンツ
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|topics_cleanup_update_history|[コンテンツ定義編集](/ja/docs/management/content-structure-topics-group/#項目説明-1)の、更新履歴を残さないチェックボックスが有効して更新された時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/2012588e08dcce0b381a15b294eecb31.jpg)|コンテンツの更新履歴削除を行います。|
|topics_bulk_postprocess|コンテンツ一括アップロード処理後|コンテンツ一括アップロード処理後に必要な処理を行います。(関連タグ数の再計算など)|
|sync_counter|APIでカウンターをインクリメントした時|カウンター項目の値をコンテンツテーブルに同期する処理を行います。|
|topics_group_settings_postupdate|コンテンツ定義編集更新後|コンテンツ定義編集更新後に必要な処理を行います。(DBのindex再構築など)|
|topics_upload|[コンテンツアップロード](/ja/docs/management/content-structure-topics-csv/#項目説明)の [バッチ処理で実行する]押下時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/88854fc7b28c35696f067d2a05fcaf29.jpg)|コンテンツのアップロードを行います。[バッチ処理で実行する]を選択すると動作します。|
|topics_download|[コンテンツダウンロード](/ja/docs/management/content-structure-topics-csv/#項目説明-1)の[バッチ処理で実行する]押下時及び[バッチ処理でファイルダウンロード実行する]押下時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/23d07398f7ac1f10aba6f7224193bfbf.png)|コンテンツのダウンロードを行います。[バッチ処理で実行]を選択すると動作します。|
|topics_keyword|「キーワード検索にテンプレートを利用する」または「ベクトルデータに変換する」にチェックが入っている場合、1時間毎|キーワードテンプレート / キーワードテンプレート(OpenAI)の内容を元にキーワード検索用のデータを更新する。<br/>OpenAI用キーワード検索を利用する場合には合わせて`ai_embeddings`バッチも即時実行する。|

## マイページ
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|vaddy|[VAddy](/ja/docs/management/vaddy/)の設定を[更新する]ボタンで保存後、毎日午前3時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/8afefb172ab3e40a272cb84fc0243c95.jpg)|外部API vaddyを使用して脆弱性診断を行います。<br/>参考：[VAddyと連携してAPIエンドポイントに対する自動診断を設定する。](/ja/docs/tutorials/integrating-with-vaddy/)|

## メンバー
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|member_provisional_upload|[仮メンバーアップロード](/ja/docs/management/pre-members-upload/)の[バッチ処理で実行する]押下時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/3cff06fa9b3305c911951d94a3529806.jpg)|仮メンバー一括アップロードを行います。　|
|member_lump|[メンバーアップロード](/ja/docs/management/member-upload/)の[バッチ処理で実行する]押下時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/115bd9cbc4f22a26f82e1f47e7341fe3.jpg)|メンバーのアップロードを行います。[バッチ処理で実行]を選択すると動作します。|
|loginid_remainder_to_user|[メンバー編集](/ja/docs/management/member/#項目説明-1)の、ログイン許可の有効期限が30日前になった時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/f9e24d916865dfe837ff60669bd8ee31.jpg)| ユーザーのログインID有効期限が1ヶ月前なるとメールで通知を行います。|

## 配信
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|magazine_sendmail_bat|[配信メッセージ編集](/ja/docs/management/notification-message-editor/#配信-メッセージ作成)の、送信設定日時を指定時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/2dfb81a9502df2e8abd7c486654ab133.jpg)|Email編集で送信日時を指定して、送信待ちにすると、その時間でバッチ処理が設定されます。|

## フォーム
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|inquiry_bn_download|フォームの[回答ダウンロード](/ja/docs/management/inquiry-answer/#ダウンロード)で、[CSVのダウンロードリンクを生成する]押下時 [ファイルのダウンロードリンクを生成する]押下時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/6040351af90c10106d01b05b8b6c2fde.png)|回答データのダウンロードリンク生成を行います。|

## バッチ処理
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|openflgSetting|[コンテンツ編集の公開設定](/ja/docs/management/content-structure-topics/#公開設定)で、コンテンツ公開設定日時を指定時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/e7ea5c57088b6104fcec3bfbd8ad4283.png)|公開日時をもとに、コンテンツの公開非公開設定を行います。コンテンツの公開日時を指定すると、その日時でバッチ処理が設定されます。|

## 承認ワークフロー
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|scheduled_publish|[コンテンツ編集](/ja/docs/management/content-structure-topics/#編集方法)の、承認フロー公開設定日時を指定時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/3e3a1e4e914b26224875277c2a0f78e2.png)|時限設定された承認待ちデータを承認済みにします。|
|approval_alert|[承認ワークフロー基本設定](/ja/docs/management/workflow/#項目説明-1)でメール通知を通知するに設定し、設定したアラート期限日数を過ぎた時<br/>![Image from Gyazo](https://t.gyazo.com/teams/diverta/f041415adffe9a7fdb4e0f30fa48d87e.png)|承認待ちデータがある場合、承認者に承認依頼通知メールを送信します。|

## 外部システム連携
|タイトル|実行タイミング|実行内容|
| :--- | :--- |:--- |
|ai_embeddings|OpenAIの連携設定をした際、1時間毎|各コンテンツのOpenAI向けVectorデータの更新|

## 関連ドキュメント
- [バッチ処理](/ja/docs/management/batch/)
- [バッチテンプレート](/ja/docs/management/batch-template/)
- [バッチログ](/ja/docs/management/batch-log-list/)
- [Kurocoのバッチ処理を利用する](/ja/docs/tutorials/how-to-use-batch/)
- [バッチ処理の実行を指定の日時や週次に設定できますか？](/ja/docs/faq/can-i-schedule-batch-processing-at-specific-dates-or-weekly/)
- [バッチ処理が起動しているか確認することはできますか？](/ja/docs/faq/is-it-possible-to-check-if-a-batch-process-is-running/)
