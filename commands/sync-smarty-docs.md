---
name: sync-smarty-docs
description: PHPプラグインファイルからSmartyプラグインドキュメントを再生成します。プラグインを更新した後に実行してください。
---

# Smartyプラグインドキュメント同期コマンド

PHPファイルの`@plugin_*`タグからkuroco-skillsのリファレンスファイルを自動生成します。

## いつ実行するか

- PHPプラグインファイルの`@plugin_*`タグを更新した後
- 新しいプラグインを追加した後
- プラグインのパラメータや説明を変更した後

## 実行方法

```bash
# Kuroco-opendevディレクトリから実行
cd /path/to/Kuroco-opendev/nfs/lib/smarty/plugins
php generate_docs.php --skills-dir=/path/to/kuroco-skills

# または環境変数を使用
php generate_docs.php --skills-dir=$KUROCO_SKILLS_DIR
```

## 処理内容

1. `nfs/lib/smarty/plugins/` 配下のPHPファイルをスキャン
2. `@plugin_*`タグからドキュメントを抽出
3. カテゴリ別にリファレンスファイルを生成
4. 全プラグイン索引を生成

## 生成されるファイル

```
kuroco-skills/skills/smarty-plugins/references/
├── all-plugins.md           # 全プラグイン索引（アルファベット順）
├── api-plugins.md           # API・データ取得プラグイン
├── array-plugins.md         # 配列操作プラグイン
├── auth-plugins.md          # 認証・セキュリティプラグイン
├── file-plugins.md          # ファイル操作プラグイン
├── form-plugins.md          # フォーム・UIプラグイン
├── integration-plugins.md   # 外部サービス連携プラグイン
├── string-plugins.md        # 文字列処理プラグイン
└── vue-plugins.md           # Vue.js連携プラグイン
```

## PHPファイルのドキュメント形式

```php
<?php
/**
 * Smarty {plugin_name} function plugin
 *
 * @plugin_description 説明文
 *
 * @plugin_param name | Type | Required | Default | Description
 *
 * @plugin_return 戻り値の説明
 *
 * @plugin_example
 * {plugin_name param="value"}
 * @end_plugin_example
 *
 * @plugin_note 注意事項
 */
```

## タグ一覧

| タグ | 説明 | 例 |
|-----|------|-----|
| `@plugin_description` | プラグインの説明 | `@plugin_description メールを送信します。` |
| `@plugin_param` | パラメータ（パイプ区切り） | `@plugin_param to \| String \| Yes \| - \| 宛先` |
| `@plugin_return` | 戻り値の説明 | `@plugin_return 送信結果がvarに代入されます。` |
| `@plugin_example` | 使用例（`@end_plugin_example`で終了） | 下記参照 |
| `@plugin_note` | 注意事項（複数可） | `@plugin_note バッチ処理でのみ使用可能です。` |

## 使用例の書き方

```php
/**
 * @plugin_example
 * {* 基本的な使用例 *}
 * {sendmail to="user@example.com" subject="件名" contents="本文"}
 *
 * {* テンプレートを使用 *}
 * {sendmail to=$email mail_template="notification"}
 * @end_plugin_example
 */
```

## カテゴリの追加・変更

`generate_docs.php` 内の `$categories` 配列を編集:

```php
private array $categories = [
    'api-plugins' => [
        'title' => 'API・データ取得プラグイン',
        'plugins' => [
            'api_internal', 'api', ...
        ],
    ],
    // 新しいカテゴリを追加
    'new-category' => [
        'title' => '新しいカテゴリ',
        'plugins' => ['plugin1', 'plugin2'],
    ],
];
```

## 同期後の確認

```bash
# 生成されたファイル数を確認
ls -la kuroco-skills/skills/smarty-plugins/references/

# 全プラグイン数を確認
grep -c "^|" kuroco-skills/skills/smarty-plugins/references/all-plugins.md
```

## トラブルシューティング

### プラグインがドキュメントに含まれない

- PHPファイルに`@plugin_description`タグがあるか確認
- ファイル名が正しい形式か確認（例: `function.sendmail.php`）
- `legacy/`ディレクトリは除外されます

### カテゴリに表示されない

- `generate_docs.php`の`$categories`配列にプラグイン名を追加
- プラグイン名が正確か確認（例: `sendmail`、`api_internal`）

## 関連ファイル

- **生成スクリプト**: `Kuroco-opendev/nfs/lib/smarty/plugins/generate_docs.php`
- **出力先**: `kuroco-skills/skills/smarty-plugins/references/`
- **メインSkill**: `kuroco-skills/skills/smarty-plugins/SKILL.md`
