---
title: ログイン画面を構築する
description: Kurocoを利用したNuxt.jsプロジェクトで、ログイン画面の作成方法を紹介します。今回は例として、下記流れにてログインユーザーのみコンテンツ一覧ページが閲覧できる処理を実装します。
---

Kurocoを利用したNuxt.jsプロジェクトで、ログイン画面の作成方法を紹介します。  
今回は例として、下記流れにてログインユーザーのみコンテンツ一覧ページが閲覧できる処理を実装します。

- API・エンドポイントの作成
- ログインフォーム実装
- ログイン処理実装(APIセキュリティ毎)

:::info
本チュートリアルでは以下のバージョンでコードを書いています。  
Nuxt3: v3.8.0
:::

## 前提条件
### Nuxt.jsプロジェクトの作成について
このページはKurocoとNuxt.jsでのプロジェクトが構築済みであり、コンテンツ一覧のページが作成されていることを前提としています。 まだ構築していない場合は、下記のチュートリアルを参照してください。  
[Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)  
[KurocoとNuxt.jsで、コンテンツ一覧ページを作成する](/ja/docs/tutorials/integrate-kuroco-with-nuxt/)

### APIセキュリティについて
Kurocoでは、APIのセキュリティ方法がいくつか用意されています。  

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/5d2188e3c2ea2c2b34b726e9fab91406.png)
セキュリティ「無し」を選択されている場合には、ログインの必要無くAPIからデータを取得できますが、
何らかのセキュリティを設定している場合、利用者にはフロントエンドのログインフォームから認証/認可をしていただく必要があります。

今回は、代表的なログイン方式として、以下の２つのパターンを例にしてフロントエンドのログインフォームを構築します。
- Cookie
- 動的アクセストークン

:::info
セキュリティの種類については、[管理画面マニュアル -> API Security](/ja/docs/management/api-security/)を参照してください。
:::

:::info
セキュリティの種類の詳細な確認方法は、[Swagger UIを利用して、APIのセキュリティを確認する](/ja/docs/tutorials/how-to-use-swagger-ui/)をご確認ください。
:::

### 推奨ブラウザについて
本チュートリアルは、動作確認のためGoogle Chromeの開発者ツールを利用しています。
そのため、ブラウザはGoogle Chromeを推奨いたします。

## APIの設定
ログイン用のAPIを設定します。

### APIの作成
まずはAPIを新規で作成します。  
Kuroco管理画面のAPIより「追加」をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/417993d1fc8a3357e8a3a24cece6c836.png)

API作成画面が表示されるので、下記入力し「追加する」をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8689b06228161c57065ce8e3255a41e6.png)

|項目|設定内容|
| :--- | :--- |
|タイトル|login|
|版|1.0|
|ディスクリプション|login用のAPI|

APIが作成されました。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/169c75140c1f30b80fd053292cd27140.png)

### エンドポイントの作成
次にエンドポイントを作成します。今回は下記エンドポイントを作成します。

- loginエンドポイント
- profileエンドポイント
- logoutエンドポイント
- tokenエンドポイント（APIセキュリティが動的アクセストークンの場合のみ）

「新しいエンドポイントの追加」をクリックし、それぞれ作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/1e20df3e56291487f859a3cbd905b261.png)

#### loginエンドポイントの作成
loginエンドポイントを下記設定にて作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/b7fd232391acf1d8ec8c611cf715097c.png)

|項目|設定内容|
| :--- | :--- |
|パス|login|
|カテゴリー|認証|
|モデル|login v1|
|オペレーション|login_challenge|

設定完了後、「追加する」をクリックしloginエンドポイント完成です。

#### profileエンドポイントの作成
profileエンドポイントを下記設定にて作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/15300b156fe0986773788745876a37cb.jpg)

|項目|設定内容|
| :--- | :--- |
|パス|profile|
|カテゴリー|認証|
|モデル|login v1|
|オペレーション|profile|
|APIリクエスト制限|GroupAuth：所属しているグループ<br/>ログインを許可するグループを選択してください。|
|基本設定：basic_info|<ul><li>email</li><li>name1</li><li>name2</li></ul>|

設定完了後、「追加する」をクリックしエンドポイント完成です。

profileエンドポイントは、アクセスしているユーザーの情報を(簡易的に)返却するものです。  
GroupAuthでの認証を設定しているため、ログイン済みで無い場合は情報を返さずにエラーとなります。

今回の場合は、email,name1,name2を値を返すように設定しており、簡易的なユーザー情報を取得するほかに、ログイン状態のリストアをする際、操作しているユーザーが本当にログイン済みであるのかを検証するためにリクエストします。

#### logoutエンドポイントの作成
logoutエンドポイントを下記設定にて作成します。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8253679d4e181188b92329265a3a14e7.png)

|項目|設定内容|
| :--- | :--- |
|パス|logout|
|カテゴリー|認証|
|モデル|login v1|
|オペレーション|logout|
|APIリクエスト制限|None|

設定完了後、「追加する」をクリックしエンドポイント完成です。

#### tokenエンドポイントの作成
tokenエンドポイントを下記設定にて作成します。

:::tip
tokenエンドポイントは、APIセキュリティが動的アクセストークンの場合のみ必要になります。
APIセキュリティがCookieの場合、作成する必要はありません。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/14c7ee1c0f3363ac78618c9227b1c273.png)

|項目|設定内容|
| :--- | :--- |
|パス|token|
|カテゴリー|認証|
|モデル|login v1|
|オペレーション|token|
|APIリクエスト制限|None|

設定完了後、「追加する」をクリックしエンドポイント完成です。

### CORSの設定
次にCORSの設定をします。[CORSを設定する] をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6e4f4ff71679c45b81ecb2d54b79999d.png)

CORS_ALLOW_ORIGINSの [Add Origin] をクリックし、下記を追加します。

- `http://localhost:3000/`
- フロントエンドドメイン

CORS_ALLOW_METHODSの [Add Method] をクリックし、下記を追加します。

- GET  
- POST
- OPTIONS

CORS_ALLOW_CREDENTIALSの[Allow Credentials]にチェックが入っていることを確認します。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6fab130c21608aa66875a721a0c13cd5.png)

問題なければ [保存する] をクリックします。  
以上で、APIの設定が完了です。

## ログインフォーム実装
次に、フロントエンドにログインフォームを作成します。

### ダミーのログインフォーム実装

まずはAPIとの連携は省いた状態でログイン画面用コンポーネントの作成し、ダミーでのログイン連携処理を実装していきます。  
また、お知らせ一覧画面ではログイン済みかどうかのフラグを参照し、ログイン済みでなければログイン画面に画面遷移するように変更します。

まず、ログイン画面用コンポーネントを作成します。
`pages/login/index.vue` ファイルを新規作成し、以下を記載してください。

```markup [pages/login/index.vue]
<template>
  <form @submit.prevent="login">
    <input v-model="email" name="email" type="email" placeholder="email" />
    <input
      v-model="password"
      name="password"
      type="password"
      placeholder="password" />
    <button type="submit">Login</button>
  </form>
</template>

<script setup>
  const config = useRuntimeConfig();

  const email = ref('');
  const password = ref('');

  function login() {
    console.log(email.value, password.value);
  }
</script>
```

この状態で`npm run dev`を実行し、`http://localhost:3000/login`にアクセスすると簡単なログインフォームが表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/6fd3b6262b1bc084bd306a34a0cd2ae9.png)

ここまでで、一度ログの確認をします。  
Chromeの開発者ツール:コンソールを開いた状態でフォームに下記を入力し、[ログイン]をクリックします。

- email:`test@example.com`
- password:password

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0445a7f55742fd2b89ace826f2f36d58.png)

すると、入力したemailとpasswordがログとしてコンソールに表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0fb5d190d7550e759fbc58b8760a4553.png)

このログに出力された値をログイン用APIに実際にリクエストすることになります。ひとまずAPI連携部分は仮で実装をし、ログイン後の動きを確認します。

1秒間のリクエストをする見せかけのダミー処理を追加作成し、ログインリクエストに成功した場合、画面上で"ログイン成功"と表示されるように、下記のように修正します。

```diff
<template>
  <form @submit.prevent="login">
+    <p v-if="loginStatus !== null" :style="{ color: resultMessageColor }">
+      {{ resultMessage }}
+    </p>
+
    <input v-model="email" name="email" type="email" placeholder="email" />
    <input
      v-model="password"
      name="password"
      type="password"
      placeholder="password"
    />
    <button type="submit">Login</button>
  </form>
</template>

<script setup>
const config = useRuntimeConfig();

const email = ref("");
const password = ref("");
+const loginStatus = ref(null);
+const resultMessage = ref(null);

+let resultMessageColor = computed(() => {
+  switch (loginStatus.value) {
+    case "success":
+      return "green";
+    case "failure":
+      return "red";
+    default:
+      return "";
+  }
+});
+
-function login() {
-    console.log(email.value, password.value)
+async function login() {
+  // Dummy request(Succeed/fail after 1 sec.)
+  const shouldSuccess = true
+  const request = new Promise((resolve, reject) =>
+      setTimeout(
+          () => (shouldSuccess ? resolve() : reject(Error('login failure'))),
+          1000
+      )
+  )
+  try {
+      await request
+      loginStatus.value = 'success'
+      resultMessage.value = 'Login successful'
+  } catch (e) {
+      loginStatus.value = 'failure'
+      resultMessage.value = 'Login failed'
+  }
}
</script>
```

1秒の待機の後、[ログインに成功しました]が表示されます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/ef9fba1bd155c07942d3b6358cca26ee.png)

失敗した際にどうなるかを確認します。

ソースコードから、`shouldSuccess = true`を `shouldSuccess = false`へ変更し、レスポンスがエラーとなる場合を再現確認します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/65b275244baa02a566029ba77919a757.png)

確認後は、`shouldSuccess = true`へ戻してください。

### ログイン状態の保持
次にログイン状態を保持できるように実装します。

#### 準備
ログイン関連の処理を保持するストアを作成するには、Piniaパッケージをインストールする必要があります。  
次のコマンドを使用して Pinia をインストールします:

```
npx nuxi@latest module add pinia
```

このコマンドは、`@pinia/nuxt` と `pinia` の両方をプロジェクトに追加します。  
もし `pinia` がインストールされていない場合は、次のように手動でインストールしてください:


:::tip
npm を使用している場合、依存関係ツリーの解決ができない `ERESOLVE` エラーが発生することがあります。  
その場合は、`package.json` に以下を追加してください:
```
"overrides": {
  "vue": "latest"
}
```

:::

次に、`nuxt.config.js` ファイルの `modules` に追加します。

```js
// nuxt.config.js
export default defineNuxtConfig({
  // ... other options
  modules: [
    // ...
    '@pinia/nuxt',
  ],
})
```

さらに、`plugins/pinia.js` ファイルを作成してください。

```js
import { createPinia } from 'pinia';
export default defineNuxtPlugin((nuxtApp) => {
  const pinia = createPinia();
  nuxtApp.vueApp.use(pinia);
});
```

#### a. storeの作成
まずはログイン状態をWebアプリ全体で保持しておき、他の画面でも参照できるよう**store**を作成します。

`stores/authentication.js`ファイルを新規作成し、下記のコードを記載してください。

```javascript
import {defineStore} from 'pinia';

export const useStore = defineStore('authentication', {
  state: () => ({
    profile: null,
  }),
  actions: {
    setProfile(profile) {
      this.profile = profile;
    },
  },
  getters: {
    authenticated: (state) => state.profile !== null,
  },
});
```

`getters`の`authenticated`は、後ほど作成していくprofileデータが空かどうかでtrue/falseが返却されるものです。  
profileデータが空で無ければログイン状態と判定する想定をしています。

後にログインした時やログイン状態のリストア時にprofileデータを自動取得し、それ以外のログアウトなどで値が設定されないようにしていきます。

#### b. middlewareの作成
次にmiddlewareを作成します。

`middleware/auth.js`を新規作成し、下記のコードを記載してください。

```javascript
import { useStore } from '~/stores/authentication';

export default defineNuxtRouteMiddleware((to) => {
  const store = useStore();
  
  // Define public paths that don't require authentication (add any login pages that don't require authentication)
  const publicPaths = ['/login'];
  
  // Allow access if the current path is public
  if (publicPaths.some(path => to.path.startsWith(path))) {
    return;
  }
  
  if (!store.authenticated) {
    return navigateTo('/login');
  }
});
```

middlewareは各画面のソース`page/*.vue`が処理をする以前に動作します。
storeの`authenticated`がfalseである場合にはログインページへ強制的にリダイレクトさせます。

#### c. middlewareの動作確認

middlewareの動作を確認します。
`pages/login/index.vue`にニュース一覧ページへのリンクを追加します。

```diff
         <button type="submit">
             Login
         </button>
+
+        <div>
+            <nuxt-link to="/news">
+                news list
+            </nuxt-link>
+        </div>
     </form>
 </template>

```

ニュース一覧画面の`pages/news/index.vue`のソースコードを変更して、middlewareを適用します。

```diff
<script setup>
+  definePageMeta({
+    middleware: ["auth"],
+  });
...
```

この処理により、ニュース一覧画面にアクセスするためにはログインが必要になります。
ログインしていない場合は、ニュース一覧ページへアクセスすると強制的にログイン画面へとリダイレクトされるようになります。

次に、ログイン成功時、`store`の`prfofile`をnull以外の状態へ変更するようにします。
`pages/login/index.vue`を下記のように変更します。

```diff
<script setup>
+import { useStore } from "~/stores/authentication";
+const store = useStore();

...
             try {
                 await request
+                store.setProfile({}); // Apply the dummy object to store.state.profile
+
                 loginStatus.value = 'success'
                 resultMessage.value = 'Login successful'
             } catch (e) {

```

ログインページにアクセスし、ログイン操作をしてニュース一覧ページに画面遷移することを確認します。  
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/56dec7340110021efd1a8a6580d8e340.gif)
:::tip
確認には[Vue.js devtools](https://chrome.google.com/webstore/detail/vuejs-devtools/nhdogjmejiglipccpnnnanhbledajbpd/reviews?hl=ja&authuser=2)を使用しています。
:::

### ログイン状態のリストアの実装

これまでの実装によって通常のログイン処理は実装されました。
しかしながら、直接URLアクセスやブラウザで画面更新されたとき、これまでの実装では一度ログインしたはずであるのにも関わらずログイン画面にリダイレクトされる不具合が発生します。

上記の操作では、`store`の`profile`はNuxtが初期化されるためnullとなり、
直前に一度ログインしていた場合であってもログイン状態と判定されないためです。

この対応には、一度ログインしたことがある場合にはブラウザのLocalStorageにフラグを設定しておき、
フラグがtrueである場合に`store`の`profile`にダミーのデータを適用するようにします。

`/stores/authentication.js`を下記のように修正してください。

```diff
    setProfile(profile) {
        this.profile = profile
    },
+    async restoreLoginState() {
+      const authenticated = localStorage.getItem("authenticated");
+      const isAuthenticated = authenticated ? JSON.parse(authenticated) : false;
+
+      if (!isAuthenticated) {
+        throw new Error("need to login");
+      }
+      try {
+        this.setProfile({}); // Store the dummy object.
+      } catch {
+        throw new Error("need to login");
+      }
+    },
   },
   getters: {
     authenticated: (state) => state.profile !== null,
```

また、`/middleware/auth.js`を下記のように修正してください。

```diff
 import { useStore } from '~/stores/authentication';

-export default defineNuxtRouteMiddleware((to) => {
+export default defineNuxtRouteMiddleware(async (to, from) => {
   const store = useStore();

   // Define public paths that don't require authentication (add any login pages that don't require authentication)
   const publicPaths = ['/login'];

   // Allow access if the current path is public
   if (publicPaths.some(path => to.path.startsWith(path))) {
     return;
   }

   if (!store.authenticated) {
-    return navigateTo('/login');
+    try {
+      await store.restoreLoginState();
+    } catch (err) {
+      return navigateTo('/login');
+    }
   }
 });
```

ニュース一覧ページにアクセスし、下記4点を確認します。
- LocalStorageの`authenticated`がtrue以外である場合、ログインページにリダイレクトされること
- LocalStorageの`authenticated`がtrueである場合、ログインページにリダイレクトされないこと
- LocalStorageの`authenticated`がtrueかつブラウザの画面更新をした場合でも、ログインページにリダイレクトされないこと
- LocalStorageの`authenticated`をfalseにしてブラウザの画面更新をすると、ログインページにリダイレクトされること

今回はLocalStorageの状態を、chromeの開発者ツールの[Application]タブにて確認します。  
chromeの開発者ツールより[Application]タブをクリックし、[Storage] -> [Local Storage] -> [http://localhost:3000]をクリックします。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/aa339de13a1d00de92fc5c44048f863d.png)
ログインページよりログイン後、Keyに`authenticated`、Valueに`true`または`false`を入力し、上記4点の動作を確認します。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/314b063e93383a7eb636abdef9d722ae.gif)
### ログイン動作修正
次にログイン動作を修正します。  
ログイン成功時にLocalStorageの`authenticated`をtrueにさせます。また、今後の修正に備えてログイン処理を一部`store`に移動します。

`/pages/login/index.vue`を下記のように修正します。

```diff
 async function login () {
-    // Dummy request(Succeed/fail after 1 sec.)
-    const shouldSuccess = true
-    const request = new Promise((resolve, reject) =>
-        setTimeout(
-            () => (shouldSuccess ? resolve() : reject(Error('login failure'))),
-            1000
-        )
-    )
-
     try {
-        await request
-        store.setProfile({}) // Apply the dummy object to store.state.profile
+        const payload = {
+            email: email.value,
+            password: password.value
+        }
+        await store.login(payload)

         loginStatus.value = 'success'
         resultMessage.value = 'Login Successful'

```

次に`/stores/authentication.js`を下記のように修正します。

```diff
...
  actions: {
     setProfile (profile) {
         this.profile = profile
     },
+    updateLocalStorage(payload) {
+      Object.entries(payload).forEach(([key, val]) => {
+        if (val === null || val === false) {
+          localStorage.removeItem(key);
+        } else {
+          localStorage.setItem(key, JSON.stringify(val));
+        }
+      });
+    },
+    async login (payload) {
+        // dummy request(succeed/fail after 1 sec.)
+        const shouldSuccess = true
+        const request = new Promise((resolve, reject) =>
+            setTimeout(
+                () => (shouldSuccess ? resolve() : reject(Error('login failure'))),
+                1000
+            )
+        )
+        await request
+
+        this.setProfile({}) // Apply the dummy object to store.state.profile
+        this.updateLocalStorage({ authenticated: true })
+    },
     async restoreLoginState () {
         const authenticated = JSON.parse(localStorage.getItem('authenticated'))

```

ログイン成功時に`authenticated`がtrueになることを確認します。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/3c9b258dc445720d0b8598e6d40cd149.gif)
以上でフロントエンドの実装を終了します。

次にAPIを実装します。
なお、実装はAPIセキュリティ毎に実装方法が変わります。
今回はAPIセキュリティがCookieの場合と、動的アクセストークンの場合の実装方法を記載します。
ご自身のAPIセキュリティに併せて、それぞれの対応方法をご確認ください。

- A. [ログイン処理実装(APIセキュリティがCookieの場合)](#a-ログイン処理実装apiセキュリティがcookieの場合)
- B. [ログイン処理実装(APIセキュリティが動的アクセストークンの場合)](#b-ログイン処理実装apiセキュリティが動的アクセストークンの場合)


## A. ログイン処理実装(APIセキュリティがCookieの場合)
次に、先ほどダミーで作成していたログイン処理をloginエンドポイントへとアクセスするように変更します。
まずはAPIセキュリティがCookieの場合の実装方法を説明します。
Kuroco管理画面より、[API] -> [login] をクリックし、「セキュリティ」をクリックしてください。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/84a08a9b4d235d33269d95aab19064ad.png)
「セキュリティ」よりCookieを選択し、「保存する」をクリックしてください。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/8f655bfb466cef7bc2683e3b2e0c0aa9.png)

### loginエンドポイントへのリクエスト実装
`stores/authentication.js`を下記に修正します。

```diff
...
     async login(payload) {
-      // dummy request(succeed/fail after 1 sec.)
-      const shouldSuccess = true;
-      const request = new Promise((resolve, reject) =>
-        setTimeout(
-          () => (shouldSuccess ? resolve() : reject(Error("login failure"))),
-          1000
-        )
-      );
-      await request;
+      await $fetch("/rcms-api/1/login", {
+        method: "POST",
+        body: JSON.stringify(payload),
+        baseURL: useRuntimeConfig().public.apiBase,
+        credentials: "include",
+      });

       this.setProfile({}); // Apply the dummy object to store.state.profile
       this.updateLocalStorage({ authenticated: true})
```

次に、loginエンドポイントへリクエストされているか確認します。

ログインページを開き、Chromeの開発者ツール:ネットワークを開いた状態でログイン処理を行います。
すると、loginエンドポイントへとリクエストされていることが確認できます。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/e5ba4778eecabe224ae2fa018819eb04.png)

### profileエンドポイントへのリクエスト/ハンドリング実装

今までの実装では、ブラウザのLocalStorageの`authenticated`フラグによってログイン済かどうかを判断する実装をしています。  
しかしながら、LocalStorageはブラウザ上で簡単に改ざんが可能です。

またセッション有効期限によって`authenticated`がtrueであっても、実際には他のエンドポイントへのリクエストがアクセスエラーとなる場合もあります。  
これらによる誤動作を防ぐため、profileのAPIにリクエストし、ユーザー情報が返ってくるか否かを確認することで二重のチェックを行います。  

:::tip
二重のチェックは、profileエンドポイントである必要はありませんが、ログイン中のユーザー名を表示する等、profileが返すデータを最初に必要とするユースケースが多いため、profileエンドポイントの利用が、スタンダードになっています。
:::

`/stores/authentication.js`を下記のように修正します。

```diff
...
 actions: {
   async login(payload) {
      await $fetch("/rcms-api/1/login", {
        method: "POST",
        body: JSON.stringify(payload),
        baseURL: useRuntimeConfig().public.apiBase,
        credentials: "include",
      });
-    this.setProfile({}) // store a dummy object.
+    const profileRes = await $fetch("/rcms-api/1/profile", {
+        baseURL: useRuntimeConfig().public.apiBase,
+        credentials: "include",
+      });
+    this.setProfile(profileRes)
     this.updateLocalStorage({ authenticated: true })
   },
   async restoreLoginState() {
     const authenticated = JSON.parse(localStorage.getItem("authenticated"));

     if (!authenticated) {
       throw new Error('need to login')
     }
     try {
-      this.setProfile({}); // Store the dummy object.
+      const profileRes = await $fetch("/rcms-api/1/profile", {
+        baseURL: useRuntimeConfig().public.apiBase,
+        credentials: "include",
+      });
+      this.setProfile(profileRes);
     } catch {
       throw new Error("need to login");
     }
   },
  },
  getters: {
    authenticated: (state) => state.profile !== null,
  },
});
```

修正ができたらリストアの動作を確認します。

ログインページを開き、Chromeの開発者ツール:アプリケーションを開いた状態でログイン処理を行います。
すると、`authenticated`が`true`となります。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/022f5f48843929fdd94f23b3fe4c220b.png)
この状態で、「ニュース一覧ページへ」をクリックし画面遷移します。  
今までの実装と同じように、`authenticated`が`true`のまま、ニュース一覧ページの表示を確認できます。  

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/78a69c39bb4de3780b8f38cbb3a73f2a.gif)

### logoutエンドポイントへのリクエスト/ハンドリング実装
次に、ログアウト処理を実装します。

Kuroco側でセッションが残っていながらフロント側で再ログインした場合など、予期せぬ動作が発生する可能性もあります。  
そのため、ログイン状態ではないと判定する場合はAPIへログアウト状態にするようリクエストする必要があります。

`/stores/authentication.js`を下記のように修正します。

```diff
...
-    async restoreLoginState () {
+    async logout() {
+      try {
+        await $fetch("/rcms-api/1/logout", {
+          method: "POST",
+          baseURL: useRuntimeConfig().public.apiBase,
+          credentials: "include",
+        });
+      } catch {
+        /** No Process */
+        /** When it returns errors, it consider that logout is complete and ignore this process. */
+      }
+      this.setProfile(null);
+      this.updateLocalStorage({ authenticated: false });
+
+      navigateTo("/login");
+    },
+    async restoreLoginState () {
         const authenticated = JSON.parse(localStorage.getItem('authenticated'))

         if (!authenticated) {
           throw new Error('need to login')
         }
         try {
         const profileRes = await $fetch("/rcms-api/1/profile", {
           baseURL: useRuntimeConfig().public.apiBase,
           credentials: "include",
         });
         this.setProfile(profileRes);
       } catch {
+        await this.logout();
         throw new Error("need to login");
       }
     },
   },
   getters: {
    authenticated: (state) => state.profile !== null,
  },
});
```

また、ニュース一覧画面を以下のように修正し、ログアウトボタンを作成します。

```diff
<template>
   <div>
+    <button type="button" @click="logout">Logout</button>
     <p>News list</p>
     <div v-for="n in response.list" :key="n.slug">
       <nuxt-link :to="`/news/${n.topics_id}`">
@@ -10,6 +11,7 @@
</template>

<script setup>
+import { useStore } from "~/stores/authentication";
 definePageMeta({
   middleware: ["auth"], // Use the 'auth' middleware defined in middleware/auth.ts
 });
 const config = useRuntimeConfig(); //please add this line if not added already
@@ -18,4 +20,6 @@ const { data: response } = await useFetch("/rcms-api/1/news", {
   baseURL: config.public.apiBase,
   credentials: "include",
 });
+const store = useStore();
+const logout = () => store.logout();
</script>
```

ログイン状態のニュース一覧画面にてログアウトボタンをクリックすると、下記となることを確認します。
- logoutエンドポイントへリクエストしている
- ログイン画面に遷移する
- そのままログインせずにニュース一覧画面へアクセスすると、ログイン画面に自動遷移される

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/8627f900c0652b11a1c84c3f33199842.gif)
以上でAPIセキュリティがcookieの場合のログイン処理の実装が完了です。

## B. ログイン処理実装(APIセキュリティが動的アクセストークンの場合)
次に、先ほどダミーで作成していたログイン処理をloginエンドポイントへとアクセスするように変更します。
ここではAPIセキュリティが動的アクセストークンの場合の実装方法を説明します。
Kuroco管理画面より、[API] -> [login] をクリックし、「セキュリティ」をクリックしてください。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/84a08a9b4d235d33269d95aab19064ad.png)
「セキュリティ」より動的アクセストークンを選択し、「保存する」をクリックしてください。

![Image (fetched from Gyazo)](https://t.gyazo.com/teams/diverta/62acbc6f847a833939cc592bcc2d8f47.png)

### login,tokenエンドポイントへのリクエスト実装

`stores/authentication.js`を下記に修正します。

```diff
...
     async login(payload) {
-      // dummy request(succeed/fail after 1 sec.)
-      const shouldSuccess = true;
-      const request = new Promise((resolve, reject) =>
-        setTimeout(
-          () => (shouldSuccess ? resolve() : reject(Error("login failure"))),
-          1000
-        )
-      );
-      await request;
+      const { grant_token } = await $fetch("/rcms-api/1/login", {
+          method: "POST",
+          baseURL: useRuntimeConfig().public.apiBase,
+          credentials: "include",
+          body: payload,
+      });
+      const { access_token } = await $fetch("/rcms-api/1/token", {
+          method: "POST",
+          baseURL: useRuntimeConfig().public.apiBase,
+          credentials: "include",
+          body: { grant_token: grant_token },
+      });

        this.setProfile({}) // Apply the dummy object to store.state.profile
        this.updateLocalStorage({ authenticated: true })

```

loginエンドポイントとtokenエンドポイントへリクエストされているか確認します。

ログインページを開き、Chromeの開発者ツール:ネットワークを開いた状態でログイン処理を行います。 すると、loginエンドポイントとtokenエンドポイントへとリクエストされていることが確認できます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/79bc58bf120ff305145d5a9dfc71d706.gif)
### tokenの保持

ここまでは、ログインしているかどうかをLocalStorageの`authenticated`のフラグ値で判定していました。  
しかし、動的アクセストークンでは認証を要求するエンドポイントには実際のtoken値が必要になります。  
そのため、`authenticated`を`token`へ変更し、token値を保持するようにします。

`middleware/auth.js`を下記に修正します。

```diff
import { useStore } from '~/stores/authentication';

export default defineNuxtRouteMiddleware(async (to, from) => {
  const store = useStore();
  
  // Define public paths that don't require authentication (add any login pages that don't require authentication)
  const publicPaths = ['/login'];
  
  // Allow access if the current path is public
  if (publicPaths.some(path => to.path.startsWith(path))) {
    return;
  }
 
-  if (!store.authenticated) {
+  if (!store.access_token) {
    try {
      await store.restoreLoginState();
    } catch (err) {
      return navigateTo('/login');
    }
  }
});

```

次に、このロジックを `stores/authentication.js` でも使用するように調整します。

```diff
import { defineStore } from "pinia";

export const useStore = defineStore("authentication", {
  state: () => ({
    profile: null,
+    access_token: "",
  }),
   actions: {
    ...
+    updateLocalStorage(payload) {
+      Object.entries(payload).forEach(([key, val]) => {
+        if (val === null || val === false) {
+          localStorage.removeItem(key);
+        } else {
+          localStorage.setItem(key, JSON.stringify(val));
+        }
+      });
+    },
     async login (payload) {
        const { grant_token } = await $fetch("/rcms-api/1/login", {
        method: "POST",
        baseURL: useRuntimeConfig().public.apiBase,
        credentials: "include",
        body: payload,
      });
      const { access_token } = await $fetch("/rcms-api/1/token", {
        method: "POST",
        baseURL: useRuntimeConfig().public.apiBase,
        credentials: "include",
        body: { grant_token: grant_token },
      });

+        this.updateLocalStorage({ rcmsApiAccessToken: access_token.value })
+        this.access_token = access_token.value
+
         this.setProfile({}) // Apply the dummy object to store.state.profile
-        this.updateLocalStorage({ authenticated: true })
     },
     async restoreLoginState () {
-        const authenticated = JSON.parse(localStorage.getItem('authenticated'))
+        const rcmsApiAccessToken = JSON.parse(localStorage.getItem('rcmsApiAccessToken'))
-        if (!authenticated) {
+        if (!rcmsApiAccessToken) {
             throw new Error('need to login')
         }
         this.setProfile({}) // store dummy object.
     }
 }

```

ログイン成功後の動きを確認します。

ログインページを開き、Chromeの開発者ツール:アプリケーションを開いた状態でログイン処理を行います。 すると、`rcmsApiAccessToken`に値が保存されます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/7683dcc908622c9f2fbe03f7c53995c9.gif)
### profileエンドポイントへのリクエスト/ハンドリング実装

今までの実装では、ブラウザのLocalStorageの`rcmsApiAccessToken`フラグによってログイン済かどうかを判断する実装をしています。  
しかしながら、LocalStorageはブラウザ上で簡単に改ざんが可能です。

またセッション有効期限によって`rcmsApiAccessToken`がtrueであっても、実際には他のエンドポイントへのリクエストがアクセスエラーとなる場合もあります。  
これらによる誤動作を防ぐため、APIへアクセスすることによって、もう1クッションの追加確認をします。


そのため、`stores/authentication.js`を下記のように修正します。

```diff
export const useStore = defineStore('authentication', {
  state: () => ({
    profile: null,
    access_token: "",
  }),
  actions: {
    setProfile(profile) {
      this.profile = profile;
    },
    updateLocalStorage(payload) {
      Object.entries(payload).forEach(([key, val]) => {
        if (val === null || val === false) {
          localStorage.removeItem(key);
        } else {
          localStorage.setItem(key, JSON.stringify(val));
        }
      });
    },
    async login(payload) {
      const { grant_token } = await $fetch("/rcms-api/1/login", {
          method: "POST",
          baseURL: useRuntimeConfig().public.apiBase,
          credentials: "include",
          body: payload,
      });
      const { access_token } = await $fetch("/rcms-api/1/token", {
          method: "POST",
          baseURL: useRuntimeConfig().public.apiBase,
          credentials: "include",
          body: { grant_token: grant_token },
      });
      
      this.updateLocalStorage({ rcmsApiAccessToken: access_token.value })
      this.access_token = access_token.value

-      this.setProfile({}) // Apply the dummy object to store.state.profile
+      const { authFetch } = useAuthFetch(this.access_token);
+      const profileRes = await authFetch("/rcms-api/1/profile", {
+        baseURL: useRuntimeConfig().public.apiBase,
+      });
+      this.setProfile(profileRes);
    },
    async restoreLoginState() {
      const rcmsApiAccessToken = JSON.parse(localStorage.getItem('rcmsApiAccessToken'))

      if (!rcmsApiAccessToken) {
        throw new Error("need to login");
      }
+      this.access_token = rcmsApiAccessToken;
      try {
-      this.setProfile({}) // Apply the dummy object to store.state.profile
+        const { authFetch } = useAuthFetch(this.access_token);
+        const profileRes = await authFetch("/rcms-api/1/profile", {
+          baseURL: useRuntimeConfig().public.apiBase,
+        });
+        this.setProfile(profileRes);
      } catch {
        throw new Error("need to login");
      }
     }
  },
  getters: {
    authenticated: (state) => state.profile !== null,
    token: (state) => state.access_token,
  },
});

```

また、アプリケーション全体で、エンドポイントに動的アクセストークンを付与する仕組みをコンポーザブル（composables）を使って実現します。  
以下の `composables/authFetch.js` ファイルを作成してください：

```js
export const useAuthFetch = (accessToken = null) => {
  // If no token provided, try to get it from store
  let token = accessToken;
  if (!token) {
    const store = useStore();
    token = store.access_token;
  }

  const authFetch = (url, config = {}) => {
    return $fetch(url, {
      ...config,
      headers: {
        ...(config.headers || {}),
        "X-RCMS-API-ACCESS-TOKEN": token,
      },
    });
  };

  return { authFetch };
};
```

ログイン後、ブラウザの画面更新をしてニュース一覧画面に遷移し、ログイン状態がリストアされることを確認します。

ログインページを開き、Chromeの開発者ツール:アプリケーションを開いた状態でログイン処理を行います。 すると、`rcmsApiAccessToken`に値が保存されます。

また、この状態で、「ニュース一覧ページへ」をクリックし画面遷移しても、`rcmsApiAccessToken`に値が保存されたままであることを確認できます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/49669f73da2cd59af13c17bf9a37ceb8.gif)
さらに、LocalStorageの`rcmsApiAccessToken`をChromeの開発者ツールより修正した場合、リストア時にログイン画面へ強制的に画面遷移されることが確認できます。

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/5edfbdf317001395e794f30c6ca8380e.gif)

### logoutエンドポイントへのリクエスト/ハンドリング実装

次に、ログアウト処理を実装します。

Kuroco側でセッションが残っていながらフロント側で再ログインした場合など、予期せぬ動作が発生する可能性もあります。  
そのため、ログイン状態ではないと判定する場合はAPIへログアウト状態にするようリクエストする必要があります。

`/stores/authentication.js`を下記のように修正します。

```diff
...
-   async restoreLoginState() {
+    async logout() {
+      try {
+        const { authFetch } = useAuthFetch();
+        await authFetch("/rcms-api/1/logout", {
+          method: "POST",
+          baseURL: useRuntimeConfig().public.apiBase,
+          credentials: "include",
+        });
+      } catch {
+        /** No Process */
+        /** When it returns errors, it consider that logout is complete and ignore this process. */
+      }
+      this.setProfile(null);
+      this.access_token = "";
+      this.updateLocalStorage({ rcmsApiAccessToken: null });
+
+      navigateTo("/login");
+    },
+   async restoreLoginState() {
      const rcmsApiAccessToken = JSON.parse(localStorage.getItem('rcmsApiAccessToken'))

      if (!rcmsApiAccessToken) {
        await this.logout();
        throw new Error("need to login");
      }
      this.access_token = rcmsApiAccessToken;
      
      try {
        const { authFetch } = useAuthFetch(this.access_token);
        const profileRes = await authFetch("/rcms-api/1/profile", {
          baseURL: useRuntimeConfig().public.apiBase,
        });
        this.setProfile(profileRes);
      } catch {
+        await this.logout();
        throw new Error("need to login");
      }
    },
  },
```

また、ニュース一覧画面を以下のように修正し、ログアウトボタンを作成します。

```diff
diff --git pages/news/index.vue pages/news/index.vue
index dcdd806..e79e075 100644
--- pages/news/index.vue
+++ pages/news/index.vue
@@ -1,23 +1,31 @@
 <template>
     <div>
+        <button type="button" @click="logout">
+            Logout
+        </button>
         <div v-for="n in response.list" :key="n.slug">
             <nuxt-link :to="'/news/'+ n.slug">
                 {{ n.ymd }} {{ n.subject }}
             </nuxt-link>
         </div>
     </div>
 </template>

 <script setup>
+import { useStore } from "~/stores/authentication";
const config = useRuntimeConfig();
definePageMeta({
  middleware: ["auth"], // Use the 'auth' middleware defined in middleware/auth.ts
});

const { data: response } = await useFetch("/rcms-api/1/news", {
  baseURL: config.public.apiBase,
  credentials: "include",
});
+ const store = useStore();
+ const logout = () => store.logout();
 </script>
```

ログイン状態のニュース一覧画面にてログアウトボタンをクリックすると、下記となることを確認します。
- logoutエンドポイントへリクエストしている
- ログイン画面に遷移する
- そのままログインせずにニュース一覧画面へアクセスすると、ログイン画面に自動遷移される

![fetched from Gyazo](https://t.gyazo.com/teams/diverta/a1fc423b3d9bb866e38ec20091f21020.gif)
以上でAPIセキュリティが動的アクセストークンの場合のログイン処理の実装が完了です。

## 参考
以上でKurocoを利用したNuxt.jsプロジェクトで、ログイン画面の作成方法の紹介を終わります。

今回は基本的な説明のため、簡単にログイン画面を作成して最低限のログイン制御を実現しました。
実際に利用する際には、フォームのバリデーション処理や、`@nuxt/auth` などのライブラリをご利用いただく必要性が考えられますが、基本的なログイン構築の流れの理解としてご利用いただければ幸いです。

## 関連ドキュメント
- [API セキュリティ](/ja/docs/management/api-security/)
- [コンテンツ一覧/詳細ページを作成する](/ja/docs/tutorials/integrate-kuroco-with-nuxt/)
- [新規会員登録画面を構築する](/ja/docs/tutorials/setting-up-registration-form/)
- [Swagger UIを利用して、APIのセキュリティを確認する](/ja/docs/tutorials/how-to-use-swagger-ui/)
- [Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)
- [profile APIの役割について](/ja/docs/faq/about-profile-api/)
