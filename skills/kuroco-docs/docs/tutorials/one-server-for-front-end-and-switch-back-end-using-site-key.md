---
title: フロントエンドを一つのサーバにして、サイトキーを使ってバックエンドを切り替える
description: 本チュートリアルでは企業コード（サイトキー）でバックエンドを切り替えるというB2Bアプリケーションの構築方法を説明します。
---

デザインは共通でコンテンツの内容がお客様によって違うような、B2BのサービスをKurocoを利用して構築する場合、フロントエンドを共通にして、バックエンドをお客様毎に切り替えるといった使い方が可能です。  
Kurocoのデモサイトで、パッケージにもなっている「シンプルな会員制サイト」はフロントエンドを共通にした利用方法となっています。  
サイトURL：https://dev-nuxt-auth.g.kuroco-front.app/  
Githubリポジトリ：https://github.com/diverta/front_nuxt_auth

本チュートリアルでは企業コード（サイトキー）でバックエンドを切り替えるというB2Bアプリケーションの構築方法を説明します。

:::info
このページはKurocoとNuxt.jsでのプロジェクトが構築済みであり、下記のチュートリアルを実施済みであることを前提としています。  
[Kurocoビギナーズガイド](/ja/docs/tutorials/beginners-guide/)  
[KurocoとNuxt.jsで、コンテンツ一覧ページを作成する](/ja/docs/tutorials/integrate-kuroco-with-nuxt/)  
[KurocoとNuxt.jsで、ログイン画面を構築する](/ja/docs/tutorials/integrate-login/)
:::

## メインサイトのコンテンツ登録をする
お客様から申し込みがあった場合に、コピーをしてお客様用の新たなバックエンド(サブサイト)を作成する運用を想定します。  
そこでまずはマスタとなるメインサイトのコンテンツを登録します。  
なお、本チュートリアルではメインサイトのサイトキーを`sample-b2b-service`、サブサイトのサイトキーを`sample-b2b-service-001`とします。    

### コンテンツの登録
まずはKurocoの管理画面でコンテンツを定義します。  
[コンテンツ定義]をクリックします。
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/e4c6ac4015bcc42eaaeb6f99764154fa.png)
[追加]をクリックします。
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/767d83ab8c249d8ed3c9efe9c6240f17.png)
コンテンツ定義編集画面でお好きな名前を入力し、コンテンツの項目を設定し、[追加する]をクリックします。  
今回は下記のように設定しています。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8ac6ce7e44b6c3ceeff8fc1ab9dfbcde.png)
次にコンテンツを追加します。  
[コンテンツ]->[ご契約者様専用コンテンツ]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ee1bc0a231cafb9b550814c5e1b371e0.png)
[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/4d50e2fbfdd98405b6c84727787a768c.png)
先ほど定義したコンテンツの項目が表示されますので、コンテンツを入力して[追加する]をクリックします。  
今回は下記のように登録しています。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c5ad27604ef491605a511187427a7061.png)
追加したコンテンツ定義のID(8)とコンテンツのID(4)は後ほど利用するのでメモしておきます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/83a9ceb4499d6c47ab479e0292cbe8cd.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/ca5973728fec3d121134f8f133300412.png)
### APIの登録
続いてAPIの登録をします。  
Kurocoの管理画面から[Default]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3d2b16963c14af02eba7ed2dc396d548.png)

[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/2f8cc0a8eca5663fd901b43826421253.png)

タイトル、版、ディスクリプションを入力して[追加する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/76618ca32f7ce8bc82810fbff7c66a4a.png)
追加したAPIに遷移します。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/b6b8c367e494cf70fc6322a8d817077b.png)

続いて、セキュリティの設定をします。  
[セキュリティ]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/5a84d6737b31c7d4ead5dc2c92b168dc.png)

[Cookie]を選択して[保存する]をクリックします。  
![fetched from Gyazo](https://t.gyazo.com/teams/diverta/6dcf2c3d012ebf03155f8926f0695379.png)
続いて、CORSの設定をします。   
[CORSを設定する] をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/f5fe52c20c0ff874ec081151f8da7839.png)

CORS_ALLOW_ORIGINSの [Add Origin] をクリックし、下記を追加します。
- `http://localhost:3000`
- フロントエンドドメイン (ここでは`https://sample-b2b-service.g.kuroco-front.app`)

CORS_ALLOW_METHODSの [Add Method] をクリックし、下記を追加します。
- GET
- POST
- OPTIONS

設定できたら[保存する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9ec5e588193abeea1051125551462788.png)

次に先ほど作成したコンテンツ「ご契約者様専用コンテンツ」を取得するエンドポイントを作成します。  
[エンドポイントの追加]をクリックします。    
![Image from Gyazo](https://t.gyazo.com/teams/diverta/917c1f5cadcd9cb78fff20f375e2bda4.png)

下記のように設定し、[追加する]をクリックします。

| 設定項目 | 設定 ||
| :--- | :--- | :--- |
|パス|service_top||
||有効/無効|有効|
|モデル|カテゴリー|コンテンツ|
||モデル|Topics|
||オペレーション|Details|
|topics_group_id|作成したコンテンツ定義のグループID(8)||

![Image from Gyazo](https://t.gyazo.com/teams/diverta/374d1147197b685f7d7fbe68d95cd356.jpg)

以上で、Kuroco側の設定は完了です。  

## フロントエンドを作成する
### ご契約者様専用コンテンツのページを追加する
まずは先ほど作成したご契約者様専用コンテンツを表示するためのフロンエンド部分を作成します。  

pages のディレクトリに owners-page のフォルダを作成し、index.vue のファイルを作成します。  
 
```markup [/pages/owners-page/index.vue]
<template>
  <div>
    <h1>{{ response.details.ext_1}}</h1>
    <p>{{ response.details.ext_2}}</p>

  <button type="button" @click="logout">
  ログアウト
  </button>
  </div>
</template>

<script>
import { mapActions } from 'vuex'

export default {
  middleware: 'auth',
  async asyncData({$axios}) {
    try {
      const response = await $axios.$get('/rcms-api/4/service_top/4')
      return { response }
    } catch (e) {
      console.log(e.message)
    }
  },
  methods: {
    ...mapActions(['logout'])
  }
}
</script>
```

### エンドポイントを叩くURLをログイン時に変更させる
続いて、エンドポイントを叩くURLをフロントエンドから変更できるように記述を調整します。  
`/pages/login/index.vue`と、`/store/index.js`のコードを次のように変更します。  

こちらでは`/store/index.js`の以下の記述で、入力されたsitekeyを元にリクエスト先のAPIを変更しています。 
```
this.$axios.defaults.baseURL = getters.hostname;
```

```markup [/pages/login/index.vue]
<template>
    <form @submit.prevent="login">
      <p v-if="loginStatus !== null" :style="{ color: resultMessageColor }">
        {{ resultMessage }}
      </p>

        <input v-model="sitekey" name="sitekey" type="sitekey" placeholder="sitekey">
        <input v-model="email" name="email" type="email" placeholder="email">
        <input
            v-model="password"
            name="password"
            type="password"
            placeholder="password"
        >
        <button type="submit">
            ログイン
        </button>

        <div>
            <nuxt-link to="/news/">
                ニュース一覧ページへ
            </nuxt-link>
        </div>
        <div>
            <nuxt-link to="/owners-page/">
                契約者専用ページへ
            </nuxt-link>
        </div>
    </form>
</template>

<script>
export default {
    data () {
        return {
            sitekey: '',
            email: '',
            password: '',
            loginStatus: null,
            resultMessage: null
        }
    },
    computed: {
        resultMessageColor () {
            switch (this.loginStatus) {
            case 'success':
                return 'green'
            case 'failure':
                return 'red'
            default:
                return ''
            }
        }
    },
    methods: {
        async login () {
            try {
                const payload = {
                    sitekey: this.sitekey,
                    loginInfo: {
                        email: this.email,
                        password: this.password
                    }
                }
                await this.$store.dispatch('login', payload)
                this.loginStatus = 'success'
                this.resultMessage = 'ログインに成功しました。'
            } catch (e) {
                this.loginStatus = 'failure'
                this.resultMessage = 'ログインに失敗しました。'
            }
        }
    }
}
</script>
```


```js [/store/index.js]
export const state = () => ({
    profile: null
})

export const getters = {
    authenticated (state) {
        return state.profile !== null
    },
    hostname () {
        try {
            const sitekey = localStorage.getItem('sitekey');
            if (sitekey === '' || sitekey === 'undefined' || sitekey === 'null') {
                throw new Error('unknown sitekey');
            }
            return `https://${sitekey}.g.kuroco.app`;
        } catch (e) {
            return false;
        }
    }
}

export const mutations = {
    setProfile (state, { profile }) {
        state.profile = profile
    },
}

export const actions = {
    async login ({ commit, getters }, payload) {
        localStorage.setItem('sitekey', payload.sitekey);
        this.$axios.defaults.baseURL = getters.hostname;

        await this.$axios.$post('/rcms-api/3/login', payload.loginInfo)
        const profileRes = await this.$axios.$get('/rcms-api/3/profile', { withCredentials: true })
        commit('setProfile', { profile: profileRes.data })        
    },

    async logout ({ commit }) {
        try {
            await this.$axios.$post('/rcms-api/3/logout')
        } catch {
             /** No Process */
             /** エラーが返却されてきた場合は、結果的にログアウトできているものとみなし、これを無視します。 */
            }
            commit('setProfile', { profile: null })

            this.$router.push('/login')
        },

    async restoreLoginState ({ commit, dispatch, getters }) {
        if (!getters.hostname) {
            await dispatch('logout')
            throw new Error('need to login')
        }
        try {
            this.$axios.defaults.baseURL = getters.hostname;
            const profileRes = await this.$axios.$get('/rcms-api/3/profile', { withCredentials: true })
            commit('setProfile', { profile: profileRes.data });
        } catch {
            await dispatch('logout')
            throw new Error('need to login')
        }
    }
}
```

以上でフロントエンドの準備は完了です。  

## ユーザー用のバックエンドを作成する
### サブサイトの追加をする
Kurocoの管理画面から契約者用のバックエンド(サブサイト)を作成します。  
[サイト一覧]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/e8dd81949f357649b61481f5ec54ca32.png)
[追加]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/0dfd2d8d25e6b263c7a2bc2451782195.png)
下記のように設定して[追加する]をクリックします。  

|項目   |設定  |
| :--- | :--- | 
|コピー元のサイト名|コピー元となるサイトを選択します。(ここではsample-b2b-service)|
|サイト名|株式会社ディバータ様サイト|
|サイトキー|sample-b2b-service-001|
|URL|フロントエンド共有にチェックを入れて、`https://sample-b2b-service.g.kuroco-front.app`を選択します。|
|メールアドレス|サイトの構築完了メールの送付先|
|初期パスワード|初期パスワード|
|会社名|株式会社ディバータ|
|名前|DIVERTA TARO|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/51e58c5b9e20e1a5b1431860bd6601dc.png)
### サブサイトのコンテンツを調整する
サブサイトの追加が完了したら、サブサイトのコンテンツを調整します。  
メインサイトのサイト一覧に追加したサブサイトが表示されるので、[管理画面]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/d206487f62ebcb84ac8462c5568893a8.png)
サブサイトにログインします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6bebc2905d765b44c5a9355bf2b46006.png) 
サブサイトのご契約者様専用コンテンツをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/5bcd82afaf879d30c344697c64281802.jpg)
コンテンツ一覧から[契約者ページトップ]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/23f9ccd2fd3f0dc516c56486618beaa5.png)
コンテンツの内容を対象のユーザー向けに調整して[更新する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/02b71c22800c17963f5381bc8b4a2a3a.png)
### サブサイトのAPIを確認する
サブサイトの追加時にフロントエンド共有へチェックを入れていると、設定したフロントエンドのURLが自動的にアカウント設定と、APIのCORS設定に追加されます。  
CORS設定の確認をするため、サブサイトのAPIから[B2Bサービスページ]のAPIをクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6a593dc2829488355c0d0313ca92c5a5.png)
[CORSを設定する]をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3446b36ed523f5abf463c22a5bd028c8.png)
CORS_ALLOW_ORIGINSにフロントエンド共有で選択したフロントエンドURLが追加されていることを確認できました。    
![Image from Gyazo](https://t.gyazo.com/teams/diverta/c776251d0afa78f9c744493828351e11.png)
以上で設定が完了となりますので、フロントエンドから動作の確認をしてみます。  

## サイトキーによって表示が変わることを確認する
作成したサイトにアクセスし、入力するsitekeyによって表示されるコンテンツが変わることを確認します。  

サイトキー=sample-b2b-service：  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/63791a491d9b40a5f716faecd30cadd6.gif)

サイトキー=sample-b2b-service-001：  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/6c623348fb8f50cca142dc1efaa5d6f2.gif)

以上で、フロントエンドを共通にして、バックエンドをお客様毎に切り替える機能を構築できました。  
このように追加したお客様専用ページに、メール送信の機能や、コンテンツの投稿機能、コメント機能などを実装することで、B2B向けサービスをKurocoで構築できます。  

今回は管理画面からコンテンツの内容を調整しましたが、APIを利用してユーザー自身でコンテンツの追加・更新ができるように実装できます。  
また、サイトの追加自体をAPI利用により実行も可能です。

:::tip
サブサイトのKuroco利用料金はメインサイトにまとめて請求されます。  
:::

## 関連ドキュメント
- [サイト一覧](/ja/docs/management/site-list/)
- [コンテンツ一覧/詳細ページを作成する](/ja/docs/tutorials/integrate-kuroco-with-nuxt/)
- [ログイン画面を構築する](/ja/docs/tutorials/integrate-login/)
- [Kurocoに登録したコンテンツを複数のサイトから利用できますか](/ja/docs/faq/can-the-content-registered-in-kuroco-be-used-from-multiple-sites/)
- [スーパーユーザーはサブサイトにもログインできますか？](/ja/docs/faq/can-superuser-also-log-in-to-sub-sites/)
