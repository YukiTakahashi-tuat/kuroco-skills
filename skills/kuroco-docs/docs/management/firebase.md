---
title: Firebase
category: アカウント設定
weight: 78
---

Firebaseへの接続/連携を設定できます。

## Firebaseの確認方法
[外部システム連携] -> [Firebase]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/10f42aa7a0a8b2833a5438d9841197a3.png)

## Firebaseの項目説明
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6831c5a149829ac34dce8be33eb9b2a8.png)

### Firebase
|項目   |説明  |
| :--- | :--- |
|秘密鍵|Firebaseの管理画面で取得した秘密鍵をセットします。|
|Firebase構成|Firebaseの管理画面で取得したFirebaseConfigを貼り付けます。|
|接続する|[接続する]ボタンをクリックするとFirebaseと接続します。|

### 連携機能
|項目   |説明  |
| :--- | :--- |
|Activity|現在、こちらの機能は利用出来ません。|
|Storage|[有効]にチェックを入れるとFirebaseのストレージを有効にします。<br/>CORSオリジン追加にドメインを入力すると、入力したドメインからGCS上のファイルが表示・取得出来るようになります。|
|更新する|[更新する]をクリックすると設定を反映します。|

## 関連ドキュメント
- [Firebaseと連携して、Storageにファイルを保存する](/ja/docs/tutorials/firebase/)
- [定期的に外部サイトのキャプチャをPDF化する](/ja/docs/tutorials/how-to-use-generate-pdf/)
- [バッチ処理を利用し、PDFの1ページ目をサムネイル画像にする](/ja/docs/tutorials/how-to-make-thumb-from-pdf/)