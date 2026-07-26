---
title: ファイルマネージャーで利用できるファイルの種類
descriptin: 静的ファイル全般をご利用になれます。[画像最適化機能]も有効になっておりますので、画像ファイルではそちらもご活用ください
category: system
---

## 利用できるファイルについて
静的ファイル全般をご利用になれます。[画像最適化機能](/ja/docs/reference/api-convert-image/)  も有効になっておりますので、画像ファイルではそちらもご活用ください。  


拡張子としては、以下が許可されています。
- jpg
- jpeg
- gif
- css
- js
- html
- htm
- mp3
- mp4
- m4a
- m4b
- xml
- json
- docx
- xlsx
- xlsm
- xltx
- pptx
- 7z
- aiff
- asf
- asx
- avi
- bmp
- csv
- doc
- fla
- flv
- gz
- gzip
- jpeg
- mid
- mov
- m4a
- mpc
- mpeg
- mpg
- ods
- odt
- pdf
- png
- ppt
- pxd
- qt
- ram
- rar
- rm
- rmi
- rmvb
- rtf
- sdc
- sitd
- swf
- sxc
- sxw
- tar
- tgz
- tif
- tiff
- txt
- vsd
- wav
- wma
- wmv
- xls
- zip
- ico
- lzh
- htc
- dxf
- 3g2
- 3gp
- m4v
- dwg
- btb
- bml
- clt
- mng
- ecm
- ai
- ttf
- svg
- eot
- woff
- otf
- epub
- psd
- cur
- xap
- x-font-ttf
- obj
- stl
- plist
- ipa
- webm
- map
- rdf
- ogg
- woff2
- msi
- m3u8
- ts
- bcmap
- properties
- dotx
- xltm
- conf
- mobileconfig
- apk
- log
- webp
- oam
- wasm
- heic
- heif
- meclib

お手持ちのファイル形式が上記になく、利用できるかの確認をご希望の際には[サポート事務局](https://kuroco.zendesk.com/)までお問い合わせください。


## 制限事項
- php/cgi/perl などサーバーサイド側でのプログラムは動作しません。SSIや.htaccessなども利用できません。
- `.`(ドット)から始まる隠しファイルはアップロードできません。

## 補足
### 80MB以上のファイルをアップロードしたい場合
Amazon S3/Google Cloud Storageと連動する仕組みがありますので、80MB以上の大きさのファイル（※5GBまで）をアップロードされる場合は、そちらの利用もご検討ください。  
Google Cloud Storageの設定は[Firebase](/ja/docs/management/firebase/)をご確認ください。

## 関連ドキュメント
- [ファイルマネージャー](/ja/docs/management/file-manager/)
- [画像の動的変換について](/ja/docs/reference/api-convert-image/)
- [Amazon S3](/ja/docs/management/amazon-s3/)
- [Firebase](/ja/docs/management/firebase/)
- [コンテンツ投稿時にアップロードできるファイルの最大容量を教えてください。](/ja/docs/faq/what-is-the-maximum-size-of-files-that-can-be-uploaded/)
