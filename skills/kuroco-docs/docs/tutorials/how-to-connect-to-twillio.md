---
title: Twilioと連携してSMSを送信する
description: このページでは、KurocoとTwilioを連携し、KurocoからSMSを送信する方法を説明します。KurocoからのSMS送信は"090","080","070","060"から始まる日本国内の電話番号に対応しています。
---

このページでは、KurocoとTwilioを連携し、KurocoからSMSを送信する方法を説明します。  
KurocoからのSMS送信は"090","080","070","060"から始まる日本国内の電話番号に対応しています。  

## Twilioと連携する
### 1. Twilioのアカウントを登録する 
Twilio のアカウントを登録してください。  
Twilio のサイトにアクセスします。

https://www.twilio.com/ja/

![Image from Gyazo](https://t.gyazo.com/teams/diverta/9b6cbd91c47c4a731ae763ad35b32275.jpg)

右上の「無料サインアップ」をクリックしてください。

必要項目を入力し、[I accept the Twilio Terms of Servece...] にチェックを入れて[無料トライアルを始めましょう] という赤いボタンをクリックしてください。途中ロボットではないことを証明するためのダイアログが表示されます。指示された内容を入力して先に進んでください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ccc11274266fd1fb2cf99db13f216944.jpg)

以下のような画面が表示され、確認用のメールが送信されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/bc9863b2bb0b043b04ae885ee323a09f.png)

メーラを確認してTwilioから送信されたメールを開き、メール本文内にある[Verify Your Email] と書かれている赤いボタンをクリックしてください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/560178df3573542706389b6f02117114.jpg)

これでユーザー登録が完了しました。

### 2. 二要素認証を設定する 

続いて、二要素認証を設定します。以下のURLからTwilioのコンソール画面にログインしてください。  
https://www.twilio.com/login  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/19661a5552587b379758e034ec9fc246.png)

二要素認証の設定をするため、携帯端末の電話番号を入力してください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e632843bc2191c1aa3e0773ce60d6aa7.png)

携帯端末に送信されたSMSを確認し、確認コードを入力してください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/208a5c655def7f24654bf30d93de2f6e.png)

以下のように復旧コードが表示されますので控えてください。携帯端末を紛失した際などに利用します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4ee783714f98b8a06f344da980a41c76.png)

本人認証のためもう一度電話番号を入力します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f8057beadfc2ed40f88f612b368c0106.png)

以上で二要素認証の設定は終わりです。  
ここでTwilioからのアンケートがあります。Twilio製品を使ってあなたが構築しようとしているサービスなどについて回答してください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/5b4b9b648bb56b819259f4fce24afa24.png)

### 3. 送信元となる電話番号を取得する  
Twilio製品を使い始めるまでの手順が表示されています。[Get a Twilio phone number]という青いボタンをクリックするとUSAまたはカナダの電話番号が1つ取得されます。この番号はTwilioを使ってSMSを送信する際の送信元電話番号として使用されます。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/784b92cddc4b46343f95f9783513b219.jpg)

### 4. 支払い手続きする
次にヘッダー部分の「Upgrade」をクリックして、支払い手続きを行なってください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/8961a3822bbcb7f046ae5bd3d3ae42e4.png)

### 5. システム連携情報を取得する
ヘッダー部分の「My first Twilio account」と書かれている部分をクリックするとコンソールトップページに遷移します。ここでAccount Infoと書かれている部分から以下の値をコピーして控えて下さい。

- Account SID
- Auth Token
- My Twilio Phone number

![Image from Gyazo](https://t.gyazo.com/teams/diverta/fdf41fbef7aaf6fd97b2bfad2b40c52f.png)

### 6. Kurocoの管理画面に設定する 
次にKuroco管理画面へ移動し、[チャネル] -> [メッセージング] -> [テキスト メッセージ(SMS)]に遷移します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/a045602f9263d0d3684fbe5138e7a6fd.png)

[テキスト メッセージ(SMS)]欄のチェックボックスにチェックを入れ、先ほど控えたAccount SID、Auth Token、My Twilio Phone numberを入力して[更新する]をクリックください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d72f80200fe2a30ed372168c5043b0dd.png)

以上で設定は完了しました。

## 連携したSMSの利用方法

KurocoからSMSを送信するには、カスタム処理にSMS送信プログラムを記述する必要があります。本来はバッチ処理や特定の[Post-process](https://kuroco.app/ja/docs/reference/pre-processing/)など何らかのタイミングをトリガーとし、カスタム処理を呼び出して利用します。  
ここではテスト用のカスタム処理を実装して手動で実行してみることにします。

### 1. カスタム処理を追加する

管理画面サイドバーから「カスタム処理」をクリックし、カスタム処理一覧画面の[+追加]ボタンをクリックしてください。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/753a5cf197018ae987d86180bb1105ac.png)

ここでは以下のように設定して[+追加する]ボタンをクリックしてください。

|項目  |値  |
| :--- | :--- |
|タイトル|任意の名称を入力する。(本チュートリアルでは`SMS送信テスト`)|
|カテゴリ|カスタム処理の種類を選択する(本チュートリアルでは`未分類`)|
|識別子|本カスタム処理を他からコールする時に利用する識別子を入力する。(本チュートリアルでは`sms_test`)|


![Image from Gyazo](https://t.gyazo.com/teams/diverta/a015ad4587ed0b591ae7fc1e5c557cdb.png)

以下のようにカスタム処理を実装して「テストする」ボタンをクリックしてください。(携帯電話番号)と書かれている部分は090xxxxxxxxなど、送信先の電話番号をハイフンなしで記載してください。

:::caution
KurocoからのSMS送信は"090","080","070","060"から始まる日本国内の電話番号に制限されています。  
:::

```php
{sendmail 
    var=result 
    to="(携帯電話番号)@twilio.r-cms.jp" 
    subject="Test" 
    contents="Kurocoから送信しています。"}
```
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f57a0ab6b52fe953b2c6c90783896003.png)

:::caution
トライアル期間中のTwilioからは任意の電話番号にSMSを送信できません。トライアル期間中にSMSの送信テストをする場合は「Verified Caller IDs」に送信先電話番号を登録する必要があります。
:::

端末に以下のようにメッセージが届けばテスト成功です。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f9857e6ee5d51d6c9fdc4a8e5d99f0e4.png)

以上でKurocoとTwilioを連携しSMSを送信できるようになります。

## 関連ドキュメント
- [テキスト メッセージ(SMS)](/ja/docs/management/twilio/)
- [カスタム処理](/ja/docs/management/function/)
- [ログイン画面に2段階認証を実装する](/ja/docs/tutorials/implementing-two-step-verification-on-login-form/)
- [会員登録画面に2段階認証を実装する](/ja/docs/tutorials/implementing-two-step-verification-on-registration-form/)
