---
title: KurocoFrontについて
description: KurocoFrontは、CDNを利用した静的コンテンツホスティングサービスです。独自ドメイン、TLS証明書やBasic認証、IPアドレス制限までを無料で利用することが出来ます。
---

KurocoFrontは、CDNを利用した静的コンテンツホスティングサービスです。独自ドメイン、TLS証明書やBasic認証、IPアドレス制限までを無料で利用することが出来ます。
KurocoFrontに関するドキュメントは以下になります。順次、ドキュメントは追加予定です。

## 仕様について
- GitHub ActionsからDeployされるとGitHubのコミットハッシュ毎にファイルを静的に保持しています。  
- CDNに365日(31536000秒)の有効期限でキャッシュされます。利用するコミットハッシュが変わるとキャッシュは全てクリアされます。  
- URLに付与されているクエリーストリングはキャッシュのキーとして利用されません。  
- ファイルの拡張子がgif png jpg jpeg webpの場合には、画像が動的に変換・最適化されます。
- Trailing Slash(URL の最後につける「/」（スラッシュ）を自動的に付与する動作)が常に有効になっています。  


## チュートリアル
- [KurocoFrontで独自ドメインを利用する手順](/ja/docs/tutorials/using-a-custom-domain-name-on-kurocofront/)
- [GitHubからKurocoFrontへソースをデプロイする設定](/ja/docs/tutorials/connect-to-github-with-kuroco-front/)

## 関連ドキュメント
- [kuroco_front.jsonとは何ですか？](/ja/docs/faq/what-is-kuroco_front_json/)
- [KurocoFrontでどのハッシュが利用されているかの確認方法を教えてください](/ja/docs/faq/how-do-i-verify-the-hash-responses-used-by-kurocofront/)
- [画像の動的変換について](/ja/docs/reference/api-convert-image/)
- [KurocoFrontをProxy Serverを通して別のサーバーから使うにはどのようにすればよいですか？](/ja/docs/faq/can-i-access-kurocofront-through-a-proxy-server/)
- [KurocoFrontにファイルが反映されないのですが、何をチェックすればよいですか？](/ja/docs/faq/what-should-I-do-if-file-updates-are-not-reflected-in-kurocofront/)
