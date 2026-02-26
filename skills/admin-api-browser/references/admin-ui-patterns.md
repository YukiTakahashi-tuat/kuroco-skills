# 管理画面ブラウザ操作パターン

## URLパターンマッピング

管理画面のURLは統一パターン: `/management/{module}/{action}/`

| モジュール | アクション | URL |
|-----------|-----------|-----|
| topics | 一覧 | `/management/topics/topics_list/?topics_group_id={id}` |
| topics | 編集 | `/management/topics/topics_edit/?topics_id={id}` |
| topics | 新規 | `/management/topics/topics_edit/?topics_group_id={id}` |
| member | 一覧 | `/management/member/member_list/` |
| member | 編集 | `/management/member/member_edit/?member_id={id}` |
| inquiry | 一覧 | `/management/inquiry/inquiry_list/` |
| inquiry | 詳細 | `/management/inquiry/inquiry_edit/?inquiry_id={id}` |
| rcms_api | API一覧 | `/management/rcms_api/rcms_api_list/` |
| rcms_api | API編集 | `/management/rcms_api/rcms_api_edit/?api_id={id}` |
| ec | 商品一覧 | `/management/ec/ec_list/` |
| ec | 商品編集 | `/management/ec/ec_edit/?ec_id={id}` |
| login | ログイン | `/management/login/login/` |

## Vue.jsコンポーネントの読み込み待機

管理画面のページはVue.jsコンポーネントを使用しており、非同期でレンダリングされる。

**操作手順:**
1. `navigate`でページを開く
2. ページ読み込み完了を待つ（navigateの完了で十分な場合が多い）
3. `read_page`でアクセシビリティツリーを取得
4. Vue.jsコンポーネントが未レンダリングの場合は少し待って再取得

## フォーム送信パターン

管理画面のフォームにはCSRFトークン（`dg_code`）が含まれる。

**ブラウザ操作での送信:**
- `form_input`でフィールドに値を入力
- 送信ボタンを`computer`のclickで押す
- `dg_code`はフォームに自動埋め込みされているため、手動処理不要

**注意:** APIでの操作（admin_api経由）ではCSRFトークンは不要。admin_apiはセッションCookieのみで認証する。

## ファイルアップロード

admin_apiではファイルアップロードに制限がある場合があるため、管理画面のGUI操作を使用:

1. `navigate`で編集ページへ移動
2. `read_page`でファイル入力フィールドを特定
3. `computer`のclickでファイル選択ダイアログを開く
4. ユーザーにファイル選択を依頼（ダイアログ操作は自動化不可）

**注意:** ファイル選択ダイアログはブラウザのネイティブUIのため、claude-in-chromeでは操作できない。ユーザーに手動操作を依頼すること。

## 一覧ページの操作

一覧ページでの検索・フィルタリング:

1. `read_page`で検索フォームの構造を把握
2. `form_input`で検索条件を入力
3. 検索ボタンをクリック
4. 結果が非同期で更新されるため、少し待ってから`read_page`で再取得
