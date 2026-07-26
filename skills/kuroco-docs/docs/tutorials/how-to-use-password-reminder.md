---
title: パスワードリマインダー/パスワードリセットを設定する
category: API
weight: 1
---

会員登録サイトでは、ユーザーが登録したパスワードを忘れた際、パスワードを再発行するためのリマインダー機能が必要になります。  
メールに記載されたパスワード変更ページ用URLからユーザー自身が変更できます。また、ユーザー自身でパスワード情報を変更する機能も必要になります。

本チュートリアルでは、パスワードリマインダーとパスワードリセットを実行するエンドポイントを作成する方法を記載します。  

## パスワードリマインダーの設定
ユーザーがパスワードを忘れてしまった際に、パスワード再発行をするためのリマインダーメールを送信できます。

### 1. パスワードリマインダー用のエンドポイントを作成する
パスワードリマインダー用のエンドポイントを作成します。
[API]より対象のAPIを選択し、API管理画面より [新しいエンドポイントの追加] をクリックます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e3575edd6842b897a0891f2e915d44ae.png)  

今回は下記設定にてエンドポイントを作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/565e1cc6858e00451d26ca962e2ffd61.png)

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| パス | repass |             |
|  | 有効/無効 | 有効 |
| モデル | カテゴリー | 認証 |
|  | モデル | Login |
|  | オペレーション | reminder |
| password_reset_page_url | /repass |  |

設定後、[追加する]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f06404de41248b0aaf971f11565b95e1.png)

### 2. パスワードリマインダーメール送信する
次に、作成したエンドポイントの実装内容をSwagger UIを利用して確認します。  
API画面より、[Swagger UI]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/acbad196996fa49f8cb397ee57043779.png)

Swagger UI画面が表示されるので、先ほど作成したエンドポイントをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d62ec56f7f80af1e9195e3ca29d788aa.png)

[Try it out]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/2ba216b7de303e59ba77fc7a8d2f5571.png)

テキストエリアのメールアドレスに、サイトに登録されているユーザーのメールアドレスを記入し、[Execute]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1464d538679778e8bd0fa7152fdc1732.png)

レスポンスコード:200でデータがレスポンスされることを確認できました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7e4d0eb85c6f864ffc116aa2593583ac.png)

メールも送信されていることが確認できます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/b07b1b76adf93e66f772e9f5ba1710a9.png)

パスワード再設定時に利用するので、パスワード設定画面の「?token=」以降の文字と、仮パスワードはコピーしておいてください。

なお、ユーザー登録されていないメールアドレスを記入すると、エラーが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/7dab5d28d96c82cd2970ba6546b6f7a7.png)

### 3. パスワード再設定を行う  
次に、メールで送られてきた内容をもとにパスワード再設定します。
同じSwagger UI画面の「Request body」を下記のように修正します。

```
{
    "token": "*****",
    "temp_pwd": "*****",
    "login_pwd": "*****"
}
```

| 項目 | 値           | 
| :------- | :------------- |
| token | メールに記載されているtoken<br />(「?token=」以降の文字) |
| temp_pwd | メールに記載されている仮パスワード |
| login_pwd | 新パスワード |

記載したら[Execute]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/fa65855f7a1ea1ca7ae006d7fdc5cd2f.png)

レスポンスコード:200でデータがレスポンスされることを確認できました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/af7bae6c389007412a264c0333002a06.png)

以上でパスワードリマインダーの設定と、Swagger UIでの確認、パスワード再設定方法を完了します。

## パスワードリセットの設定
ユーザーにてパスワード再設定をする際に利用します。

### 1. パスワードリセット用のエンドポイントを作成する
パスワードリセット用のエンドポイントを作成します。
[API]より対象のAPIを選択し、API管理画面より [新しいエンドポイントの追加] をクリックます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/e3575edd6842b897a0891f2e915d44ae.png)

今回は下記設定にてエンドポイントを作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/62d05754844045eb715300048cdb3dc7.png)

| 設定項目 | 設定           |             |
| :------- | :------------- | :---------- |
| パス | password_reset |             |
|  | 有効/無効 | 有効 |
| モデル | カテゴリー | 認証 |
|  | モデル | Login |
|  | オペレーション | reset_password |

設定後、[追加する]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ad15d4972392d881404908019c296dcc.png)

### 2. パスワードリセットを行う
次に、作成したエンドポイントを利用してパスワードリセットを実行します。今回はSwagger UIを利用して確認します。  
API画面より、[Swagger UI]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/acbad196996fa49f8cb397ee57043779.png)

Swagger UI画面が表示されるので、先ほど作成したエンドポイントをクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/06d7c30173c98dd172f121698d7638b1.png)

[Try it out]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/36389f644e6e00ef3a8ee4b0a85bf97b.png)

テキストエリアに下記記入します。

| 項目 | 値           | 
| :------- | :------------- |
| login_id | ユーザーのメールアドレス |
| current_password | 現在のパスワード |
| new_password | 新しいパスワード |

記入したら、[Execute]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/afac4aa4f1b1c11347f3fa0db92d0ff8.png)

レスポンスコード:200でデータがレスポンスされることを確認できました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/4ef4ed11be3b7c4b51f7c34184469ef2.png)

なお、ユーザー登録されていないメールアドレスを記入すると、エラーが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/57169d719b97a84526d0a16c757e5387.png)

以上でパスワードリセットの設定と、Swagger UIでの確認方法を完了します。

## 関連ドキュメント
- [エンドポイントの設定方法](/ja/docs/tutorials/configure-endpoint/)
- [reCAPTCHAを利用したパスワードリマインダーを作成する](/ja/docs/tutorials/using-recaptcha-for-password-reminders/)
- [Swagger UIを利用して、APIのセキュリティを確認する](/ja/docs/tutorials/how-to-use-swagger-ui/)
- [メッセージひな形](/ja/docs/management/email-template/)
