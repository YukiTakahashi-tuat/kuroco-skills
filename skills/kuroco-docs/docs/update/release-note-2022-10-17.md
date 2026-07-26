---
title: 2022.10.17 リリースノート
description: 2022年10月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。
---

2022年10月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。  

## 新機能
### コンテンツ管理
- WysiwygのInsert Mediaで挿入した外部メディアを適切なiframeタグに自動変換する機能を追加
  - [FAQ-Iframely自動変換を利用するには？](/ja/docs/faq/how-to-auto-convert-iframes/)

- コンテンツ一覧の並び順をコメント数で変更できるようになりました
  - [コンテンツ一覧の並び順を、任意の順序に変更できますか？](/ja/docs/faq/can-i-freely-modify-the-order-of-the-content-list/)

- メンバーの拡張項目で関連情報選択に利用できるパラメータを追加
  - `self_only::1`を設定すると、ログインしているユーザーが作成したコンテンツだけが取得されます。
  - `secure_off::1`を設定すると、閲覧制限を無効にしてコンテンツの取得が可能になります。

- WYSIWYGエディタのリンクでtarget="_blank"を設定できるように
  - [WYSIWYGエディタの使用方法](/ja/docs/reference/wysiwyg/)

### フォーム
- フォーム項目の並び順をarrayで出力できるようになりました
  - [FAQ-フォーム項目設定の並び順がAPIに反映しません](/ja/docs/faq/the-ordering-of-form-fields-is-not-reflected-in-the-api/)

### その他
- プレビューデプロイの機能を追加
  - [KurocoFrontへプレビューデプロイする手順](/ja/docs/tutorials/connect-to-github-with-kuroco-front/#プレビューデプロイ手順)

- 副言語が最大10言語まで設定できるように
  副言語に設定できる言語数が5言語から10言語に拡張されました。

## 管理画面のUI/UX改善
<!-- textlint-disable -->
<!-- 理由: [固有名詞の"に"をカウントされてしまうため] -->
- 「ファイル」を「ファイルマネージャー」に名称変更
- 「画像(KurocoFiles)」を「画像(KurocoFilesにアップロード)」に名称変更
- 「ファイル(KurocoFiles)」を「ファイル(KurocoFilesにアップロード)」に名称変更
- 「ファイルマネージャ」を「ファイル(ファイルマネージャーから)」に名称変更
<!-- textlint-enable -->
## バグ修正
- 承認ワークフローで承認の反映日時の時刻が未設定の場合の動作を修正しました。
- [環境設定]->[管理画面]のロゴURLが設定できない不具合を修正しました。
- コンテンツのcsvアップロードの不具合を修正しました。

## 関連ドキュメント
- [GitHubからKurocoFrontへソースをデプロイする方法](/ja/docs/tutorials/connect-to-github-with-kuroco-front/)
- [WYSIWYGエディタの使用方法](/ja/docs/reference/wysiwyg/)
- [副言語について](/ja/docs/reference/secondary-language/)
- [Iframely自動変換を利用するには？](/ja/docs/faq/how-to-auto-convert-iframes/)
- [2023.01.17 リリースノート](/ja/docs/update/release-note-2023-01-17/)
- [Kuroco リリースロードマップ](/ja/docs/update/kuroco-roadmap/)
