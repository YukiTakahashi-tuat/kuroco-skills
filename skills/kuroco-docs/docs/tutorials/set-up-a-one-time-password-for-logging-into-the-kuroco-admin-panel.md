---
title: Kuroco管理画面にワンタイムパスワードを利用した2要素認証を設定する
description: Kuroco管理画面へのログインに、ワンタイムパスワードを利用した2要素認証の設定が可能です。ワンタイムパスワードの発行にはGoogle Authenticatorを利用します。
---

## 概要
Kuroco管理画面へのログインに、ワンタイムパスワードを利用した2要素認証の設定が可能です。
ワンタイムパスワードの発行にはGoogle Authenticatorを利用します。

### 学べること
以下の手順でワンタイムパスワードを利用した2要素認証を設定します。
- [ワンタイムパスワードの利用設定をする](#ワンタイムパスワードの利用設定をする)
- [ワンタイムパスワードを登録する](#ワンタイムパスワードを登録する)
- [ワンタイムパスワードを利用必須にする](#ワンタイムパスワードを利用必須にする)
- [ワンタイムパスワードの解除方法](#ワンタイムパスワードの解除方法)

## ワンタイムパスワードの設定方法
ワンタイムパスワードは[環境設定]->[サイト管理]で利用の設定ができますが、
[必須]に設定した場合、ワンタイムパスワードの登録がない既存ユーザーはワンタイムパスワードを登録するまで管理画面にログインできなくなります。  

そこで本チュートリアルでは、一度ワンタイムパスワードの利用を[任意]に設定し、ユーザーそれぞれがワンタイムパスワードの登録を完了した後に[必須]の設定をする流れを紹介します。    

### ワンタイムパスワードの利用設定をする
[環境設定]->[サイト管理]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/11e6419772c2d6258df0e6e98f227e01.png)

ログインの項目のワンタイムパスワードを[利用する]に設定します。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/782b5eb20e42fc14840edf327cce67da.png)

### ワンタイムパスワードを登録する
ワンタイムパスワードは管理画面のメンバー設定から登録が可能です。
[メンバー管理]->[メンバー]から自身のメンバー情報に遷移するか、管理画面右上のアイコンから自身のメンバー情報に遷移します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c6a612079b1f9b09d4fde7f7716c73f6.png)

ID情報タブからワンタイムパスワードの[設定する]をクリックします。
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2d7a5b20595ef61281e73dda3e6ec486.png)

ワンタイムパスワードの設定画面が開くので、[登録する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/74c042c775907c2278de2f102c9eafe5.png)

Google Authenticatorのアプリを開き、QRコードを読み込み、6桁の認証コードを入力します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d5cff2ee8efceb36ef73380c48370d52.png)

ワンタイムパスワードの登録が完了し、メンバー情報に戻ったら設定は完了です。

次回ログインから、ID(もしくはメールアドレス)とパスワードの入力後、
ワンタイムパスワードの入力が必要になります。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/118209f16f28243120ae12efe3cf8e17.png)

### ワンタイムパスワードを利用必須にする
最後に[環境設定]->[サイト管理]からワンタイムパスワードの設定を[必須]に変更します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/783a9cdcda75a2f8474946da02a733d4.png)

ワンタイムパスワードを登録していない既存ユーザーはワンタイムパスワードを登録するまで管理画面にログインできなくなり、ログイン時にはワンタイムパスワードの登録画面が表示されます。  
また、新規ユーザーは初回ログイン時にワンタイムパスワードの登録画面が表示されます。


:::tip
複数の二要素認証が必須に設定されている場合、必須設定された二要素認証のいずれかが必要となり、ユーザーは任意の認証方式を登録・利用できます。
:::

以上で、ワンタイムパスワードを利用した2要素認証の設定は完了です。

## ワンタイムパスワードの解除方法
Google Authenticatorをインストールした端末を紛失した場合など、ワンタイムパスワードの解除をしたい場合、対象のユーザーでは解除できません。  
サイトの管理者に連絡をして、管理者が管理画面のメンバー情報からワンタイムパスワードを解除してください。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7987f4483c0d832b82cc2bfdeee01fb0.png)

## 関連ドキュメント
- [サイト管理](/ja/docs/management/site-settings/)
- [メンバー](/ja/docs/management/member/)
- [Kuroco管理画面でPasskeyを使用した二要素認証の設定方法](/ja/docs/tutorials/set-up-passkey-for-logging-into-the-kuroco-admin-panel/)
- [ログイン画面に2段階認証を実装する](/ja/docs/tutorials/implementing-two-step-verification-on-login-form/)
