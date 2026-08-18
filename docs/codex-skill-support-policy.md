# Codex 対応方針

## 目的

Kuroco Skills の既存スキルを Claude Code と Codex の双方から利用できるようにする。製品ごとに同じ内容を複製せず、`skills/` を唯一の正本として保守する。

## ディレクトリと命名

- 既存の `skills/<skill-name>/` を共有スキルの正本とする。
- Codex がリポジトリスキルを検出できるよう、`.agents/skills/kuroco-<skill-name>` から正本へ相対シンボリックリンクを張る。
- リンク名は各 `SKILL.md` の frontmatter にある `name` と一致させる。
- Codex 専用の複製スキルや、ファイル名末尾が `-codex.md` のスキルは作らない。

## Codex 用メタデータ

- 各共有スキルに `agents/openai.yaml` を置く。
- `default_prompt` では `$kuroco-<skill-name>` を明示する。
- `agents/openai.yaml` は Codex の表示・呼び出し用メタデータであり、共有の作業手順は `SKILL.md` に置く。
- Claude Code 向け ZIP には `agents/openai.yaml` を含めない。Claude Code のスキル動作は `SKILL.md` を基準に回帰確認する。

## フロントエンド実装先の選択

共通の入口は `kuroco-frontend-integration` とし、実装先固有の詳細は次の reference に分離する。

- `references/kuroco-front.md`
- `references/codex-sites.md`

### Claude Code

- ユーザーから別の指定がなければ KurocoFront を使用する。
- KurocoFront と Codex Sites の選択質問は行わない。

### Codex

- 新規構築では、データ・API・認証・セキュリティの設計後、フロント実装前に KurocoFront と Codex Sites を比較してユーザーに選んでもらう。
- 既存サイトの変更では現在のホスティング先を維持し、移行依頼がない限り再選択しない。
- Codex Sites の機能、共有範囲、API 接続可否は変化し得るため、実行時に利用可能な Sites スキルと現在の製品仕様を確認する。
- 特権トークン、サーバー側秘密情報、書き込み権限、複雑な認証が必要な場合、Codex Sites から実 API へ接続しない。モックのみで試すか KurocoFront を選ぶ。

比較時には少なくとも次を説明する。

| 観点 | KurocoFront | Codex Sites |
| --- | --- | --- |
| 主用途 | 継続運用する公開サイト・Webアプリ | 試作、短期検証、ChatGPTワークスペース内レビュー |
| 仕様安定性 | Kuroco の運用機能として扱う | 変化が速いため実行時確認が必要 |
| API・認証 | Kuroco連携を前提に設計可能 | 現在の制約と秘密情報要件を都度確認 |
| 公開範囲 | サイト要件に合わせて公開 | ワークスペース内に限定される場合に便利 |

## パスの可搬性

- スキル内のファイルは、その `SKILL.md` があるディレクトリからの相対位置で参照する。
- `${CLAUDE_SKILL_DIR}` など特定クライアントだけが提供する変数に依存しない。
- シンボリックリンク経由でも、単体 ZIP で展開しても同じ参照が成立する構成にする。

## 検証方針

- 全 `SKILL.md` をスキル validator で検証する。
- `.agents/skills/` の全リンクが存在し、正本を解決できることを検証する。
- 全 `agents/openai.yaml` の必須表示項目と `$skill-name` を検証する。
- Claude Code の plugin validator と ZIP 生成を検証する。
- Claude Code 向け ZIP に `agents/openai.yaml` が含まれないことを検証する。
- Claude Code、Codex新規構築、Codex既存サイト変更の3経路で、フロント選択条件を文面レビューする。
