---
title: ダッシュボードのウィジェットを利用して管理画面の表示を編集する
description: Kurocoの管理画面は通常版と簡易版の2種類があります。どちらもダッシュボードのウィジェットで表示の編集ができますので、その方法について説明します。
---

## 概要
Kurocoの管理画面は通常版と簡易版の2種類があります。
どちらも[ダッシュボードのウィジェット](/ja/docs/management/dashboard-widget/)で表示の編集ができますので、その方法について説明します。

### 学べること
以下の手順でダッシュボードの表示を編集します。
- [ダッシュボードに表示するファイルを準備する](#ダッシュボードに表示するファイルを準備する)
- [通常版の管理画面を編集する](#通常版の管理画面を編集する)
- [簡易版の管理画面を編集する](#簡易版の管理画面を編集する)


### 前提条件
管理画面の通常版・簡易版は所属するグループの設定よって制御されます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/dbccdd81eb0a0b2daf164a13f78501a6.png)

また、それぞれのデフォルトの表示は以下です。
- 通常版(高機能)  
  メンバーが持つ権限の機能がすべて表示されます。  
  スーパーユーザーの場合は全ての機能が表示されます。  
  ![Image from Gyazo](https://t.gyazo.com/teams/diverta/2b4fe78b3436bc9f100c3848717e4833.png)

- 簡易版  
  ダッシュボードのウィジェットの機能を利用することを前提としているためデフォルトでは何も表示されません。  
  ![Image from Gyazo](https://t.gyazo.com/teams/diverta/7002d19b9bd36e872a95e2ec450b7aa6.png)

本チュートリアルを始める前提として、表示を確認するためのメンバー及びグループは事前に設定してあるものとします。

## ダッシュボードに表示するファイルを準備する
通常版・簡易版共に、システムの利用手順を示したPDFへのリンクを管理画面に表示します。  
そこでまずはKurocoのコンテンツに操作マニュアルを保存します。

### コンテンツ定義を追加する
[コンテンツ定義]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/28f823e4ee06b45d9484a1165a89adc3.png)

[追加]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/73ca9cae9408bf614888c825edde538a.png)

以下の内容を設定します。  

|項目|設定|
|:--|:--|
|名前|操作マニュアル|
|ID=1|項目設定：ファイル(Kurocofilesに保存)<br/>項目名：ファイル<br/>識別子：なし<br/>繰り返し回数：1|
|編集権限|管理者|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8da8e1456f61da6213ece72287f2d38b.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7fc435a3095ee73397ff3cb67d4bd393.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/9467d3115181c3de8575b2a42113c95f.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/3fae4b93d6cc322580b4a1d1695f0467.png)

設定ができたら[追加する]をクリックしてコンテンツ定義を追加します。  
コンテンツ定義IDは後ほど使用するのでメモしておきます。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/0b230d1ae4d8e589c51cb7132206a273.png)

### コンテンツを追加する
[コンテンツ一覧](/ja/docs/management/content-structure-topics/)の画面から[追加]をクリックします。

![Image from Gyazo](https://t.gyazo.com/teams/diverta/aca044ade15068a503b264e3c3c93153.png)

以下を入力し、[追加する]をクリックします。

|項目|内容|
|:--|:--|
|タイトル|任意のタイトル|
|ファイル|任意のPDFファイル|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/05fa094f92032807cfbe0b7e9fd0d6c4.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/72ca2599a82ca4044cd6a191d850967f.png)

同様にいくつかコンテンツを保存します。  
以上でファイルの設定は完了です。  
次のステップから通常版・簡易版のダッシュボードの編集方法を説明します。  

## 通常版の管理画面を編集する
Kuroco管理画面の表示は通常版(高機能)と簡易版があり、グループの機能でどちらを表示するかを設定できます。 

![Image from Gyazo](https://t.gyazo.com/teams/diverta/dbccdd81eb0a0b2daf164a13f78501a6.png)

通常版を選択した場合は、メンバーの持つ権限によって、ダッシュボード及び、サイドメニューの内容が変化します。  
そこで、ダッシュボードのウィジェットを追加する前に、権限の設定でサイドメニューの表示を調整する方法もあわせて紹介します。  

### グループの権限を調整する
通常版の管理画面の場合、サイドメニューの項目は自身が権限を持つ項目のみが表示されます。  
表示は自動で変わりますので、グループの権限を調整して、対象のメンバーの持つ権限を絞ります。  

[メンバー管理] -> [メンバー]をクリックします。 
![Image from Gyazo](https://t.gyazo.com/teams/diverta/965f198812140a6c6d67b3c73124d982.png)


[メンバー一覧](/ja/docs/management/member/)からグループ名をクリックします。  
![Image from Gyazo](https://t.gyazo.com/teams/diverta/58323aa4c16bb9dadca8e462df9473f1.png)

以下を設定し、[更新する]をクリックします。  

|項目|内容|
|:--|:--|
|名前|任意の名前|
|ユーザー種別|編集ユーザー|
|管理画面|通常版(高機能)|
|権限設定|以下の項目に「閲覧」「新規作成」「更新」「削除」の権限を与える。<ul><li>コンテンツ</li><li>フォーム</li><li>配信</li><li>メンバー</li><li>自分のメンバー情報</li><li>メールひな形編集</li><li>マイページ</li></ul>|

![Image from Gyazo](https://t.gyazo.com/teams/diverta/f90345287ab3eacf4ce81273c5c20e52.png)

以上で、サイドメニューに表示される内容が変化します。  

### ダッシュボードのウィジェットを追加する
次にダッシュボードのウィジェットの機能で事前に作成したPDFへのリンクを表示します。  
[環境設定] -> [ダッシュボードのウィジェット]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c792bbdad2221e3073a150fe243e15bf.png)
追加をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/984e7e0f8cba646c4facc45d1446f347.png)

以下のように設定します。  
 
|項目|内容|
|:--|:--|
|名前|任意の名前|
|HTML|以下のコード|
|アクセス制限|Developer|
|管理画面|通常版|
|公開設定|公開|

``` smarty
マニュアルはこちらからご確認いただけます。<br>
{capture name='manual_method_params'}
{ldelim}
"topics_group_id":[9]
{rdelim}
{/capture}
{api_method
  var='manual_topics'
  model="Topics"
  method="list"
  version="1"
  method_params=$smarty.capture.manual_method_params|json_decode}
{if !$manual_topics.list|@is_array||$manual_topics.errors|@count>0}
  <p>ファイルを取得できませんでした。</p>
{else}
  <ul class="manual_list">
  {foreach from=$manual_topics.list item='topics'}
    {if $topics.ext_1|@empty}
      {continue}
    {/if}
    <li><a href="{$topics.ext_1.url|escape}" target="_blank">
      {$topics.subject|escape}
    </a></li>
  {/foreach}
  </ul>
{/if}

{literal}
<style>
.manual_list {
    list-style-type: disc;
}
</style>
{/literal}
```

:::tip
ダッシュボードのウィジェットでは`style`タグでcssを書く事ができます。  
また、Smarty及び、KurocoのSmartyプラグインの利用も可能です。
:::

:::caution  
`"topics_group_id":[9]`の部分はご自身のコンテンツ定義IDを使用してください。
:::

![Image from Gyazo](https://t.gyazo.com/teams/diverta/8a1ee85a589fb085eeda996b0e5a6b95.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/7d9ecf958b64fe3bfd21fb761051c017.png)

入力ができたら[追加する]をクリックしてダッシュボードのウィジェットを追加します。  
ここで追加した通常版向けのウィジェットはダッシュボード上の「管理メモ」の上部に表示されます。

### 管理画面の表示を確認する
対象のメンバーで管理画面にログインすると、設定した表示が確認できます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/79eab5234059c65fefbf5f979765b5eb.png)


## 簡易版の管理画面を編集する
簡易版の管理画面はダッシュボードのウィジェットを利用することを前提としており、デフォルトの状態では何も表示されません。  
その代わりに、自由にHTMLを記述して管理画面の表示を作成できます。

### ダッシュボードのウィジェットを追加する
[環境設定] -> [ダッシュボードのウィジェット]をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/c792bbdad2221e3073a150fe243e15bf.png)
追加をクリックします。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/d91f41bcc67f6abbd92fd7fd41621c95.png)

以下のように設定します。  
 
|項目|内容|
|:--|:--|
|名前|任意の名前|
|HTML|以下のコード|
|アクセス制限|選択なし|
|管理画面|簡易版|
|公開設定|公開|

```smarty
<div class="row">
  <div class="col-12">
    <div class="card">
      <div class="card-header">
        <!-- Title -->
        <h2 class="card-header-title fw-bold h4">
          コンテンツ更新メニュー
        </h2>
      </div>

      <div class="card-body">
        <div class="row">
          <div class="col-12 col-lg-6 col-xl-4 mb-6">
            <div class="row d-flex align-items-center mb-2 px-2">
              <div class="col-auto">
                <!-- Avatar -->
                <div class="avatar avatar-sm">
                  <div class="avatar-title font-size-lg bg-primary-soft rounded-circle text--primary">
                    <i class="fe fe-edit"></i>
                  </div>
                </div>
              </div>
              <div class="col ms-n3">
                <h3 class="d-inline h4 fw-bold mb-0 text-secondary">
                  コンテンツ
                </h3>
              </div>
            </div>
            <hr />
            <ul class="list-group list-group-flush my-n3">
              <li class="list-group-item px-2">
                <div class="row">
                  <div class="col d-flex align-items-center">
                    <h3 class="d-inline h4 mb-0">資料</h3>
                  </div>
                  <div class="col-auto">
                    <a class="btn btn-sm btn-primary" href="/management/topics/topics_edit/?topics_group_id=7">
                      <i class="fe fe-plus me-1"></i>追加
                    </a>
                    <a class="btn btn-sm btn-outline-primary"
                      href="/management/topics/topics_list/?topics_group_id=7&contents_type=15">
                      <i class="fe fe-list me-1"></i>
                      一覧
                    </a>
                  </div>
                </div>
              </li>
              <li class="list-group-item px-2">
                <div class="row">
                  <div class="col d-flex align-items-center">
                    <h3 class="d-inline h4 mb-0">動画</h3>
                  </div>
                  <div class="col-auto">
                    <a class="btn btn-sm btn-primary" href="#!">
                      <i class="fe fe-plus me-1"></i>追加
                    </a>
                    <a class="btn btn-sm btn-outline-primary"
                      href="/management/topics/topics_list/?topics_group_id=7&contents_type=17">
                      <i class="fe fe-list me-1"></i>
                      一覧
                    </a>
                  </div>
                </div>
              </li>
              <li class="list-group-item px-2">
                <div class="row">
                  <div class="col d-flex align-items-center">
                    <h3 class="d-inline h4 mb-0">記事</h3>
                  </div>
                  <div class="col-auto">
                    <a class="btn btn-sm btn-primary" href="#!">
                      <i class="fe fe-plus me-1"></i>追加
                    </a>
                    <a class="btn btn-sm btn-outline-primary"
                      href="/management/topics/topics_list/?topics_group_id=7&contents_type=18">
                      <i class="fe fe-list me-1"></i>
                      一覧
                    </a>
                  </div>
                </div>
              </li>
              <li class="list-group-item px-2">
                <div class="row">
                  <div class="col d-flex align-items-center">
                    <h3 class="d-inline h4 mb-0">お知らせ</h3>
                  </div>
                  <div class="col-auto">
                    <a class="btn btn-sm btn-primary" href="/management/topics/topics_edit/?topics_group_id=1">
                      <i class="fe fe-plus me-1"></i>追加
                    </a>
                    <a class="btn btn-sm btn-outline-primary" href="/management/topics/topics_list/?topics_group_id=1">
                      <i class="fe fe-list me-1"></i>
                      一覧
                    </a>
                  </div>
                </div>
              </li>
            </ul>
          </div>

          <div class="col-12 col-lg-6 col-xl-4 mb-6">
            <div class="row d-flex align-items-center mb-2 px-2">
              <div class="col-auto">
                <!-- Avatar -->
                <div class="avatar avatar-sm">
                  <div class="avatar-title font-size-lg bg-primary-soft rounded-circle text--primary">
                    <i class="fe fe-send"></i>
                  </div>
                </div>
              </div>
              <div class="col ms-n3">
                <h3 class="d-inline h4 fw-bold mb-0 text-secondary">
                  キャンペーン
                </h3>
              </div>
            </div>
            <hr />
            <ul class="list-group list-group-flush my-n3">
              <li class="list-group-item px-2">
                <div class="row">
                  <div class="col d-flex align-items-center">
                    <h3 class="d-inline h4 mb-0">フォーム</h3>
                  </div>
                  <div class="col-auto">
                    <a class="btn btn-sm btn-primary" href="/management/inquiry/inquiry_edit/?inquiry_id=1">
                      <i class="fe fe-settings me-1"></i>設定
                    </a>
                    <a class="btn btn-sm btn-outline-primary" href="/management/inquiry/inquiry_bn_list/?inquiry_id=1">
                      <i class="fe fe-list me-1"></i>
                      回答
                    </a>
                  </div>
                </div>
              </li>
              <li class="list-group-item px-2">
                <div class="row">
                  <div class="col d-flex align-items-center">
                    <h3 class="d-inline h4 mb-0">配信</h3>
                  </div>
                  <div class="col-auto">
                    <a class="btn btn-sm btn-primary" href="/management/magazine/magazine_edit/?magazine_id=1">
                      <i class="fe fe-settings me-1"></i>設定
                    </a>
                    <a class="btn btn-sm btn-outline-primary" href="/management/magazine/magazine_sendmail_list/?magazine_id=1">
                      <i class="fe fe-list me-1"></i>
                      一覧
                    </a>
                  </div>
                </div>
              </li>
            </ul>
          </div>

          <div class="col-12 col-lg-6 col-xl-4 mb-6">
            <div class="row d-flex align-items-center mb-2 px-2">
              <div class="col-auto">
                <!-- Avatar -->
                <div class="avatar avatar-sm">
                  <div class="avatar-title font-size-lg bg-primary-soft rounded-circle text--primary">
                    <i class="fe fe fe-user"></i>
                  </div>
                </div>
              </div>
              <div class="col ms-n3">
                <h3 class="d-inline h4 fw-bold mb-0 text-secondary">
                  メンバー管理
                </h3>
              </div>
            </div>
            <hr />
            <ul class="list-group list-group-flush my-n3">
              <li class="list-group-item px-2">
                <div class="row">
                  <div class="col d-flex align-items-center">
                    <h3 class="d-inline h4 mb-0">メンバー</h3>
                  </div>
                  <div class="col-auto">
                    <a class="btn btn-sm btn-primary" href="/management/memberregist/memberregist_column_setting/">
                      <i class="fe fe-settings me-1"></i>設定
                    </a>
                    <a class="btn btn-sm btn-outline-primary" href="/management/member/member_list/">
                      <i class="fe fe-list me-1"></i>
                      一覧
                    </a>
                  </div>
                </div>
              </li>
            </ul>
          </div>

          <div class="col-12">
            <div class="row d-flex align-items-center mb-2 px-2">
              <div class="col-auto">
                <!-- Avatar -->
                <div class="avatar avatar-sm">
                  <div class="avatar-title font-size-lg bg-primary-soft rounded-circle text--primary">
                    <i class="fe fe-mail"></i>
                  </div>
                </div>
              </div>
              <div class="col ms-n3">
                <h3 class="d-inline h4 fw-bold mb-0 text-secondary">
                  メールひな形
                </h3>
                <small class="d-block text-muted mt-1">システムから送信するメールの文面を編集できます。</small>
              </div>
            </div>
            <hr />
            <div class="row">
              <div class="col-12 col-md-6 col-xl-3 mb-4">
                <div class="list-group list-group-flush my-n3">
                  <div class="list-group-item px-2">
                    <h3 class="h5 fw-bold mb-0">
                      ログイン・リマインダー
                    </h3>
                  </div>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=62"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">
                      ログイン時のセキュリティ通知
                    </h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=77"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">
                      リマインダー 仮パスワード発行
                    </h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=76"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">
                      リマインダー パスワード変更の完了
                    </h3>
                  </a>
                </div>
              </div>
              <div class="col-12 col-md-6 col-xl-3 mb-4">
                <div class="list-group list-group-flush my-n3">
                  <div class="list-group-item px-2">
                    <h3 class="h5 fw-bold mb-0">メンバー</h3>
                  </div>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=83"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">アカウント登録の完了</h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=84"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">アカウント情報編集の完了</h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=80"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">アカウント削除の完了</h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=82"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">
                      <span class="badge bg-secondary-soft me-2 p-2">管理者宛</span>アカウント登録通知
                    </h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=85"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">
                      <span class="badge bg-secondary-soft me-2 p-2">管理者宛</span>アカウント情報編集通知
                    </h3>
                  </a>
                </div>
              </div>
              <div class="col-12 col-md-6 col-xl-3 mb-4">
                <div class="list-group list-group-flush my-n3">
                  <div class="list-group-item px-2">
                    <h3 class="h5 fw-bold mb-0">フォーム</h3>
                  </div>
                  <a href="/management/inquiry/inquiry_edit/?inquiry_id=1" class="list-group-item px-2">
                    <h3 class="h5 mb-0">自動返信</h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=75"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">
                      <span class="badge bg-secondary-soft me-2 p-2">管理者宛</span>新着通知
                    </h3>
                  </a>
                </div>
              </div>
              <div class="col-12 col-md-6 col-xl-3 mb-4">
                <div class="list-group list-group-flush my-n3">
                  <div class="list-group-item px-2">
                    <h3 class="h5 fw-bold mb-0">メールマガジン</h3>
                  </div>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=78"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">登録の完了</h3>
                  </a>
                  <a href="/management/mailtemplateedit/mailtemplateedit_edit/?mailtemplateedit_id=79"
                    class="list-group-item px-2">
                    <h3 class="h5 mb-0">退会の完了</h3>
                  </a>
                </div>
              </div>
            </div>
          </div>

          <div class="col-12">
            <div class="row d-flex align-items-center mb-2 px-2">
              <div class="col-auto">
                <!-- Avatar -->
                <div class="avatar avatar-sm">
                  <div class="avatar-title font-size-lg bg-primary-soft rounded-circle text--primary">
                    <i class="fe fe-book-open"></i>
                  </div>
                </div>
              </div>
              <div class="col ms-n3">
                <h3 class="d-inline h4 fw-bold mb-0 text-secondary">
                  マニュアル
                </h3>
                <small class="d-block text-muted mt-1">以下のリンクから操作マニュアルをご覧いただけます。</small>
              </div>
            </div>
            <hr />
            <div class="row">
              <div class="col-12 col-md-6 col-xl-3 mb-4">
                <div class="list-group list-group-flush my-n3">

                {capture name='manual_method_params'}
                  {ldelim}
                  "topics_group_id":[9]
                  {rdelim}
                {/capture}
                {api_method
                 var='manual_topics'
                 model="Topics"
                 method="list"
                 version="1"
                 method_params=$smarty.capture.manual_method_params|json_decode}

                {if !$manual_topics.list|@is_array||$manual_topics.errors|@count>0}
                  <p>ファイルを取得できませんでした。</p>
                  {else}
                    {foreach from=$manual_topics.list item='topics'}
                      {if $topics.ext_1|@empty}
                        {continue}
                      {/if}
                      <a href="{$topics.ext_1.url|escape}" target="_blank" class="list-group-item px-2">
                        <h3 class="h5 mb-0">
                          {$topics.subject|escape}
                        </h3>
                      </a>
                    {/foreach}
                {/if}
                </div>
              </div>      
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

{literal}
<style>
h2 {
  font-size: 20px;
}
</style>
{/literal}
```

:::tip
ダッシュボードのウィジェットでは`style`タグでcssを書く事ができます。  
また、Smarty及び、KurocoのSmartyプラグインの利用も可能です。 
管理画面に適用されているCSSはデベロッパーツール等でご確認ください。
:::

:::caution
`"topics_group_id":[9]`の部分はご自身のコンテンツ定義IDを使用してください。  
:::


![Image from Gyazo](https://t.gyazo.com/teams/diverta/a96b1b2a3673e388783867764abaae05.png)
![Image from Gyazo](https://t.gyazo.com/teams/diverta/386503cf1c6283049dd7cde81692fa99.png)

入力ができたら[追加する]をクリックしてダッシュボードのウィジェットを追加します。  

### 管理画面の表示を確認する
対象のメンバーで管理画面にログインすると、設定した表示が確認できます。  

![Image from Gyazo](https://t.gyazo.com/teams/diverta/87a2e2be128294168b9632fdd27a2fb6.png)


## 関連ドキュメント
- [カスタム処理からKurocoのAPIを呼び出せますか？](/ja/docs/faq/how-to-request-kuroco-api-from-smarty-function/)
