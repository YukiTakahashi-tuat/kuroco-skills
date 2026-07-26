# Kurocoドキュメント インデックス

このフォルダにはKuroco公式ドキュメントが格納されています。

## クイックリファレンス（目的別）

### API・エンドポイント設定
| ファイル | 説明 |
|----------|------|
| `tutorials/configure-endpoint.md` | エンドポイントの作成・設定方法 |
| `reference/endpoint-settings.mdx` | エンドポイント設定項目の詳細リファレンス |
| `reference/filter-query.md` | フィルタークエリの書き方 |
| `reference/api-cache.md` | APIキャッシュの設定 |
| `management/api-security.md` | APIセキュリティ（認証方式、CORS等） |
| `management/api-list.md` | API一覧画面の使い方 |

### 認証・ログイン
| ファイル | 説明 |
|----------|------|
| `tutorials/login.md` | ログイン機能の実装 |
| `tutorials/signup.md` | 会員登録の実装 |
| `tutorials/setting-up-registration-form.md` | 登録フォームの設定 |
| `tutorials/how-to-use-password-reminder.md` | パスワードリマインダー |
| `tutorials/implementing-two-step-verification-on-login-form.mdx` | 二段階認証 |

### フロントエンド統合
| ファイル | 説明 |
|----------|------|
| `tutorials/beginners-guide.md` | Kurocoビギナーズガイド |
| `tutorials/integrate-kuroco-with-nuxt.mdx` | Nuxt.js/Next.jsでコンテンツ表示 |
| `tutorials/integrate-login.md` | フロントエンドでのログイン実装 |
| `tutorials/corporate-sample-site-to-ssg.md` | SSG対応 |

### コンテンツ管理
| ファイル | 説明 |
|----------|------|
| `tutorials/adding-a-topics.md` | コンテンツ定義の作成 |
| `management/content-structure-topics.md` | コンテンツ構造の説明 |
| `management/content-structure-topics-group.mdx` | コンテンツ定義の設定 |
| `tutorials/bulk-upload-in-csv.md` | CSVでの一括アップロード |
| `reference/uploading-files-using-the-api.md` | APIでのファイルアップロード |

### バッチ処理・自動化
| ファイル | 説明 |
|----------|------|
| `tutorials/how-to-use-batch.md` | バッチ処理の使い方 |
| `reference/smarty-plugin.mdx` | Smartyプラグイン一覧 |
| `reference/trigger-variables.mdx` | トリガー変数 |
| `tutorials/auto-run-github-with-contents-update.md` | GitHub Actions連携 |
| `management/function.md` | カスタム処理 |

### 外部サービス連携
| ファイル | 説明 |
|----------|------|
| `tutorials/send-slack-notification-after-a-form-has-been-submitted.md` | Slack通知 |
| `tutorials/how-to-link-sendgrid.md` | SendGrid連携 |
| `tutorials/firebase.md` | Firebase連携 |
| `tutorials/how-to-connect-to-line.md` | LINE連携 |
| `management/stripe.md` | Stripe決済 |

### インフラ・セキュリティ
| ファイル | 説明 |
|----------|------|
| `kuroco_infrastructure.pdf` | Kurocoインフラ概要（GCP、セキュリティ、SLA、バックアップ） |

---

## 検索方法

### Claude CodeのGrepツールを使用（推奨）

```
# キーワードで検索（ファイルパスのみ）
Grep: pattern="エンドポイント" path="docs/"

# 内容も確認
Grep: pattern="エンドポイント" path="docs/" output_mode="content"

# 特定ディレクトリ内を検索
Grep: pattern="ログイン" path="docs/tutorials/"
```

### Bashでの検索

```bash
# キーワードで全文検索（マッチしたファイルパスを表示）
grep -rl 'キーワード' docs/

# キーワードで全文検索（マッチした行も表示）
grep -rn 'キーワード' docs/

# 特定ディレクトリ内を検索
grep -rl 'キーワード' docs/tutorials/

# 複数キーワードでAND検索
grep -rl 'キーワード1' docs/ | xargs grep -l 'キーワード2'

# 大文字小文字を区別しない
grep -rli 'api' docs/
```

---

---

## ディレクトリ構造

### tutorials/ - チュートリアル

Kurocoの各機能の使い方をステップバイステップで解説。実装手順、設定方法、サンプルコード付き。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| add-depth-to-the-comment-function.md | コメント機能に階層構造を追加する | アクティビティを利用したコメント機能で、階層構造を持ったコメントの追加とその取得方法について解説します。 |
| add-reminder-function-to-form.md | フォームにリマインダー機能を追加する | Kurocoのカスタムメンバーフィルターは柔軟な設定で対象となるメンバーを絞り込むことができます。本チュートリアルではこ... |
| adding-a-topics.md | コンテンツ定義を作成する |  |
| ai-post-processing-translation.md | コンテンツ更新時にAIで自動翻訳する | KurocoのAI自動処理機能と多言語設定を使って、日本語で入力したコンテンツを保存時にAIが翻訳し、副言語（英語など）... |
| allow-only-the-display-and-editing-of-content-created-by-same-group-members.md | 同じグループのメンバーが作成したコンテンツのみ表示・編集を可能にする | コンテンツ定義の編集権限設定で閲覧・編集可能なグループを制限することができますが、「自分と同じグループ」のような動的な設... |
| amazon-s3.md | Amazon S3と連携して、Storageにファイルを保存する |  |
| apply-css-to-a-kuroco-management-screen-with-the-plugin.md | 管理画面プラグインを使ってKuroco管理画面に任意のCSSを適用する |  |
| apply-css-to-a-kuroco-management-screen-wysiwyg-editor.md | Kuroco管理画面のWYSIWYGエディタに任意のCSSを適用する | Kuroco管理画面のWYSIWYGエディタにCSSファイルを読み込ませて任意のCSSを適用する手順を説明します。 |
| apply-vue-to-a-kuroco-management-screen-with-the-plugin.md | 管理画面プラグインを利用して、コンテンツ編集画面に任意のVueコンポーネントを適... |  |
| auto-run-github-with-contents-update.md | コンテンツの更新時にGitHub Actionsを自動実行する | このチュートリアルでは、コンテンツの更新時に GitHub Actionsを自動実行する方法を説明します |
| beginners-guide.md | Kurocoビギナーズガイド | 本チュートリアルでは初めてKurocoを利用する方向けに、フリートライアル申込からNuxt.jsを利用したサイトの表示ま... |
| building-a-membership-website-on-kuroco-from-the-sample-site-template.md | 会員制サンプルサイトをコピーして、Kurocoで会員制サイトを構築する方法 | Kuroco構築時のテンプレートとして利用できる会員制サンプルサイトをオープンソース化しました。本プロジェクトをコピーす... |
| building-a-multi-language-site.mdx | 多言語サイトを構築する | Kurocoを利用したプロジェクトで、多言語に対応したサイトの構築方法について説明します。 |
| bulk-upload-in-csv.md | CSVでコンテンツを一括更新する |  |
| bulk-upload-using-api.md | bulk_upsert APIを利用して、任意のCSVファイルをコンテンツにイン... | bulk_upsertは、複数のコンテンツを一括で更新するためのAPIオペレーションです。これを利用して、任意のフォーマ... |
| call-the-instagram-basic-display-api-from-kuroco.md | Instagram基本表示APIをkurocoから呼び出してInstagramの... | Kurocoは自由にAPIを作成でき、さらに外部のAPIにリクエストを送るプラグインを持っているため、外部システム連携に... |
| change-the-api-response-with-the-logged-in-users-information.md | ログインユーザーの情報でAPIのレスポンスを動的に変更する | ログインユーザーの情報を使用して、APIエンドポイントのレスポンスを動的に変更する方法を解説します。 |
| change-the-default-group-for-member-registration-depending-on-the-domain.md | メンバー登録時にドメインによって所属グループを変更する | Member::insert のエンドポイントはセキュリティ上、default_group_id をフロントエンドから変... |
| change-the-display-of-the-content-editing-page.md | コンテンツ編集画面の表示を変更する |  |
| claude-ai-mcp-connector-setup.md | Claude.ai での MCP コネクタの登録方法 | Claude.ai に Kuroco MCP を接続し、Kuroco のナレッジを Claude.ai から参照できるよ... |
| configure-endpoint.md | エンドポイントの設定方法 | Kurocoではエンドポイントを独自に複数作成することができます。このチュートリアルでは、エンドポイントの説明と、エンド... |
| connect-to-github-with-kuroco-front.md | GitHubからKurocoFrontへソースをデプロイする方法 | KurocoFrontへGitHubを利用したデプロイ方法を紹介します。 |
| core-web-vitals-with-kuroco.md | KurocoでできるCore Web Vitalsへの対応の進め方 |  |
| corporate-sample-site-to-ssg.md | コーポレートサンプルサイトをSSGにする | コーポレートサイトの会社概要やニュースのページなど、表示する内容をバックエンドから都度取得する必要のないページは、デプロ... |
| create-a-har-file.md | HARファイルを作成する |  |
| create-a-page-to-subscribe-and-unsubscribe-to-multiple-magazines-at-once.mdx | 複数のメールマガジンを一度に登録・解除するページを作成する | MagazineInfo::listのエンドポイントにself_onlyのパラメータを設定して利用すると自身の購読してい... |
| create-an-endpoint-that-clears-the-cache-by-content-category.md | コンテンツカテゴリ毎にキャッシュがクリアされるリストのエンドポイントを作成する | このチュートリアルでは、API::api_request エンドポイントで Topics::list をラップし、コンテ... |
| create-custom-pages-in-the-kuroco-admin-panel-using-the-admin-panel-plugin.md | 管理画面プラグインを利用して、Kuroco管理画面に任意のページを追加する | 管理画面プラグインを利用して、Kuroco管理画面に任意のページを追加します。用意されたKurocoの管理画面で対応でき... |
| creating-a-custom-function-endpoint.md | カスタム処理と紐づいたAPIエンドポイントを作成する | カスタム処理を利用することで、APIエンドポイントの標準機能だけでは実現が難しい処理を自由に追加できます。そのため、様々... |
| deepl-api-auto-translation.md | DeepL APIを使用して、主言語に入力した文章を自動で翻訳し副言語に追加する | DeepL APIを利用して、新規追加したコンテンツを自動で翻訳し副言語のコンテンツとして登録する方法を紹介します。De... |
| delete-filemanager-files-by-using-smarty-plugins.md | ファイルマネージャーのファイルを自動で削除する | ファイル操作系のSmartyプラグインを利用して、一定期間前のファイルマネージャのファイルを自動で削除する方法について説... |
| difference-between-kurocofiles-and-kurocofront.md | 画像・ファイル管理におけるKurocoFilesとKurocoFrontの使い分... |  |
| ec-api.md | ECサイト構築に必要なAPIの設定を行う |  |
| ec-front-end.md | ECサイトを作成する フロントエンドを作成する |  |
| ec-management.md | 管理画面よりECの設定を行う |  |
| ec-paygent.md | Paygentと連携するには | EC機能を利用した際に外部の決済サービスであるPaygentと連携する方法を説明します。 |
| ec-using-3d-secure-with-paygent.md | Paygentで3Dセキュアを使用する | EC機能を利用した際に外部の決済サービスであるPaygentとで3Dセキュアを利用する方法を説明します。 |
| edit-the-dashboard-view.md | ダッシュボードのウィジェットを利用して管理画面の表示を編集する | Kurocoの管理画面は通常版と簡易版の2種類があります。どちらもダッシュボードのウィジェットで表示の編集ができますので... |
| explanation-of-kuroco-sample-site.md | 会員制サンプルサイトの解説 | 本ページでは弊社がオープンソースで提供している会員制サンプルサイトをKuroco構築時のテンプレートとして利用している方... |
| expose-a-kuroco-api-with-mcp.md | Model Context Protocol (MCP) と Kuroco の連... | Kuroco が Model Context Protocol (MCP) を実装し、HTTP トランスポートを使用して... |
| figma-design-guide.md | Figma デザイン設計 ガイドライン |  |
| file-credit-and-description-information.md | ファイルにcreditとdescriptionのmeta情報を追加する | ファイルにクレジットや説明のメタデータを追加するには、ファイルマネージャのKurocoFiles(メタデータ付き) ディ... |
| firebase.md | Firebaseと連携して、Storageにファイルを保存する | Firebaseとの連携方法を解説します。Firebaseと連携することで、Kurocoからアップロードした画像や動画フ... |
| generating-ai-responses.md | AIによる回答を生成する | KurocoのAI機能では、ChatGPTのように質問に回答するAIを容易に利用できます。[AI] -> [ベクトルデー... |
| handling-a-generate-error-in-github-actions.md | GitHubActionsでgenerateに失敗した場合に、ビルドを中止しSl... |  |
| handling-a-slack-send-in-github-actions.md | GitHubActionsのビルド結果をslack-sendで通知する | このチュートリアルでは、GitHub Actionsとslack-sendを組み合わせて、ビルド結果をSlackに通知す... |
| how-to-add-new-member.md | メンバーを追加する |  |
| how-to-add-region-data.md | APIにアクセス元の国や都道府県を追加する |  |
| how-to-connect-to-line.md | LINEユーザーにメッセージを送付する | このページでは、KurocoとLINEのMessaging APIを連携し、KurocoからLINEユーザーにメッセーを... |
| how-to-connect-to-twillio.md | Twilioと連携してSMSを送信する | このページでは、KurocoとTwilioを連携し、KurocoからSMSを送信する方法を説明します。Kurocoからの... |
| how-to-connect-to-vimeo.md | Vimeoと連携して動画をアップロードする |  |
| how-to-customize-content-edit-using-vue.md | how-to-customize-content-edit-using-vue |  |
| how-to-implement-batch-function-exports-csv.md | バッチ処理を使用して、CSVで日次データを保存する | バッチ処理は時間のかかる処理や定期的に実行したい処理に使用します。今回は、日次でコンテンツをCSVに保存する処理を実装し... |
| how-to-implement-cutom-body-search.md | キーワード検索用文字列を用意する | コンテンツの項目とは別に、キーワード検索で検索対象となる文字列を用意することが可能です。今回はコンテンツに紐づいたメンバ... |
| how-to-implement-original-function-into-the-member-info-when-form-send-with-member-regist.md | フォーム送信によりメンバー登録されるユーザーのメンバー情報にフォームの回答内容を... | このチュートリアルでは、カスタム処理を利用することで、自動で登録されるユーザーのメンバー情報にフォームの回答データを追加... |
| how-to-implement-original-function-into-the-middle-of-processing-by-using-function.md | カスタム処理を利用して、コンテンツ追加時にメールを送信する |  |
| how-to-implement-original-function-into-the-postprocess.md | カスタム処理を利用して、CSV出力されるデータ構造を変更する |  |
| how-to-implement-original-validation-in-api-by-using-function.md | カスタム処理を利用して、APIに独自のバリデーションを実装する | カスタム処理とAPI前処理を使用して、APIに独自のバリデーション処理を実装する方法を解説します。この機能を利用すると、... |
| how-to-implement-original-validation-in-contents-edit-by-using-function.md | カスタム処理を利用して、コンテンツ定義に独自のバリデーションを実装する | カスタム処理とTriggerを使用して、コンテンツ追加または編集に独自のバリデーション処理を実装する方法を解説します。こ... |
| how-to-implement-ranking-with-google-analytics.md | GoogleAnalyticsのPV数を元にアクセスランキングを実装する方法 | 指定したコンテンツ定義の詳細ページのPV数を元に、過去1週間以内のアクセスランキングを表示する方法を説明します。 |
| how-to-implement-vector-search.md | あいまい検索用のベクトルテンプレートを用意する | コンテンツをベクトルデータに変換することで、あいまい検索を実装できます。検索キーワードとベクトルデータ化されたコンテンツ... |
| how-to-invite-new-member.md | メンバーを招待する |  |
| how-to-link-google-analytics.md | Google Analytics連携方法 |  |
| how-to-link-sendgrid.md | SendGrid連携方法 | KurocoではSendGridと連携することで、問い合わせへの返信や、システムからの通知のメールを、任意のメールアドレ... |
| how-to-make-new-group.md | 社内ネットワークからアクセスした場合のみスーパーユーザーとなるグループを作成する | 「グループ」にIPアドレス制限を設定すると、設定したIPアドレスからアクセスした場合にのみ権限が付与されるグループを作成... |
| how-to-make-thumb-from-pdf.md | バッチ処理を利用し、PDFの1ページ目をサムネイル画像にする | コンテンツでPDFを登録した際に、PDFの1ページ目を自動でサムネイル画像にする方法を説明します。 |
| how-to-only-display-comments-that-are-addressed-to-a-specific-user.md | アクティビティ機能で、特定ユーザーにしか見れないコメントを残す | ここでは、アクティビティでコメントを残すエンドポイントで、特定のユーザーに向けたコメントを追加する方法を説明します。特定... |
| how-to-optimize-kuroco-usage-costs.md | Kuroco利用料の最適化 | Kuroco利用料が高くなった時に確認すべき項目と、APIリクエスト削減、キャッシュ比率向上、KurocoFront容量... |
| how-to-overwrite-request-for-api-main-process-by-using-function.md | カスタム処理を利用して、APIのメイン処理に渡すリクエスト値を書き換える | カスタム処理とAPI Pre-processingを使用して、APIのメイン処理に渡すリクエスト値を書き換える方法を紹介... |
| how-to-register-subscribers-on-magazine.md | 配信の購読者を登録する | 配信の購読者を登録する方法を説明します。購読者は配信毎に設定され、配信送付の際のあて先に利用します。 |
| how-to-setup-google-maps.mdx | 自身のサイトにGoogle Mapを埋め込む | このページでは、Google Mapを自身のサイトに埋め込む方法を説明します。 |
| how-to-use-batch.md | Kurocoのバッチ処理を利用する | バッチ処理とは、一定時間ごとに実行される処理です。kurocoでは15分毎、30分毎、1時間毎、毎日のいずれかの頻度でバ... |
| how-to-use-ckeditor-placeholder-feature.md | WYSIWYGエディターのプレースホルダー機能を実装する | このチュートリアルでは、WYSIWYGプレースホルダー機能、API、およびカスタム処理を使用して、複数のコンテンツにまた... |
| how-to-use-generate-pdf.md | 定期的に外部サイトのキャプチャをPDF化する | generate_pdfプラグインを利用することで、指定されたURLの画面をキャプチャし、PDFや画像形式で保存できます... |
| how-to-use-password-reminder.md | パスワードリマインダー/パスワードリセットを設定する |  |
| how-to-use-proxy-login.md | 代理ログイン機能の使い方 | Kurocoの代理ログイン機能を使って、管理者が別のメンバーとしてログインする方法を説明します。設定方法やユースケース、... |
| how-to-use-purchase-by-swagger.md | EC機能 API設定とSwagger UIを利用した動作確認の方法 |  |
| how-to-use-swagger-ui.md | Swagger UIを利用して、APIのセキュリティを確認する |  |
| how-to-use-workflow.md | 承認ワークフローを使用する | 承認ワークフローを使用することで、記事の作成と公開を分担できます。それぞれの担当者が異なる場合や、公開前に記事の内容をチ... |
| implement-a-magazine-subscription-unsubscription-form.mdx | 配信購読者の登録・停止フォームを作成する | Kurocoを利用したNuxt.jsプロジェクトで、配信機能の購読者を登録・解除するフォームを構築する方法について説明し... |
| implement-a-search-function.md | 検索機能を実装する |  |
| implement-login-with-microsoft.mdx | Microsoftを利用してOAuth認証によるSSOを実装する | KurocoをOAuthサービスプロバイダーとして使用し、Microsoftを利用したSSOを実装する（Microsof... |
| implement-reminder-and-automatic-deletion-of-members.md | 一定期間ログインの無いメンバーへのリマインドおよび自動退会機能を実装する | バッチ処理を利用して、一定期間ログインの無いメンバーに対してリマインド送付と自動退会の機能を実装します。また、ログインが... |
| implementing-oauth-sp-based-sso-front.md | SSOによるログインをフロントエンドで利用する | Kurocoでは、OAuth連携やSAML連携によるSSOの実装が可能です。対応するサービスの場合は簡単に設定ができます... |
| implementing-oauth-sp-based-sso.md | GitHubを利用してOAuth認証によるSSOを実装する | KurocoはOAuth SPの機能を持っており、SSOの実装が可能です。また、プリセットとしていくつかの外部サービスを... |
| implementing-oauth-sp-for-line.md | LINEアカウントを使用してユーザー登録を行うと同時に公式アカウントの友達登録を... | LINEアカウントを使用してKurocoにユーザー登録を行うと同時に公式アカウントの友達登録を行う方法を説明します。 |
| implementing-scim-provisioning-with-microsoft-entra-id.md | Microsoft Entra IDを使用してSCIMプロビジョニングを実装する | このチュートリアルでは、Microsoft Entra IDを使用したSCIMプロビジョニングの実装方法について説明しま... |
| implementing-sso-login-flow-in-spa.md | SPAでのSSO認証フローを実装する | Kurocoと外部IdP（Microsoft Entra IDなど）を使用して、フロントエンドSPAにおけるSSO（シン... |
| implementing-two-step-verification-on-login-form.mdx | ログイン画面に2段階認証を実装する | Kurocoのログインのエンドポイントには2段階認証を実装するためのパラメータの準備があり、Email, Authent... |
| implementing-two-step-verification-on-registration-form.mdx | 会員登録画面に2段階認証を実装する | 新規会員登録時に、ランダム6桁のワンタイムパスワード(OTP)を発行して認証させる2段階認証を実装します。 |
| import-wordpress-xml-files-into-kuroco.md | WordPressのXMLファイルをKurocoへインポートする | WordPressでエクスポートしたXMLデータ及びメディアファイルをKurocoへインポートできます。 |
| integrate-activity-comment.mdx | コンテンツにコメント機能を追加する | Kurocoを利用したプロジェクトで、アクティビティ:コメント機能の実装方法を紹介します。本チュートリアルではフロントエ... |
| integrate-kuroco-mcp-with-amazon-bedrock-agentcore.md | Kuroco MCP サーバと Amazon Bedrock AgentCore... | OAuth 2.0 の client_credentials グラントを使って、Kuroco MCP サーバを Amaz... |
| integrate-kuroco-with-nuxt.mdx | コンテンツ一覧/詳細ページを作成する | Kurocoを利用したプロジェクトで、コンテンツ定義「お知らせ」の一覧と詳細画面を表示させる方法を解説します。本チュート... |
| integrate-login-nuxt2.md | KurocoとNuxt.jsで、ログイン画面を構築する | Kurocoを利用したNuxt.jsプロジェクトで、ログイン画面の作成方法を紹介します。今回は例として、下記流れにてログ... |
| integrate-login.md | ログイン画面を構築する | Kurocoを利用したNuxt.jsプロジェクトで、ログイン画面の作成方法を紹介します。今回は例として、下記流れにてログ... |
| integrate-preview-page.mdx | プレビュー画面を構築する | Kurocoを利用したプロジェクトで、プレビューの利用方法を紹介します。本チュートリアルではフロントエンドのコードとして... |
| integrating-with-vaddy.md | VAddyと連携してAPIエンドポイントに対する自動診断を設定する。 |  |
| kuroco-ai-features-guide.mdx | Kuroco の AI 機能ガイド | Kuroco が提供する AI 機能（MCP 連携、AIエージェント、コンテンツ定義のAI自動処理、RAG・ベクトル検索... |
| kuroco-corporate-sample-site.md | コーポレートサンプルサイトを利用する | コーポレートサンプルサイトを利用する |
| kuroco-media-sample-site.md | メディアサンプルサイトを利用する | メディアサンプルサイトを利用する |
| kuroco-sample-site.md | 会員制サンプルサイトを利用する | Kurocoを試してみたいという方向けに、弊社がオープンソースで提供している会員制サンプルサイトを利用する方法を説明しま... |
| kuroco-skills-overview.md | Kuroco Skills for Claude Code の使い方 | Claude Code を使った Kuroco 開発を効率化する Kuroco Skills のインストール方法と基本的... |
| kurocofiles-directories-and-domains-usage.md | KurocoFilesディレクトリとドメインの使い分けについて | KurocoFilesの3つのディレクトリ（通常、閲覧制限付き、メタデータ付き）と3つのドメイン（API、Files、管... |
| kurocofront-app-domain-for-front-end-staging-site.md | 開発環境を作成する手順 | 独自ドメインの利用を開始すると、デフォルトで存在するhttps://サイトキー.g.kuroco-front.app を... |
| login.md | ログインする | Kurocoログイン方法を説明します。 |
| make-the-subsite-a-preview-site.md | サブサイトをプレビューサイトにする | Kurocoで作成したサブサイトに同期元の設定をすることでプレビューサイトとして利用できます。設定をすると、同期元サイト... |
| microsoft-teams-setup.md | Microsoft Teams と連携する | KurocoエージェントをMicrosoft TeamsのBotとして設定し、TeamsのチャットでBotにメッセージを... |
| notify-by-email-when-specific-items-in-the-content-are-updated.md | コンテンツの特定項目が更新されたらメールで通知する | assign_globalsのSmartyプラグインを使用すると、同一リクエスト中に呼び出されるトリガー間で共有可能なグ... |
| one-server-for-front-end-and-switch-back-end-using-site-key.md | フロントエンドを一つのサーバにして、サイトキーを使ってバックエンドを切り替える | 本チュートリアルでは企業コード（サイトキー）でバックエンドを切り替えるというB2Bアプリケーションの構築方法を説明します... |
| openai-playground-mcp-setup.md | OpenAI Playground での MCP コネクタの登録方法 | OpenAI の Playground に Kuroco MCP を接続し、Kuroco のデータを Playgroun... |
| place-a-button-to-synchronize-production-data-with-the-validation-environment.md | 本番環境のデータを検証環境に同期するボタンを設置する | Kurocoはサイト同期の機能を持っており、メインサイトやサブサイト間でデータの同期が可能ですが、実行するには通常、メイ... |
| points-to-note-after-endpoint-configuration.md | エンドポイント設定後の注意点 | エンドポイントの設定が適切にされてない場合、意図せず情報が公開されてしまう恐れがあります。エンドポイント設定後の注意点を... |
| regression-testing-before-stable-version-release-using-postman.md | Postmanを利用した正式版反映前のリグレッションテスト | 正式版の反映前後でAPIレスポンスが変化していないかを確認するため、Postmanを利用してリグレッションテストを行う方... |
| restricting-api-access-with-statictoken.mdx | 静的アクセストークンによるAPIアクセス制限の方法 |  |
| reuse-the-previously-saved-html-using-a-wysiwyg-editor.md | 事前に保存したHTMLをWysiwygエディタで呼び出す | よく使用するHTMLは事前に保存しておき、Wysiwygエディタから呼び出せます。このドキュメントでは、HTMLの保存方... |
| scheduling-updates-for-published-contents.md | コンテンツを公開したまま、指定の日時に更新する |  |
| send-a-notification-when-there-is-a-login-from-a-new-ip-address.md | 新しいIPアドレスからログインがあった場合に通知を送る | Kurocoは管理画面へのログイン履歴を取得するAPIを持っています。こちらのAPIを利用して新しいIPアドレスからログ... |
| send-chatwork-notification-after-a-form-has-been-submitted.md | お問い合わせの受信通知をChatworkで送信する | Kurocoは自由にAPIを作成でき、さらに外部のAPIにリクエストを送るプラグインを持っているため、外部システム連携に... |
| send-slack-notification-after-a-form-has-been-submitted.md | お問い合わせの受信通知をSlackで送信する | KurocoはSlackとのAPI連携機能を持っています。API連携をするとSlackのメッセージの読込及び、Slack... |
| sending-email-notifications.md | メールマガジンを送付する | 配信の機能で、簡単にメールマガジンを作成・配信することができます。配信毎に配信先を設定でき、送信日時の指定も可能です。 |
| sending-notification-messages-to-users-who-submitted-form-responses.md | フォームの回答を送付したユーザー向けに配信メッセージを送付する | Kurocoはフォームの回答を送付したユーザーを自動的にメンバー登録する機能を持っています。こちらを利用することで、セミ... |
| separating-development-and-production-environments-for-your-sample-membership-site.md | 会員制サンプルサイトで、開発環境と本番環境を分ける方法 | 開発環境と本番環境を分ける対応方法を学べます。開発環境と本番環境を分けることにより、変更や修正があった場合に本番サイトへ... |
| set-up-a-one-time-password-for-logging-into-the-kuroco-admin-panel.md | Kuroco管理画面にワンタイムパスワードを利用した2要素認証を設定する | Kuroco管理画面へのログインに、ワンタイムパスワードを利用した2要素認証の設定が可能です。ワンタイムパスワードの発行... |
| set-up-passkey-for-logging-into-the-kuroco-admin-panel.md | Kuroco管理画面でPasskeyを使用した二要素認証の設定方法 | Kuroco管理者ログインでPasskeyを使用した二要素認証を設定することができます。パスワードまたはパスワードレスと... |
| setting-up-api-field-for-current-weather-input-with-openweathermap.md | OpenWeatherMapを利用して現在の天気を入力するAPIフィールドを設定... | 本チュートリアルでは、APIフィールドの例として、OpenWeatherMapのWeather APIにリクエストを送り... |
| setting-up-dynamic-options-using-master.md | マスタ形式を使って動的に変化する選択項目を設定する | このチュートリアルではマスタ形式の項目を使用して、動的に変化する選択項目を設定する方法について説明します。 |
| setting-up-inquiry-forms-with-confirmation-page.mdx | フォーム画面(確認ページ付)を構築する | Kurocoを利用したプロジェクトで、入力内容の確認ページを含んだフォームの作成方法を紹介します。本チュートリアルでは、... |
| setting-up-inquiry-forms.mdx | フォーム画面を構築する | Kurocoを利用したプロジェクトで、フォームの利用方法を紹介します。 |
| setting-up-json-field.md | サブ項目(JSON)を使用して複雑な構造を持つコンテンツ項目を設定する | サブ項目(JSON)はコンテンツ定義に設定できる拡張項目の1つで、任意のJSON形式でデータを登録できるため、深いネスト... |
| setting-up-kurocorag.md | Kuroco RAGの設定方法 | Kuroco RAGは、外部ソースから取得した情報を使用して生成AIモデルの精度と信頼性を向上させるサービスです。Kur... |
| setting-up-pre-member-registration-form.mdx | 会員登録画面に仮登録機能を実装する | 新規会員登録時、登録メールアドレスあてに認証用のメールを送付する仮登録機能を実装します。仮登録メールのリンクから本登録画... |
| setting-up-registration-form-nuxt2.md | KurocoとNuxt.jsで、新規会員登録画面を構築する | Kurocoを利用したNuxt.jsプロジェクトで、新規会員登録画面の作成方法を紹介します。 |
| setting-up-registration-form.md | 新規会員登録画面を構築する | Kurocoを利用したNuxt.jsプロジェクトで、新規会員登録画面の作成方法を紹介します。 |
| setting-up-stubs-on-api-endpoints-using-custom-functions.md | カスタム処理を利用して、APIエンドポイントに独自のスタブを設定する | カスタム処理を使用して、APIエンドポイントに独自のスタブを設定する方法を解説します。この機能を利用すると、実際のカスタ... |
| setting-up-the-display-update-delete-screen-for-account-information.mdx | アカウント情報の表示・更新・削除画面を構築する | Kurocoを利用したNuxt.jsプロジェクトで、アカウント情報の表示・更新・削除画面の作成方法を紹介します。 |
| setting-up-twitter-integration.mdx | X（旧Twitter）と連携し、コンテンツ投稿時にXへ自動投稿する | KurocoではX（旧Twitter）と連携することで、コンテンツ投稿後にXへ自動投稿したり、APIを実行しXに投稿する... |
| setting-up-web-crawler.mdx | WEBクローラーの設定方法 | KurocoのWEBクローラー機能を使って外部WebページをクロールしKurocoのコンテンツに取り込む手順を、公式ドキ... |
| signup.md | アカウント登録する | Kurocoを利用するためにまずはアカウント登録が必要です。本チュートリアルではKurocoのアカウント登録方法を説明し... |
| splitting-the-contents-list-into-multiple-pages.mdx | コンテンツ一覧ページにページネーションを実装する | 本チュートリアルではコンテンツ一覧/詳細ページを作成するで作成したコンテンツ一覧ページにページネーションを実装する方法を... |
| starting-a-project-on-kuroco.md | Kurocoを利用したプロジェクトの進行イメージ | Kurocoを利用したプロジェクトの進行イメージについて説明します。今回は会員制社内ポータルサイトを構築する場合を想定し... |
| subscription-billing-with-stripe.md | Stripeと連携して有料会員の機能を実装する。 | KurocoとStripeを連携すると、Stripeのサブスクリプション支払い実行後、対象のユーザーを自動で特定のグルー... |
| transferring-your-domain-from-another-site-to-kuroco.md | 別サイトで使用しているドメインをKurocoに切り替える際の手順 |  |
| use-any-email-delivery-service-to-send-emails-from-kuroco-blastengine.md | Kurocoからのメール送信に任意のメール配信サービスを使用する(blasten... | トリガ「デフォルトのメール送信方法（SendGrid）を代替」を利用すると、SendGridの代わりに、blasteng... |
| use-any-email-delivery-service-to-send-emails-from-kuroco-mailchimp.md | Kurocoからのメール送信に任意のメール配信サービスを使用する(Mailchi... | トリガ「デフォルトのメール送信方法（SendGrid）を代替」を利用すると、SendGridの代わりに、blasteng... |
| using-a-custom-domain-name-on-kurocofront.md | KurocoFrontで独自ドメインを利用する手順 | KurocoFrontへ独自ドメインを適用する方法を紹介します。独自ドメインを適用するには、そのドメインに対してDNSレ... |
| using-auth0-to-implement-saml-based-sso.md | Auth0を利用してSAML認証によるSSOを実装する | Auth0を利用してSSOを実装する方法を説明します。Auth0をIdP, KurocoをSPとしたSAML認証によるシ... |
| using-category-ext-configuration.md | カテゴリ拡張設定を利用する |  |
| using-custom-member-filters.md | カスタムメンバーフィルターを利用する | カスタムメンバーフィルターを登録することで、メンバーの検索の他、ページの権限設定や、マガジンの送付先など、様々な機能で任... |
| using-gmo-trust-login-to-implement-saml-based-sso.md | GMOトラスト・ログインを利用してSAML認証によるSSOを実装する | GMOトラスト・ログインを利用してSSOを実装する方法を説明します。GMOトラスト・ログインをIdP, KurocoをS... |
| using-gsuite-to-implement-saml-based-sso.md | Google Workspaceを利用してSAML認証によるSSOを実装する |  |
| using-idaas-to-implement-azure-ad-b2c-sso.md | IDaaSを使用してMicrosoft Entra External ID（旧 ... | このチュートリアルでは、Microsoft Entra External ID（旧 Azure AD B2C）を使用した... |
| using-recaptcha-for-password-reminders.md | reCAPTCHAを利用したパスワードリマインダーを作成する |  |
| using-recaptcha.md | reCAPTCHAを利用したフォームを作成する |  |
| using-swagger-to-check-the-structure-of-data.md | Swagger UIを利用して、コンテンツのデータ構造を確認する |  |
| using-your-own-api-domain-with-kurocofront.md | KurocoFrontで独自APIドメインを利用する手順 | KurocoFrontへ独自APIドメインを適用する方法を紹介します。APIドメインを適用するには、そのドメインに対して... |
| website-performance-tuning-with-kuroco.md | Webサイトのパフォーマンス改善について |  |
| workflow-bot.md | Slackで定期的に確認をサポートするbotアプリ「KurocoWorkflow... | Slackにてメンションがついた投稿にスタンプがつけられるまで、定期的にリマインドを送るbotをKurocoにて作成しま... |

</details>

### reference/ - リファレンス

API設定項目、Smartyプラグイン、フィルタークエリ、エラーコードなどの技術リファレンス。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| api-cache.md | APIのキャッシュについて |  |
| api-convert-image.md | 画像の動的変換について |  |
| api-response-language-preference.md | APIでレスポンスされる言語の優先順位について | Kurocoで多言語の設定をしている場合、APIのレスポンスは言語毎に行われます。レスポンスされる言語は以下の優先順位で... |
| auto-login.md | Cookie認証・動的アクセストークン認証の自動ログイン |  |
| backup-data.md | バックアップ項目一覧 | Kurocoでは、サイトのバックアップが行えます。 |
| basic-syntax-kuroco-smarty.md | KurocoのSmarty基本構文 | Kurocoのカスタム処理やバッチ処理で使用するSmartyの基本構文について説明します。 |
| batch-list.md | デフォルトのバッチ処理 一覧 |  |
| cache-clear-operation.md | APIキャッシュクリアのタイミングと範囲 | Kurocoでは、キャッシュ情報を更新すべき様々なタイミングでキャッシュクリアを行なっています。 |
| constant-variables.mdx | Kurocoで利用可能な定数一覧 |  |
| control-of-grouped-and-repeated-content-items.md | グループ化・繰り返しを行ったコンテンツ項目の制御 | Kurocoでは、コンテンツ定義においてグループ化や繰り返しの設定を行うことで、柔軟なコンテンツ管理が可能です。本ドキュ... |
| ec-paymet-setting.md | EC決済方法別設定 |  |
| ec-point.md | ECポイントの仕様とポイント更新・履歴取得API | ECポイントの残高・ポイント履歴・ロット管理の仕様と、ポイント更新API（ECPoint::update）・ポイント履歴... |
| endpoint-parameters.mdx | エンドポイント 基本設定/詳細設定一覧 | API画面では、APIエンドポイントの追加/更新ができます。各エンドポイントにはその動作を制御するためのパラメータが設定... |
| endpoint-settings.mdx | エンドポイント 設定項目一覧 |  |
| error.md | APIエラーレスポンス |  |
| expiration-for-files-in-gcs-and-s3.md | GCS, S3に設定したファイルの有効期限について |  |
| filter-query.md | Filter検索のパラメータ |  |
| form-field-list.md | フォーム定義で利用できるフォーム項目一覧 |  |
| general-object-type.md | Kurocoで利用される共通Object型定義 |  |
| json-column-schema.mdx | JSON Schemaパターンサンプル | Kurocoのコンテンツ定義では、JSON型の拡張項目を使って柔軟なフォームUIを構築できます。このページでは、実際に使... |
| keyword-search-types.md | Kurocoのキーワード検索の種類 | このドキュメントでは、Kurocoで利用可能な3種類のキーワード検索（topics_keyword、full_text_... |
| kuroco-skills-detail.md | Kuroco Skills リファレンス | Kuroco Skills に含まれる 5 つのスキルそれぞれの機能、対応するキーワード、提供される情報について詳しく説... |
| limitations-in-kuroco.md | Kurocoにおける制限事項 | Kurocoのご利用における制限事項を説明します。 |
| list-of-extra-column-available-on-content.mdx | コンテンツ定義で利用できる項目設定一覧 |  |
| list-of-extra-column-available-on-member-field-settings.md | メンバー詳細設定で利用できる拡張項目一覧 | メンバー情報に登録できる項目は、デフォルトで持っている項目のほかに、メンバーの拡張項目設定で項目を追加できます。 |
| mail-variables.md | メッセージひな形に利用できる変数一覧 |  |
| management-plugin-slot.md | 管理画面プラグインで利用可能なスロット一覧 | 「管理画面プラグイン」機能で利用可能なスロットの一覧です。 |
| mcp-client-configuration-authentication-header.md | 認証ヘッダーによる MCP クライアント設定リファレンス | 認証ヘッダーを使って Kuroco の MCP エンドポイントを主要な MCP クライアントへ接続するための設定手順です... |
| mcp-client-configuration.md | MCP クライアント設定リファレンス | Kuroco の MCP エンドポイントを主要な MCP クライアントへ接続するための設定手順です。 |
| mcp-server.md | MCP サーバ リファレンス | Kuroco が提供する 2 種類の MCP サーバ（クライアント API MCP サーバ / Admin MCP サー... |
| oauth-authorization-server-openid-connect.md | OAuth Authorization ServerのOpenID Connec... |  |
| order-by-location.md | 位置情報による並び替え | 地図の項目をコンテンツを設定している場合、order_queryに並び順と緯度経度を指定することで、指定の位置からの距離... |
| post-processing.md | 後処理 | 後処理は、APIエンドポイントのメイン処理が実行された後にエンドポイントの力に対して行われるユーザー定義のカスタム処理で... |
| pre-processing.md | 前処理 | 前処理は、APIエンドポイントのメイン処理が実行される前に呼び出されるユーザー定義のカスタム処理です。設定したエンドポイ... |
| r-filter.md | 関連しているデータを条件にしたfilter機能 | ここではfilter機能で、関連しているデータを条件にして検索をする方法を紹介します。`:R(%module_name%... |
| search-function-on-kuroco-admin-panel.md | Kuroco管理画面の検索機能について | Kuroco管理画面には検索の機能がついており、コンテンツ一覧やログ一覧などの画面で検索をかけることができます。検索機能... |
| secondary-language.mdx | 副言語について | 環境設定 -> ローカライズで多言語設定を有効にするとコンテンツに副言語の登録が可能です。本ドキュメントでは副言語を登録... |
| smarty-php-function.md | KurocoのSmartyで利用可能なPHP関数 | カスタム処理やバッチ処理にてSmartyプラグイン利用できます。変数の修飾子として利用可能なPHP関数をまとめます。 |
| smarty-plugin.mdx | Smartyプラグイン |  |
| sync-site-data.md | 同期項目一覧 | Kurocoでは、親サイトと子サイト間でサイトデータを同期できます。この同期機能により、本番環境で使用しているコンテンツ... |
| trigger-email-address.md | トリガーメールアドレス |  |
| trigger-variables.mdx | カスタム処理に利用できるトリガと変数の一覧 | カスタム処理を使用して、特定の処理の途中で独自の処理を実行することができます。 |
| uploading-files-using-the-api.md | APIを使ったファイルのアップロードについて | APIを利用してファイルをアップロードする方法は、コンテンツやメンバーなどに紐づける方法と、ファイルマネージャーに直接ア... |
| variables-for-custom-function-available-in-custom-member-filters.md | カスタムメンバーフィルターで利用できるカスタム処理の変数 | api |
| waf-detection-type.md | WAF 検出タイプ |  |
| what-file-formats-does-the-file-manager-support.md | ファイルマネージャーで利用できるファイルの種類 |  |
| wysiwyg-custom-color-settings.md | WYSIWYG カスタムカラーの設定方法 | Kurocoで利用するWYSIWYGのFont ColorやFont Background Colorの色を独自に設定す... |
| wysiwyg.mdx | WYSIWYGエディタの使用方法 | KurocoのWYSIWYGエディタの使用方法を説明します。Kurocoで利用するWYSIWYGエディタは、Micros... |

</details>

### management/ - 管理画面ガイド

Kuroco管理画面の各機能（コンテンツ、メンバー、API、フォーム等）の詳細説明。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| account.md | アカウント設定 |  |
| admin-log-list.md | 管理画面ログ |  |
| ai-agent-assist.md | AIエージェントアシスト |  |
| ai-agent.md | AIエージェント |  |
| ai-dictionary.md | AI辞書 |  |
| ai-environment.md | 実行環境 |  |
| ai-models.md | AIモデル一覧 |  |
| ai-quickstart.md | クイックスタート |  |
| amazon-s3.mdx | Amazon S3 | Amazon S3の連携機能のための設定をします。 |
| amazon-ses.md | Amazon SES | Amazon SESの連携機能のための設定をします。 |
| api-analytics.md | API解析 |  |
| api-list.md | API |  |
| api-log-list.md | APIログ |  |
| api-postprocessing.md | API 後処理 |  |
| api-request-log-list.md | APIリクエストログ |  |
| api-security.md | API セキュリティ |  |
| application-log-list.md | アプリケーションログ |  |
| autologin-token-list.md | 自動ログイントークン管理 |  |
| backup.md | バックアップ |  |
| batch-log-list.md | バッチログ |  |
| batch-template.md | バッチテンプレート | バッチテンプレートでは自作したバッチ処理を確認・追加・更新できます。またバッチテンプレート編集画面からテンプレートのバッ... |
| batch.md | バッチ処理 | バッチ処理では登録されたバッチの一覧を確認できます。独自に追加したバッチテンプレートから登録されたバッチについては、タイ... |
| comment-list.md | アクティビティ |  |
| comment-module-list.md | アクティビティ定義 |  |
| constants.md | 定数 |  |
| content-structure-extensions.mdx | コンテンツ定義の拡張機能 |  |
| content-structure-topics-category-upload.md | コンテンツカテゴリアップロード |  |
| content-structure-topics-category.md | コンテンツカテゴリ |  |
| content-structure-topics-csv.mdx | コンテンツアップロード/ダウンロード |  |
| content-structure-topics-group.mdx | コンテンツ定義 |  |
| content-structure-topics.md | コンテンツ |  |
| custom-domain-tls-certificate.md | 独自ドメイン/TLS証明書 | 独自ドメイン/TLS証明書では、サイトで使用する独自ドメインとTLS証明書の設定ができます。 |
| custom-log-list.md | カスタムログ |  |
| custom-member-filter-category.md | カスタムメンバーフィルターカテゴリ | カスタムメンバーフィルターカテゴリ設定では、カスタムメンバーフィルターを利用するモジュールをカテゴリを作成して分類できま... |
| custom-member-filter.md | カスタムメンバーフィルター | カスタムメンバーフィルターでは、任意の検索条件を登録することができます。 |
| dashboard-widget.md | ダッシュボードのウィジェット |  |
| dashboard.md | ダッシュボード | KurocoはAPIファーストのHeadless CMSです。従来のCMSのようにシステムに縛られることなく、柔軟なシス... |
| default-group-settings.md | 初期グループ設定 |  |
| ec-class-edit.md | 商品規格編集 |  |
| ec-combination-edit.md | 商品規格SKU編集 |  |
| ec-combination-list.md | SKU一覧 |  |
| ec-delivery-edit.md | 販売方法設定編集 |  |
| ec-delivery-list.md | 販売方法設定 |  |
| ec-order-edit.md | 注文情報編集 |  |
| ec-order-list-abandoned.md | かご落ちリスト |  |
| ec-order-list.md | 注文一覧 |  |
| ec-paymenttype-edit.md | 支払い方法編集 |  |
| ec-paymenttype-list.md | 支払方法設定 |  |
| ec-point-edit.md | ポイント編集 |  |
| ec-point-history.md | ポイント履歴 |  |
| ec-point-list.md | ポイント一覧 |  |
| ec-premium-member-plan-edit.md | 有料会員プラン編集 |  |
| ec-premium-member-plan-list.md | 有料会員プラン一覧 |  |
| ec-product-download.md | SKUデータダウンロード |  |
| ec-product-edit.md | 商品設定 |  |
| ec-product-group-list.md | SKU設定一覧 |  |
| ec-product-list.md | 商品一覧 |  |
| ec-regular-member-list.md | 定期購入者一覧 |  |
| ec-regular-product-delivery.md | 配送処理 |  |
| ec-regular-product-edit.md | 定期購入管理 |  |
| ec-regular-product-list.md | 定期購入一覧 |  |
| ec-sale-ranking.md | 売上ランキング |  |
| ec-sale-total.md | 売上集計 |  |
| ec-serial-code-download.md | クーポンコード ダウンロード |  |
| ec-serial-code-group-edit.md | クーポンコード設定編集 |  |
| ec-serial-code-group-list.md | クーポンコード設定 |  |
| ec-serial-code-history.md | クーポンコード履歴 |  |
| ec-serial-code-list.md | クーポンコード一覧 |  |
| ec-serial-code-upload.md | クーポンコード アップロード |  |
| ec-shipping-data-search.md | 売上/配送管理 |  |
| ec-shopmaster-edit.md | 店舗情報設定 |  |
| ec-sku-setting.md | SKU設定 |  |
| ec.md | ECメインメニュー |  |
| email-template.md | メッセージひな形 |  |
| extra-information.md | 拡張項目設定 | メンバーの拡張項目を設定では、標準の項目以外の項目をメンバーの情報に追加できます。 |
| file-manager.mdx | ファイルマネージャー |  |
| firebase.md | Firebase |  |
| form-copy.md | フォームコピー |  |
| form-field-settings.md | フォーム項目設定 |  |
| front-log-list.md | KurocoFrontログ |  |
| function-category.md | カスタム処理カテゴリ |  |
| function.md | カスタム処理 |  |
| github.md | GitHub |  |
| google-analytics.md | Google Analytics |  |
| group-download.md | グループダウンロード |  |
| group-upload.md | グループアップロード |  |
| group.md | グループ |  |
| img-log-list.md | KurocoFilesログ |  |
| inquiry-answer.md | 回答 |  |
| inquiry-basic-settings.mdx | フォーム基本設定 |  |
| inquiry-forms.md | フォーム一覧 |  |
| inquiry-report.md | レポート |  |
| inquiry-send-mail.md | メール送信 |  |
| js-log-list.md | JavaScriptログ | JavaScriptログではJavaScriptのログを確認できます。 |
| kuroco-front-settings.md | KurocoFront設定 |  |
| kurocorag-log-list.md | KurocoRAGログ |  |
| line.md | LINE | LINEの連携機能のための設定をします。 |
| localize.md | ローカライズ |  |
| log-management.md | ログ管理 |  |
| login-log-list.md | ログインログ |  |
| mail-log-list.md | メールログ |  |
| management-plugin.md | 管理画面プラグイン |  |
| management-screen.mdx | 管理画面 |  |
| master.md | マスタ |  |
| member-analysis.md | メンバー解析 |  |
| member-download.md | メンバーダウンロード |  |
| member-invite.md | メンバー招待 |  |
| member-upload.md | メンバーアップロード |  |
| member.md | メンバー |  |
| microsoft-teams.md | Microsoft Teams |  |
| new-member-settings.md | メンバー詳細設定 |  |
| notification-basic-settings.md | 配信 基本設定 |  |
| notification-list.md | 配信一覧 |  |
| notification-message-editor.md | 配信 メッセージ作成 |  |
| notification-messages.md | 配信メッセージ |  |
| notification-subscribers.md | 配信 購読者一覧 |  |
| notification-tracking.md | トラッキング | 配信のトラッキングを確認できます。 |
| pre-members-upload.md | 仮メンバーアップロード |  |
| pre-members.md | 仮メンバー |  |
| recaptcha.md | reCAPTCHA |  |
| registration-conditions.md | 新規メンバー登録条件 |  |
| search.md | 検索 |  |
| secret.md | シークレット |  |
| sendgrid-log-list.md | SendGridログ | SendGridのログを確認できます。 |
| sendgrid.md | SendGrid |  |
| site-list.mdx | サイト一覧 |  |
| site-payment.md | 請求情報 | 請求情報では請求に関する情報の確認と、クレジットカードの登録ができます。 |
| site-settings.md | サイト管理 |  |
| slack.md | Slack |  |
| smarty-log-list.md | Smartyエラーログ |  |
| spider-list.mdx | WEBクローラー |  |
| sso-idaas-sp.md | IDaaS SP |  |
| sso-oauth-idp.md | OAuth Authorization Server |  |
| sso-oauth-sp.md | OAuth SP |  |
| sso-saml-idp.md | SAML IdP |  |
| sso-saml-sp.mdx | SAML SP |  |
| sso-scim-sp.md | SCIM SP |  |
| stripe.md | Stripe | Stripeの連携機能のための設定をします。 |
| tag-category.md | タグカテゴリ |  |
| tag-list.md | タグ一覧 |  |
| tag-upload.md | タグアップロード |  |
| tag.md | タグ |  |
| template.md | フォームテンプレート |  |
| temporary-member.md | 期限付き一時メンバー |  |
| twilio.md | テキスト メッセージ(SMS) |  |
| twitter.mdx | X | X（旧Twitter）連携機能のための設定をします。 |
| usage.md | 利用状況 | KurocoはAPIファーストのHeadless CMSです。従来のCMSのようにシステムに縛られることなく、柔軟なシス... |
| vaddy.md | VAddy |  |
| vector-data.md | ベクトルデータ |  |
| vimeo.md | Vimeo |  |
| wordpress.md | WordPress | WordPressでエクスポートしたXMLデータ及びメディアファイルをKurocoへインポートできます。 |
| workflow-tags.md | ワークフロータグ |  |
| workflow.mdx | 承認ワークフロー |  |
| wysiwygtemplate.md | WYSIWYG専用テンプレート |  |

</details>

### faq/ - よくある質問

よくある質問と回答。トラブル解決のヒント。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| a-on-premises-version-availability.mdx | オンプレミス版の提供はありますか？ | AWSのご利用を前提とした、ISMAP対応のプライベートSaaS版での構築プランを準備しております。 |
| about-profile-api.mdx | profile APIの役割について | profile APIは会員制サイトでログインしているかどうかのチェックをするのに利用できるAPIとなっております |
| add-all-information-on-the-content-selected-in-the-relational-data-selection-to-the-response.mdx | 関連情報選択で選択したコンテンツの全情報をレスポンスに追加するにはどうしたら良い... | レスポンスされた関連情報のIDから対象のコンテンツの情報を取得して、エンドポイントのレスポンスに追加するカスタム処理を作... |
| after-linking-with-sendgrid-url-in-email-is-replaced.mdx | SendGridと連携後、メール内のURLが勝手に置換されてしまいます。直せます... | SendGridの設定で、クリックトラッキングが有効になっていると、招待メール等に表示されるサイトURLが下記のような表... |
| api-usage-fees-for-custom-processing.mdx | カスタム処理で呼び出したAPIの利用料について教えてください | APIにリクエストを送った場合は、カスタム処理から内部的にAPIを利用した場合でも、キャッシュされていないAPI、もしく... |
| are-there-any-restrictions-on-using-kurocofront.mdx | KurocoFrontの利用に制限事項はありますか | KurocoFrontにアップロードするファイルには制限事項があります。例えば、サーバーサイド側でのプログラムは動作しま... |
| are_the_kuroco_service_redundant.mdx | Kurocoサービスのサーバーは冗長化されていますか？ | Kurocoは Google Cloudの機能を利用して冗長化されております。また、フロントエンドシステムからのAPIア... |
| can-I-use-single-sign-on-using-oauth.mdx | OAuthを使用したシングルサインオンはできますか | はい、KurocoはOAuthを使用したシングルサインオンの利用可能です。 |
| can-I-use-single-sign-on-using-saml.mdx | SAML認証を使用したシングルサインオンを利用できますか | はい、KurocoはSAML認証を使用したシングルサインオンを利用可能です。 |
| can-i-access-kurocofront-through-a-proxy-server.mdx | KurocoFrontをProxy Serverを通して別のサーバーから使うには... | https://bar.example.com/foo/ で https://bar.g.kuroco-front.ap... |
| can-i-access-the-operational-logs-of-the-admin-panel.mdx | 管理画面の操作ログは確認できますか？ | オペレーション -> ログ管理 -> 管理画面ログで、ログの確認が可能です。 |
| can-i-add-a-_lang-parameter-for-sub-language-in-the-preview-function.mdx | プレビュー機能で副言語の場合に_langのパラメータを付与できますか? | コンテンツ定義編集の「プレビューの対象とするページのURL」の項目で、?_lang={$smarty.request._... |
| can-i-add-a-button-to-open-the-public-url-from-the-content-edit-screen.mdx | コンテンツ編集画面に公開URLを開くボタンを追加できますか？ | コンテンツ定義詳細設定のJavaScript、もしくは項目設定カスタムテンプレートで設定可能です。設定例は以下を参照して... |
| can-i-add-or-update-workflow-content-via-api.mdx | APIでのコンテンツ更新・追加時にワークフローは利用できますか？ | 可能です。コンテンツの内容と合わせて、approvalflow_idで承認ワークフローのidをPOSTしてください。 |
| can-i-adjust-the-appearance-of-the-admin-panel.mdx | 管理画面の見た目をカスタマイズできますか？ | 管理画面内の見た目に関しては、以下の内容が可能となっています。 |
| can-i-attach-files-from-other-content-structure-via-filemanager.mdx | 画像(FileManagerにアップロード)を利用してアップロードしたファイルを... | はい、ファイル(ファイルマネージャーから)を使用して他のコンテンツでアップロードしたファイルをコンテンツに添付できます。 |
| can-i-attach-inquiry-files-to-notification-emails.mdx | お問い合わせに添付されたファイルを通知メールに添付できますか？ | ファイルの容量やスパム判定回避の問題があり、メールへのファイル添付は現在対応されておりません。ダウンロードリンクの付与で... |
| can-i-cancel-the-trigger-after-updating-the-content-in-the-case-of-a-csv-upload.mdx | コンテンツの更新後のトリガをCSVアップロードの場合にキャンセルできますか？ | webhookの送信は編集画面から更新したときにだけ有効にして、CSVアップロードで更新した場合はトリガの実行をキャンセ... |
| can-i-change-parent-site.mdx | 親サイトの変更はできますか？ | ユーザー側では変更できません。ご希望の場合は調整いたしますので、以下の情報をフォームよりご連絡ください。 |
| can-i-change-the-content-owner.mdx | コンテンツの所有者を変更できますか？ | CSVアップロード時にmember_id列を更新することで、コンテンツの所有者を変更できます。この操作はスーパーユーザー... |
| can-i-change-the-default-status-of-a-form.mdx | フォームのデフォルトのステータスを変更できますか？ | デフォルトでは0のステータスが設定されます。変更したい場合はInquiryMessage::sendのassign_st... |
| can-i-change-the-expiration-date-of-the-preview-token.mdx | プレビュートークンの有効期限を変更できますか | 定数の設定で対応可能です。「RCMS_API_PREVIEW_TOKEN_LIFESPAN」をセットして値に希望の秒数を... |
| can-i-change-the-password-character-limits.mdx | パスワードの最大・最小文字数を変更できますか | 環境設定 -> サイト管理の「パスワード最小文字数」「パスワード最大文字数」で変更できます。 |
| can-i-change-the-senders-email-address.mdx | メール配信の際の送信元のメールアドレス「noreply@kuroco-mail.... | はい、SendGridと連携することで送信元メールアドレスの変更が可能です。SendGridと連携すると、メールアドレス... |
| can-i-change-the-session-timeout-duration.mdx | セッションの有効期限は変更できますか？ | 環境設定 -> 管理画面の「セッション有効期限」で変更できます。 |
| can-i-change-the-time-selection-interval-for-the-publication-settings.mdx | コンテンツ公開日時の設定で、時間の選択間隔を変更できますか？ | コンテンツの公開日時の設定は、[定数]の設定で変更可能です。 |
| can-i-continue-to-use-my-current-site-url-in-kuroco.mdx | 現在利用しているサイトURLをKurocoでも利用できますか？ | URLに関しては、フロントエンド側の実装に依存します。そのため、現在のURLをkurocoでも利用できるかは、フロントエ... |
| can-i-create-a-search-function.mdx | サイト内全文検索機能は実装できますか？ | サイト内検索には２通りの方法があります。「Kurocoのfilter機能を利用する」「別サービスを利用する」 |
| can-i-create-content-in-the-secondary-language-only.mdx | 主言語のコンテンツを作らずに、副言語のコンテンツだけを作ることはできますか？ | Kurocoでは主言語・副言語のセットで多言語のコンテンツの編集ができるようになっています。そのため副言語は主言語よりも... |
| can-i-create-xmlsitemap-with-kuroco.mdx | KurocoでXMLsitemapは作成できますか | 現状では、XMLsitemap(sitemap.xml)を自動で作成する機能は用意しておりません。XMLsitemapは... |
| can-i-customize-my-thank-you-e-mail.mdx | お礼メールをカスタマイズできますか？ | フォーム基本設定の「お礼メール送信」の箇所に以下のように記載をすることでカスタマイズ出来ます。また、Smartyでの記述... |
| can-i-customize-the-display-of-tables-on-the-conten-editing-screen.mdx | カスタムテンプレートの使い方を教えてください。 | コンテンツ定義の設定で、テンプレート編集の項目にHTMLを記述することで、対象の項目を任意のHTMLに置き換えることがで... |
| can-i-customize-the-items-displayed-in-the-content-list.mdx | コンテンツ一覧に表示する項目をカスタマイズできますか？ | 一覧ページから設定する方法とトリガーを設定する方法の2通りがあります。要件に応じてご対応ください。 |
| can-i-deploy-kurocofront-without-using-github.mdx | GitHubを使用せずにKurocoFrontにデプロイできますか？ | デプロイ用の全ファイルが圧縮されたZIPファイルのURLをKurocoに通知すると、そのZIPファイルをダウンロードして... |
| can-i-disable-password-reuse.mdx | 過去のパスワードを利用できないようにする設定はできますか？ | 環境設定 -> サイト管理の「過去のパスワードは利用できない」に数字を入れることで、利用できない世代の設定ができます。 |
| can-i-display-my-site-on-custom-domain-without-www.mdx | 独自ドメインでwwwなしでもサイト表示できますか？ | Kuroco管理画面でリダイレクトドメインの設定をすると、設定したドメインからフロントエンドドメインへのリダイレクトが可... |
| can-i-display-the-site-on-my-own-server-without-using-kuroco-front.mdx | Kuroco Frontを使わずに自身のサーバーでサイトの表示をできますか？ | 利用できます。Kuroco は API のみを提供していますので、アプリケーションをホスティングするサーバーはお好きなも... |
| can-i-freely-modify-the-order-of-the-content-list.mdx | コンテンツ一覧の並び順を、任意の順序に変更できますか？ |  |
| can-i-import-tls-certificates-into-frontend-servers-provided-by-diverta.mdx | フロントエンドサーバーにKurocoFrontを利用する場合で、特定の証明書を使... | 基本的には、フロントエンドサーバーにKurocoFrontを利用する場合、TLS証明書はディバータで準備します。ただしご... |
| can-i-include-weekday-information-in-a-date.mdx | 日付に曜日の情報を持たせられますか？ | 後処理の出力変換リストで対応できます。 |
| can-i-migrate-to-kuroco-without-changing-existing-urls.mdx | Kurocoへの移行時に既存記事のURLを変えずに移行できますか？ | Kurocoへの移行時に既存記事のURL（例：/blog/12345/）を変えずに移行することは可能です。移行記事にはs... |
| can-i-modify-the-display-of-the-content-editor-screen.mdx | コンテンツ編集画面の表示を変更できますか？ | コンテンツ定義ごとに、[コンテンツ定義編集]の「CSS」や「JavaScript」を利用して、編集画面の表示を調整できま... |
| can-i-move-content-to-another-content-group.mdx | コンテンツを作るコンテンツ定義を間違えてしまいました。コンテンツを他のコンテンツ... | 「コンテンツ定義１」で作成したコンテンツを、「コンテンツ定義２」へ移動するといった動作は出来ません。 |
| can-i-obtain-the-date-and-time-stamp-at-different-points-in-smarty.mdx | Smartyで、7日前の日付を取得することはできますか？ | 可能です。dateのSmartyプラグインを利用してください。 |
| can-i-obtain-the-users-ip-address.mdx | ユーザーのIPアドレスを取得できますか？ | カスタム処理で{$smarty.server.REMOTE_ADDR}を使用し、エンドポイントに紐づけると、APIリクエ... |
| can-i-output-a-preview-page-with-kurocofront.mdx | Kurocofrontでプレビュー用のページを出力できますか？ | PRを作って/kuroco stageとコメントするとプレビュー用のデプロイが実行されます。 |
| can-i-prevent-sources-entered-into-the-wysiwyg-editor-from-being-automatically-converted.mdx | WYSIWYGエディタに入力されたソースが自動変換されないように出来ますか？ | WYSIWYGエディタに入力されたソースが自動変換される現象は、使用しているエディタ(CKEditor)側の仕様に起因し... |
| can-i-request-additions-or-modifications-to-the-specifications-or-functions.mdx | 仕様や機能について、追加や改修を依頼することはできますか？ | Kurocoは機能追加、改善のご要望を承っています。実装をお約束できるものではありませんが、まずは現状でのご希望の機能・... |
| can-i-schedule-batch-processing-at-specific-dates-or-weekly.mdx | バッチ処理の実行を指定の日時や週次に設定できますか？ | バッチ処理の実行タイミングを「毎日」に設定し、dateのSmartyプラグインを使い特定の条件以外は処理をスキップするこ... |
| can-i-schedule-site-to-display-maintenance-at-specific-time.mdx | 時間指定でサイトをメンテナンス表示にできますか？ | メンテナンス用の静的ファイルを設置して、時間指定でデプロイリクエストを送ることで対応できます。デプロイリクエストはKur... |
| can-i-send-a-deploy-webhook-to-external-hosting-services.mdx | KurocoFront以外のホスティングサービスにWebhookを送信できますか... | 可能です。`{api}`のSmartyプラグインを使用して、外部サービスにリクエストを送信してください |
| can-i-send-html-or-plain-text-emails-depending-on-the-recipients-environment.mdx | 受信者の環境に合わせて、送信するメールをHTMLメールにするかテキストメールにで... | 配信機能では、受信者の環境に合わせて切り替えが可能です。 |
| can-i-send-important-notifications-bypassing-newsletter-optout.mdx | 重要なお知らせを全ユーザー宛に送信したいです。メルマガ拒否フラグを無視できますか... | カスタムメンバーフィルターではメルマガ拒否フラグを無視できませんが、CSVダウンロードと購読者登録、または重要案内用の別... |
| can-i-set-a-custom-time-period-for-the-inquiry-response-date-selection.mdx | フォームの回答形態「日付」の期間を、任意の期間で設定できますか？ | 日付の西暦は、任意の期間を設定することができます。 |
| can-i-set-a-login-expiration-date.mdx | ログインの有効期限を設定することはできますか | はい、可能です。メンバー毎にログインの有効期限を設定できます。 |
| can-i-set-an-expiration-date-for-login-passwords.mdx | ログインパスワードに有効期限を設定することはできますか？ | ログインパスワードの有効期限は、[環境設定] -> [サイト管理]の「パスワードの有効期限日数設定」で設定できます。 |
| can-i-set-different-topic-group-displays-for-the-user-groups.mdx | メンバーのグループ毎に、コンテンツ定義の表示を調整できますか？ | コンテンツ定義編集の詳細設定にある「編集制限」で、どのグループに表示を許可するか設定できます。選択されなかったグループの... |
| can-i-set-initial-value-or-placeholder-fof-form-items.mdx | フォームの項目に初期値やプレースホルダーを設定できますか？ | フォーム項目設定で設定が可能です。Placeholderに任意の文字列を設定すると、入力内容がレスポンスに含まれますので... |
| can-i-set-the-public-settings-option-to-private-by-default.mdx | 「公開設定」の選択肢をデフォルトで「非公開」にできますか？ | 定数の設定で対応可能です。「DEFAULT_OPEN_TYPE」をセットして値をcloseにしてください。 |
| can-i-set-the-same-slug-as-other-content.mdx | 他のコンテンツと同じSlugを設定できますか？ | Slugは、同一サイト内で同じものを設定することができません。コンテンツグループをまたいでのチェックになるため、Slug... |
| can-i-specify-or-change-topic-ids.mdx | コンテンツのidを指定したり変更することはできますか？ | コンテンツのIDは、システム側で自動採番されます。そのため、コンテンツのIDの番号を指定したり変更することは出来ません。... |
| can-i-specify-relational-data-by-slug-when-adding-updating-content-via-api.mdx | APIによるコンテンツの追加/更新時に関連情報をslugで指定できますか | profile APIは会員制サイトでログインしているかどうかのチェックをするのに利用できるAPIとなっております |
| can-i-update-topics-files-using-bulk_upsert-api.mdx | コンテンツのbulk_upsert APIで画像・ファイル項目の更新はできますか... | コンテンツのbulk_upsert APIで画像・ファイル項目の更新は可能です。 |
| can-i-upload-topics-using-csv-files.mdx | CSVによるコンテンツのアップロードはできますか？ | CSVによるコンテンツのアップロードは可能です。 |
| can-i-use-basic-authentication-only-on-the-staging-site.mdx | ステージサイトにだけBasic認証をかけられますか？ | ステージサイトにだけBasic認証をかける場合は、ステージサイト用のkuroco_front.jsonを作成し、"bas... |
| can-i-use-basic-authentication.mdx | Basic認証は利用できますか？ | はい、Basic認証の利用可能です。kuroco_front.jsonファイルでBasic認証を設定します。 |
| can-i-use-conversion-tracking-tags.mdx | 効果測定タグ(コンバージョンタグ)は利用できますか？ | フォームの[基本設定]で、効果測定タグ(コンバージョンタグ)を設置し、フロントエンドで利用できます。 |
| can-i-use-files-and-images-of-draft-content-via-api.mdx | 下書き保存されたコンテンツのファイル・画像をそのまま利用してAPI経由でコンテン... | できます。Topics::draft_details APIのレスポンスに含まれるfile_idを、Topics::in... |
| can-i-use-kurocofiles-images-in-additional-fields.mdx | ファイルマネージャーにアップロードした画像をコンテンツの拡張項目で使用できますか... | コンテンツの拡張項目の「ファイル（ファイルマネージャーから）」を利用することで、ファイル上の画像をコンテンツの拡張項目に... |
| can-i-use-more-than-one-domain.mdx | 複数の独自ドメインを使用できますか？ | Kurocoでは、1つのサイトキーに対して1つの独自ドメインと1つのkuroco-front.appドメインをご利用いた... |
| can-i-use-more-than-one-unique-e-mail-domain.mdx | 複数の独自ドメインのメールを利用できますか？ | SendGridのアカウントを独自にご契約いただいている場合、SendGridに複数のドメインの送信元を設定が可能です。 |
| can-i-use-my-custom-domain-for-the-sender-address.mdx | メールの送信元に独自ドメインを利用するにはどうしたらよいでしょうか？ | SendGridと連携をすることで、メールの送信元に独自ドメインを利用することができます。 |
| can-i-use-nuxt-js-ssg-to-generate-pages-that-are-not-linked-in-the-page.mdx | Nuxt.jsのSSGでページ内リンクされていないページを生成することはできます... | nuxt.config.js の generate プロパティに routes のオプションを設定することでページ内リン... |
| can-i-use-nuxt-js-ssg-to-reduce-api-calls.mdx | Nuxt.jsのSSGを使用してAPIコール回数を削減できますか？ | 事前に一覧の全データをローカルに保存しておくことで、ページ内リンクされていないページを生成することが可能です。 |
| can-i-use-spaces-in-tag-names.mdx | タグ名にスペースを含めたい | タグ名にスペースを含めることはできません。タグの拡張項目（項目1〜10）にスペースを含む正式名称を登録し、フロント側では... |
| can-i-use-the-admin-panel-with-internet-explorer-11.mdx | Internet Explorer11で管理画面を利用できますか？ | Kurocoの管理画面でのInternet Explorer 11（以下 IE11）のご利用については「非推奨」とさせて... |
| can-i-use-third-party-github-applications.mdx | GitHubサードパーティ製のアプリを利用して問題ないでしょうか？ | GitHubサードパーティーアプリを利用することは問題ございません。注意点として、利用元のアプリが削除や修正されることも... |
| can-i-use-wafs-with-kuroco.mdx | KurocoでWAFを利用できますか？ | KurocoではGoogle Cloud Armorを標準導入しています。お客様側での対応は不要です。 |
| can-i-verify-the-front-nuxt-auth-template.mdx | front_nuxt_authのテンプレートを利用したいのですが、参考ドキュメン... | オープンソースで提供しているfront_nuxt_authをスムーズにご利用頂くために、会員制サンプルサイトをコピーして... |
| can-superuser-also-log-in-to-sub-sites.mdx | スーパーユーザーはサブサイトにもログインできますか？ | はい。スーパーユーザーの権限を持っている場合、サイト一覧にSSOのリンクが表示されますので、そちらからサブサイトにログイ... |
| can-the-content-registered-in-kuroco-be-used-from-multiple-sites.mdx | Kurocoに登録したコンテンツを複数のサイトから利用できますか | KurocoのAPIはセキュリティ対策として、許可されたCORS（Cross-Origin Resource Shari... |
| can-the-original-process-output-logs-for-debugging-purposes.mdx | カスタム処理でデバッグを目的としたログを出力できますか？ | カスタム処理の気になる箇所で下記のような記述を追加すると、変数の中身を確認できます。 |
| can-you-audit-my-security-checklist.mdx | セキュリティチェックシートへの記入をお願いできますか？ | IPAの「[安全なウェブサイトの作り方]のセキュリティ実装チェックリストであれば用意がございますので、そちらの提供は可能... |
| can-you-provide-tls-certificates-for-my-own-frontend-servers.mdx | フロントエンドサーバーを自前で準備する場合に、TLS証明書を準備してもらうことは... | 申し訳ございませんが、フロントエンドサーバーをお客様側で用意される場合には、TLS証明書をディバータで取得してお渡しする... |
| can-you-send-me-your-vulnerability-assessment-findings.mdx | 脆弱性検査のエビデンスを提供してもらうことはできますか？ | 申しわけありませんが、脆弱性検査のエビデンス提供はできません。脆弱性に関する調査のエビデンスが必要な場合は、ご自身で調査... |
| do-i-have-to-pay-for-sending-emails-even-if-i-use-sendgrid.mdx | メール送信の料金はSendGridと契約していても発生しますか？ | Sendgridは独自ドメインでメールを送信するため利用するものになりますので、SendGridと契約・接続していてもK... |
| do-i-need-a-production-server-separate-from-kurocos-infrastructure-to-generate-static-files.mdx | 静的ファイルをジェネレートしたい場合、Kurocoのインフラとは別のサーバーは必... | KurocoFrontという、CDNを利用した静的コンテンツホスティングサービスを用意しております。そのため、Kuroc... |
| do-i-need-an-ssl-certificate.mdx | SSL証明書は独自に取得する必要はありますか | フロントエンドサーバーにKurocoFrontを利用する場合、SSL証明書は無料で発行されます。フロントエンドサーバーを... |
| do-you-have-any-documentation-on-the-api-specification.mdx | APIの仕様に関するドキュメントはありますか？ | KurocoのAPIに関しては、多数ドキュメントのご用意があります。APIドキュメントを紹介します。 |
| does-kuroco-files-support-nuxt-image.mdx | KurocoFilesでは、Nuxt Imageはサポートしていますか？ | はい、Nuxt Imageのご利用が可能です |
| does-kuroco-use-the-japanese-or-western-calendar-system.mdx | 日付は、和暦と西暦のどちらで管理していますか？ | Kurocoでは、日付等は全て西暦で管理をしています。 |
| emails-sent-from-kuroco-are-going-to-spam-what-should-i-do.mdx | Kurocoから送信されるメールが迷惑メールになってしまいます。解決方法を教えて... | Kurocoから送信されるメールが迷惑メールになる理由は複数考えられます。原因1. SPF/DKIMレコードが設定されて... |
| filtering-api-responses-by-content-category.mdx | APIのレスポンスをコンテンツカテゴリで絞り込みたい | contents_typeのパラメータを指定して絞込みしてください。コンテンツカテゴリの親子関係を考慮する場合はcate... |
| filtering-api-responses-by-tag-category.mdx | APIのレスポンスをタグカテゴリで絞り込みたい | tag_category_idのパラメータを指定して絞込みしてください。このパラメータの指定はタグカテゴリの親子関係を考... |
| hide-other-items-based-on-the-entered-value.mdx | フォームに入力した値に応じて他の項目の表示・非表示を変更できますか？ | コンテンツ定義の詳細設定でJavaScriptを入力できますので、こちらを利用して処理を書いてください。例えば、以下のコ... |
| how-can-i-add-the-file-size-information-to-the-file-item-response.mdx | ファイルの項目でファイル容量をレスポンスに追加するにはどうしたら良いですか？ | 後処理の出力変換リストを使う方法と、後処理にカスタム処理を設定する方法があります。以下を参考に設定してください。 |
| how-can-i-change-the-content-of-the-notification-e-mail-for-each-form.mdx | フォーム毎に管理者宛通知メールの内容を変えることはできますか？ | メッセージひな形で「問い合わせ着信通知メール(管理者宛)」のテンプレートにSmartyで分岐をかけることで対応できます。 |
| how-can-i-change-the-destination-of-the-email-recipients-depending-on-the-item-choices.mdx | フォーム項目の選択肢によって管理者宛通知の宛先を変えることはできますか？ | フォームの項目設定下部にあるカテゴリを利用してください。各カテゴリに対して、選択された場合に送信される配信先メールアドレ... |
| how-can-i-deploy-with-githubactions-at-any-time.mdx | コンテンツ更新以外の任意のタイミングでGitHubActionsを使ったdepl... | 任意のタイミングでdeployを行いたい場合は、カスタム処理やバッチで{github_deploy result_var... |
| how-can-i-get-card-token.mdx | ECのAPIでカード決済を行うには？ | KurocoのECモジュールのAPIでカード決済するにはカード番号などの情報をAPIに直接渡すのでは無く、決済サービス会... |
| how-can-i-get-rss.mdx | KurocoでRSSを取得するにはどうしたら良いですか？ | バッチ処理で定期的にRSSを取得し、Kurocoのコンテンツに追加or更新することで対応が可能です。 |
| how-can-i-purchase-without-cart.mdx | カートを利用せずに直接商品を指定して購入するには？ | order_products パラメータを利用することでカート機能を利用せずに直接商品を購入することが出来ます。有料会員... |
| how-can-i-request-an-authenticated-endpoint-from-the-admin-plugin.mdx | 管理画面プラグインから認証が必要なエンドポイントにリクエストを送るにはどうしたら... | 管理画面のプラグインで、propsとして、api_key,signature,sidが渡されますので、これを使ってログイ... |
| how-can-i-response-csv-format.mdx | APIをJSON以外のフォーマットでレスポンスできますか？ | ヘッダーまたはクエリパラメータで指定可能です。デフォルトで指定されるJSONのほかに、CSVやXMLが選択できます。また... |
| how-can-i-send-a-registration-email-with-pw-information.mdx | 管理画面からメンバー登録した際にメールでパスワードを通知できますか？ | CSVファイルで且つパスワードをランダムに生成した場合に、登録されたメンバーに対してメンバー登録時に送信するメールにてパ... |
| how-do-i-calculate-my-free-limit.mdx | Kuroco利用料の無料枠の計算方法を教えてください | Kurocoのご利用には無料枠を設けており、環境設定内の利用状況にて表示されるご利用料（総額）から、無料枠分を差し引いた... |
| how-do-i-change-my-domain-name.mdx | 独自ドメインの変更方法を教えてください。 | KurocoFrontで設定した独自ドメインは、一度追加すると変更ができません。間違えて入力した場合は、弊社サポートまで... |
| how-do-i-change-the-language-of-the-admin-panel.mdx | 管理画面の言語はどこで変更できますか？ | 管理画面の言語は、管理画面トップの右側にあるアイコンから変更できます。 |
| how-do-i-check-my-browser-version.mdx | PCブラウザのバージョンの確認方法を教えてください | ブラウザのバージョンの確認方法はオフィシャルサイトの記載をご参照ください。 |
| how-do-i-clear-cached-images.mdx | 画像のURL末尾にパラメータを付与してもキャッシュがクリアされません。画像のキャ... | KurocoFilesは、画像ファイルに特定のQueryStringを追加することで画像を動的に変換する機能をもっていま... |
| how-do-i-create-a-har-file.mdx | HARファイルの作り方を教えてください | 表示が遅い等のブラウザ由来の問題が発生しているときに作成したHARファイルを調べることで、問題発生時にブラウザが生成した... |
| how-do-i-display-inquiry-numbers-in-thankyou-emails-and-notifications.mdx | お礼メールや通知メールに問い合わせNoを表示させたいのですができますか？ | フォーム編集画面より、フィールドに変数`{$inquiry_bn_id}`を記入すると、メールに問い合わせNoを表示する... |
| how-do-i-edit-the-widget-at-the-top-of-the-administration-screen.mdx | 管理画面トップページのウィジェットを編集できますか | ウィジェットの編集にはいくつかの方法があります。以下を参考に編集ください。 |
| how-do-i-fix-email-delivery-failure.mdx | メールが送信できない場合の確認方法を教えてください。 | メールが送信できない場合に確認いただきたい点をまとめました。ご確認お願いいたします。 |
| how-do-i-free-up-storage-space-for-github-artifacts.mdx | GitHubのArtifactsを格納するStorageの容量を節約したいのです... | ビルドするページが多い場合、GitHubのプランによっては容量制限がかかってしまいデプロイの際にエラーが発生する可能性も... |
| how-do-i-get-responses-from-multiple-apis-on-one-page.mdx | 1つのページで複数のAPIからのレスポンスを得たい場合はどうしたら良いですか？ | 1つのページで複数のAPIレスポンスを得る場合、下記２パターンの方法があります。 |
| how-do-i-get-sibling-topics.mdx | 記事の前後ページを取得するにはどうしたら良いですか？ | 例えば、記事詳細画面にて、ひとつ前の記事/次の記事を取得/表示したいような場合には、`central_id`を指定してリ... |
| how-do-i-handle-errors-in-smarty.mdx | Smarty エラーが発生しました。原因を教えてください。 | コンテンツ定義編集の「CSS」、ダッシュボードのウィジェット、カスタム処理編集などではSmartyを利用しているため、タ... |
| how-do-i-include-content-details-in-the-thankyou-email.mdx | 問い合わせのお礼メールに、コンテンツの情報を紐づけできますか？ | 可能です。フォーム基本設定の「お礼メール送信」にSmartyで記述してください。 |
| how-do-i-include-inquiry-details-in-the-thankyou-email.mdx | 問い合わせのお礼メールに、お客様が入力した内容を転載することはできますか？ | はい、可能です。問い合わせのお礼メールに、お客様が入力した内容を転載する2通りの方法を紹介します。 |
| how-do-i-include-user-details-in-the-thankyou-email.mdx | 問い合わせのお礼メールに、ログインユーザーの情報を転載することはできますか？ | 可能です。フォーム基本設定の「お礼メール送信」にSmartyで記述してください。 |
| how-do-i-insert-line-breaks-with-smarty-if-statements.mdx | Smartyでif文やforeachを使って記述を行なっていると、改行の出力がさ... | 下記タグの後ろにある改行はHTMLに変換される場合は削除されます。下記のように記載すると、改行されるようになります。 |
| how-do-i-obtain-tls-certificates-for-frontend-servers-provided-by-diverta.mdx | フロントエンドサーバーにKurocoFrontを利用する場合のTLS証明書の取得... | フロントエンドサーバーにKurocoFrontを利用する場合は、SSL証明書の取得もディバータで対応します。 |
| how-do-i-pay-the-kuroco-fee.mdx | Kuroco利用料の支払方法を教えてください | Kuroco利用料はクレジットカード払いとなります。 |
| how-do-i-prevent-duplicate-api-requests.mdx | APIリクエストの2重送信制御について | Kuroco APIでは想定されていない2重送信なのかどうかの判定はしておりません。その為、2重送信されるかどうかはフロ... |
| how-do-i-prevent-login-id-and-password-autofill-on-the-member-editor-screen.mdx | メンバー追加・編集画面でログインIDとパスワードの自動入力を回避する方法はありま... | 管理画面のメンバー編集画面で、E-mail、ログインID、パスワードが自動入力される現象は、各種ブラウザの「オートコンプ... |
| how-do-i-reduce-spam-inquiries.mdx | 問い合わせフォームに大量のスパムメールが届きます。対策はありませんか？ | reCAPTCHAを利用することで、悪質なスパム投稿からWebサイトを守ることができます。 |
| how-do-i-reflect-updated-ssg-contents-on-the-frontend.mdx | SSGにしています。コンテンツ更新後すぐにフロントに反映させるにはどうしたらいい... | 記事編集画面のGitHubの項目のWorkflow で、「連携する」を選択してコンテンツを更新してください。連携したGi... |
| how-do-i-restrict-pdf-access-and-download.mdx | PDFファイルの表示やダウンロードを制限する方法はありますか？ | PDFファイルのダウンロードや印刷制限のご要望はよくいただきますが、様々な方法があります。下記以外についても、確認があれ... |
| how-do-i-set-up-google-analytics-4-in-nuxtjs.mdx | Nuxt.jsでGoogleAnalytics4(GA4)をどのように設定すれば... | nuxtjs/google-gtagやnuxtjs/gtmを使う方法があります。詳しくはGoogle Analytics... |
| how-do-i-set-up-member-registration-confirmation-emails.mdx | メンバー登録後メールが届きません。設定方法を教えてください。 | メンバー登録のエンドポイントにて、「send_email_flg」にチェックが入っていない場合メールが送信されません。管... |
| how-do-i-terminate-my-contract.mdx | Kurocoの解約について | ご解約をご希望の際には、Kuroco管理画面の[環境設定]->[アカウント設定]の[サイトの削除]から手続きをお願いいた... |
| how-do-i-upload-image-and-manage-it.mdx | フロントエンドからファイルをアップロードしてコンテンツに関連づけるにはどうしたら... | フロントエンドからあるコンテンツの内容に画像などファイルを紐づけたい場合、Kurocoでは以下の3つの手順を実行してくだ... |
| how-do-i-verify-my-ssl-certificate-installation.mdx | SSL証明書がきちんと設定されているか、確認することはできますか？ | DigiCertが提供している[SSL Installation Diagnostics Tool]で、設定状況をご確認... |
| how-do-i-verify-requests-that-cannot-be-verified-with-swagger-ui.mdx | SwaggerUIで確認できないリクエストがあります。確認する方法はありますか？ | エンドポイント作成時に、カスタム処理を利用しGETクエリの内容で処理分岐させる場合、SwaggerUIでは確認できない場... |
| how-do-i-verify-responses-in-the-cdn-cache.mdx | CDNにキャッシュされたレスポンスかどうかの確認方法を教えてください | HARファイルやDeveloper toolsでHTTPレスポンスを確認します。 |
| how-do-i-verify-the-hash-responses-used-by-kurocofront.mdx | KurocoFrontでどのハッシュが利用されているかの確認方法を教えてください | HARファイルやDeveloper toolsでHTTPレスポンスを確認します。 |
| how-long-is-the-t-url-in-the-ltd-folder-valid.mdx | ltdフォルダのファイルにつくt=・・・のURLの有効期限はいくつですか？ | トークンの有効期限は15分、もしくはAPIキャッシュ期限になります。制限に関連するAPIはキャッシュ設定しないで利用する... |
| how-much-does-kuroco-cost.mdx | どのようなときに従量課金として計上されますか | Kurocoは従量課金モデルとなります。そのため、毎月ご利用分のみお支払いいただくようになります。料金体系は下記をご覧く... |
| how-to-auto-convert-iframes.mdx | Iframely自動変換を利用するには？ | Kurocoでは<oembed>のタグをIframelyで自動変換して、iframeのコードに自動変換する機能を持ってい... |
| how-to-check-for-js-errors-in-a-pc-browser.mdx | PCのブラウザでJSエラーを確認する方法を教えてください。 | ブラウザのコンソール画面より、JSエラーが発生しているかどうかを確認できます。各ブラウザのオフィシャルサイトにコンソール... |
| how-to-display-maintenance-page-except-for-specific-ip-addresses.mdx | 特定のIPアドレス以外はメンテナンスページを表示したいです | KurocoFrontのip_restricted_maintenance機能を使用して、特定のIPアドレス以外のアクセ... |
| how-to-generate-reports-using-custom-dimensions.mdx | カスタムディメンションで設定されている数値の集計結果を確認する方法はありますか？ | GoogleAnalyticsのレポート画面のセカンダリディメンションで、カスタムディメンションを選択することで集計結果... |
| how-to-get-the-number-of-contents-linked-to-each-option.mdx | 選択肢毎に紐付くコンテンツの件数を取得する方法はありますか？ |  |
| how-to-group-json-response-for-grouped-content-definition-items.mdx | コンテンツ定義編集で項目設定をグループ化したのですが、APIから返却される js... | エンドポイントの設定 > 基本設定から、ext_group を有効化すると json がグループ化されて返却されます。 |
| how-to-keep-github-actions-up-to-date.mdx | GitHub Actionsワークフローのアクションを最新バージョンに保つ方法は... | GitHub Actions ワークフローで古いバージョンのアクションを使用したままにしておくと、非推奨になった際にワー... |
| how-to-limit-form-responses-to-once-per-user.mdx | フォームの回答を1ユーザー1回までにできますか？ | 対象のユーザーが回答を送付済みか否かを判別するためのエンドポイントを作成し、そのレスポンスによってフロントエンドの表示を... |
| how-to-place-static-files.mdx | サイト内で利用している静的ファイル（画像、JS、CSSなど）はどこに配置するのが... | Kurocoでサイト運用をする場合、静的ファイルの配置場所としてKurocoFrontとKurocoFilesの2つが存... |
| how-to-reduce-artifact-file-sizes.mdx | GitHub Actionsのビルド&デプロイに時間がかかってしまいます。解決方... | GitHub Actionsのビルド&デプロイに時間がかかってしまう要因として、以下が考えられます。 |
| how-to-request-kuroco-api-from-smarty-function.mdx | カスタム処理からKurocoのAPIを呼び出せますか？ | カスタム処理からKurocoのAPIを呼び出したい場合は「api_internalプラグインを利用する」と「api_me... |
| i-changed-cors-but-it-is-not-reflected.mdx | CORS設定の変更が反映されません。 | プリフライトリクエストでチェックされたCORS（Cross-Origin Resource Sharing）は、レスポン... |
| i-did-not-receive-a-thankyou-email-what-do-i-do.mdx | フォームのお礼メールが届かないときの確認箇所を教えてください | フォームの基本設定の「お礼メール送信」で「送信する」を選択しているにも関わらず、お礼メールが届かない場合確認方法を記載し... |
| i-get-an-error-message-when-i-push-to-the-github-repository.mdx | GitHubリポジトリにpushした際にエラーが表示されます。エラー解決方法を教... | pushするファイルにGitHubActions用のymlファイルが含まれる場合、KurocoFrontにてデプロイの際... |
| i-have-a-technical-inquiry-can-i-let-a-third-party-company-communicate-directly-with-your-support-team.mdx | 技術的な問い合わせがあるのですが、他社とKurocoサポート事務局で直接やりとり... | 他社との直接のやり取りについては、対応可能か状況を確認する必要があります。 |
| i-need-to-change-contractor-or-admin-details-how-do-i-proceed.mdx | 契約者・管理者の情報を変更したいです。手続きを教えてください。 | 次の箇所の登録情報を確認し、必要に応じて更新してください。 |
| i-received-the-error--update-process-was-interrupted.mdx | 「２重送信の可能性があるので、更新をしませんでした。もう一度更新処理を行ってくだ... | コンテンツが正常に送信できていない場合にこちらのエラーメッセージが表示されます。 |
| in-what-order-are-viewing-restrictions-applied.mdx | APIリクエスト制限の優先順位について教えてください |  |
| indentation-is-reflected-as-spaces-in-custom-functions-or-message-templates.mdx | カスタム処理やメッセージひな形でインデントが空白で反映されてしまいます | カスタム処理やメッセージひな形でSmartyを使うと任意の処理を追加できて便利ですが、インデントが空白で反映されてしまう... |
| is-it-possible-to-apply-css-to-multiple-pages-using-the-admin-panel-plugin.mdx | 管理画面プラグインでCSSを複数ページに適用することはできますか？ | CSSファイルを適用するページを選択することはできませんが、ページURIの設定は前方一致になっているため、管理画面プラグ... |
| is-it-possible-to-check-if-a-batch-process-is-running.mdx | バッチ処理が起動しているか確認することはできますか？ | はい、確認可能です。オペレーション -> バッチ一覧にて、バッチ処理の機動状況が確認できます。 |
| is-it-possible-to-create-an-api-to-search-the-contents-of-pdf-files-uploaded-to-kuroco.mdx | Kuroco上にアップロードしたPDFファイルなどに含まれるテキストを検索するA... | KurocoにはPDFファイルの内容を解析する機能がないので、PDFファイルに含まれるテキスト検索はできません。しかしな... |
| is-it-possible-to-get-api-responses-for-content-registered-with-do-not-display-in-list.mdx | 「一覧に表示する > 載せない」で登録したコンテンツをAPIのレスポンスに含める... | 可能です。一覧に載せないデータも取得するためのパラメータ(get_unlisted_data)がございますので、有効にし... |
| is-it-possible-to-improve-the-display-speed-from-china.mdx | 中国からの表示速度を改善することはできますか？ | まずは、表示速度が遅い原因を確認することが大事ですが、以下の方法で改善されることがあります。 |
| is-it-possible-to-redirect-to-any-page-when-accessing-files-in-the-ltd-directory.mdx | 閲覧権限のないファイルへアクセスした場合に任意のページにリダイレクトさせることは... | 定数の設定で対応可能です。「LOGIN_URL_FOR_ LTD」をセットして、値にリダイレクト先のURLを入力してくだ... |
| is-it-possible-to-revert-the-deployed-site-to-display-a-404-error.mdx | デプロイしたサイトの表示を404に戻すことはできますか？ | index.html やその他の実際のHTMLファイルを配置せず、kuroco_front.json のみが存在する構成... |
| is-it-possible-to-set-multiple-ip-addresses-at-once.mdx | 複数のIPアドレスをまとめて設定できますか？ | 定数にIPSETS_*の名前で改行区切りのIPアドレスを設定すると、[[IPSETS_*]]で複数のIPアドレスのグルー... |
| is-it-possible-to-use-a-diverta-managed-github-repository.mdx | Diverta管理のGitHubリポジトリを使用することは可能ですか？ | 特定の条件を満たす場合、ディバータ管理のGitHubリポジトリに2アカウントまで招待が可能です。 |
| is-kuroco-ismap-compliant.mdx | KurocoはISMAP（政府情報システムのためのセキュリティ評価制度）に対応し... | パブリックSaaS版はISMAP登録済みのGCP上で動作しており、一部利用しているFastly（CDN）はISMAP未登... |
| is-there-a-limit-to-the-number-of-e-mails-i-can-send.mdx | メール配信時の件数制限はありますか。 | Kurocoの配信機能には件数制限はありません。ただし、無料利用ユーザーには1時間あたり約100通の送信制限があります。... |
| materials-on-security-measures.mdx | セキュリティ対策の資料はありますか？ | Kurocoのセキュリティ対策については、営業資料の「インフラに関するドキュメント」内「セキュリティ機能について」をご確... |
| multilanguage-content-in-downloaded-csv-file-is-garbled.mdx | CSVダウンロードした多言語のコンテンツが文字化けします | エクセルでCSVファイルを開いた際の読込形式の問題の可能性があります。UTF-8の形式でKurocoからCSVファイルを... |
| my-site-was-diagnosed-with-a-security-vulnerability.mdx | 脆弱性診断で指摘を受けたのでどうすればいいか教えてください | 脆弱性があると判定された場合には、[弊社サポート]までご連絡を頂ければ速やかに調査・対応をいたします。 |
| notification-before-static-access-token-expires.mdx | 静的アクセストークンの有効期限が切れる前に通知は届きますか？ | はい。有効期限の30日前・7日前・1日前にあたる日に、アカウント設定に登録されたメールアドレス宛へ事前通知メールが届きま... |
| permission-required-for-accessing-internal-network-which-domain-is-in-use.mdx | 社内ネットワークにアクセスするドメインの許可が必要です。どのドメインが利用されて... | kuroco_front.jsonとは、KurocoFrontoを利用するために必要なJSONファイルです。Kuroco... |
| prevent-my-webpage-from-appearing-in-search-engines.mdx | ページがGoogle等の検索に引っかからないようにしたいです。 | フロントエンド側でrobots.txtの配置や、noindexのメタタグで実装をお願いします。 |
| reloading-the-page-or-accessing-it-directly-will-result-in-404-not-found.mdx | ページをリロードしたり、URLに直接アクセスすると 404 Not Found ... | SPAの構成の場合、動的に作成したページをリロードしたりURLに直接アクセスすると、index.htmlのファイルが見つ... |
| sendgrid-log-storage-retention-content-details.mdx | SendGridに残るログの保存場所・期間・内容について教えてください | SendGridのログの保存場所・期間・内容についての情報を提供します。 |
| set-defaults-for-the-insert-api.mdx | インサートのAPIにデフォルト値を設定できますか？ | インサートのAPIで追加されるコンテンツにデフォルトの設定をするにはいくつかの方法があります。フロントエンド、前処理、ト... |
| setting-up-a-custom-domain.mdx | 独自ドメインを設定しましたがサイトが表示できません。何を確認すれば良いでしょうか... | 独自ドメインを設定したにもかかわらず、サイトが表示できない/エラーとなる場合は下記をご確認ください。 |
| the-api-returns-403-forbidden-even-though-no-restrictions-are-applied.mdx | 制限をかけていないのにAPIから403 forbidden が返ってきます | いくつかのエンドポイントはセキュリティ上、ログイン状態での利用が前提となっており、直接パブリックに利用できません。ログイ... |
| the-ordering-of-form-fields-is-not-reflected-in-the-api.mdx | フォーム項目設定の並び順がAPIに反映しません | フォームの項目を出力するcolsのレスポンスはデフォルトの出力がobjectになっています。エンドポイントの詳細設定でc... |
| unable-to-connect-to-the-api-from-iphone-or-safari.mdx | iPhoneやSafariでAPIと連携できないです。 | Cookieによる認証を利用する場合、APIドメインとフロントエンドの登録可能ドメイン（eTLD+1）が異なると、Saf... |
| what-are-some-frequently-asked-questions-about-kuroco.mdx | よくある質問を教えてください | よくあるご質問への回答になるリンクを掲載しています。 |
| what-causes-accounts-to-be-locked.mdx | ログインロックについて教えてください。 | ログインがロックされるパターンは以下の通りです。Kurocoで共通の処理でロックされた。「ログインロック機能を使う」の機... |
| what-characters-are-allowed-in-passwords.mdx | メンバー管理のパスワードに利用できる文字を教えてください | 半角文字の英語アルファベット、数字、記号をご利用になれます。下記の「利用可能な文字」をご参照ください。 |
| what-characters-can-be-used-as-email.mdx | メンバー管理のメールアドレスに利用できる文字とバリデーション仕様を教えてください | RFC準拠のメールアドレスが利用できます。Kurocoでは特定の正規表現パターンでメールアドレス検証を行います。 |
| what-environments-do-you-recommend-for-the-admin-panel.mdx | 管理画面の推奨環境を教えてください | 以下の内容はKurocoの管理画面の推奨環境です。フロントエンド側の推奨環境やアプリ、IoT等でのご利用はAPIを利用し... |
| what-file-formats-does-the-file-manager-support.mdx | ファイルマネージャーで利用できるファイルの種類を教えてください |  |
| what-is-kuroco_front_json.mdx | kuroco_front.jsonとは何ですか？ | kuroco_front.jsonとは、KurocoFrontoを利用するために必要なJSONファイルです。Kuroco... |
| what-is-kurocos-support-status-for-my-os-version.mdx | 最新のOSへの対応状況を教えてください | OS毎の対応状況は、提示をしておりません。最新のOSは弊社でも入手して検証するように心がけておりますが、もし動作不良の箇... |
| what-is-node-js-12-actions-are-deprecated.mdx | ビルドの際にNode.js 12 actions are deprecatedの... | YAMLに記載の利用モジュールのバージョンが古いと警告が表示されます。[KurocoFront]->[Github]に表... |
| what-is-the-counting-logic-behind-content-ids.mdx | コンテンツのIDが飛んでしまっていたり、1から始まっていないことがあります。コン... | コンテンツのIDは、作成順にカウントアップされます。 |
| what-is-the-default-sort-order-for-content-list.mdx | コンテンツ一覧のデフォルトの並び順は何ですか？ | コンテンツ一覧APIでorder_queryを指定しない場合のデフォルトの並び順について説明します。 |
| what-is-the-difference-between-requesting-endpoint-parameters-via-a-query-and-setting-them-in-kuroco-admin-panel.mdx | エンドポイントに送るパラメータについて、フロントエンドからクエリでリクエストする... | エンドポイントに設定するパラメータについては、「フロントエンドからクエリを付けてリクエストする」「Kurocoの管理画面... |
| what-is-the-difference-in-usage-between-slack-and-contact-form-inquiries.mdx | 問い合わせ先のslackとフォームの違いを教えてください | どちらをご利用になっていただいても構いませんが、それぞれ以下のような違いがあります。 |
| what-is-the-invoice-issue-date.mdx | 請求書の発行日を教えてください | Kuroco利用料の請求書発行日は、利用対象月の翌月3営業日内となっております。 |
| what-is-the-logic-behind-the-login-history.mdx | ログイン履歴の記録ロジックに関して教えてください | 基本的にログイン処理が入った場合に1カウントされます。オートログイン機能が有効の場合、ログイン画面を経由していなくてもロ... |
| what-is-the-maximum-size-of-files-that-can-be-uploaded.mdx | コンテンツ投稿時にアップロードできるファイルの最大容量を教えてください。 | コンテンツ投稿時にアップロードできるファイルの最大容量をご案内します。 |
| what-is-the-validity-period-for-auto-logins.mdx | オートログインの有効期間について教えてください | オートログインの有効期間は、ログイン画面で 「次回から自動的にログインする」にチェックがある状態でログインをした日時から... |
| what-is-whois.mdx | WHOISについて教えてください | WHOISとは、IPアドレスやドメイン名の登録者などに関する情報を、インターネットユーザーが誰でも参照できるサービスです... |
| what-is-your-update-schedule-like.mdx | アップデートのスケジュールを教えてください | Kurocoのアップデートについては以下のページを参照してください。 |
| what-options-are-available-for-verifying-member-passwords.mdx | パスワードの確認方法を教えてください | パスワードについてはセキュリティ対応の一環として暗号化を行っているため、メンバ―編集ページ、メンバーダウンロードでダウン... |
| what-should-I-do-if-file-updates-are-not-reflected-in-kurocofront.mdx | KurocoFrontにファイルが反映されないのですが、何をチェックすればよいで... | KurocoFrontへのファイルの反映は、基本的にGitHub Actionsを利用します。KurocoFrontへの... |
| what-should-i-do-if-i-cant-print-an-image.mdx | 画像を印刷できないときの対処方法を教えてください | 画像にメタデータが残っていると印刷できないことがあります。メタデータを除いた画像をセットしてから、再度印刷をお試しくださ... |
| what-should-i-do-if-images-are-not-displayed-in-certain-browsers.mdx | 特定のブラウザで画像が表示されないときの対処方法を教えてください | デスクトップやウィンドウ画面で拡張子を書き換えただけの画像は、ブラウザで表示されない場合があります。画像の拡張子が正しい... |
| what-should-i-do-if-the-api-is-not-working.mdx | APIが動かないです。どうしたらよいですか？ | まずは、APIへのリクエストに対してどのようなレスポンスが返ってきているかを確認してください。以下レスポンスの例を記載し... |
| what-should-i-do-in-case-of-errors.mdx | エラー発生時の確認方法を教えてください | エラーが発生したときは、まずは下記ドキュメントを参考にエラーログを確認してください。 |
| what-should-i-take-note-of-when-building-a-multilanguage-site.mdx | 多言語サイトを構築する際に気をつけることを教えてください | Kurocoでは多言語サイトを簡単に構築できるようになっていますが、以下のような点に注意して構築をしてみてください |
| what-types-of-domains-does-kuroco-use.mdx | Kurocoで利用するドメインの種類について教えてください | Kurocoで利用するドメインは４種類あります。各ドメインと、独自ドメインへの利用可否をまとめましたのでご確認ください。 |
| what-urls-cannot-be-used.mdx | 使用できないURLを教えてください | 使用できないドメインはありません。ただし、日本語ドメインはブラウザに依存するため、弊社ではご利用を推奨しておりません。 |
| what-vulnerability-diagnostic-and-assessment-services-do-you-provide.mdx | 脆弱性診断・検査に関して教えてください | アプリケーション開発時には情報処理推進機構(IPA)の「安全なウェブサイトの作り方」などを参照しながら、セキュリティに気... |
| when-are-cached-kurocofiles-cleared.mdx | KurocoFilesのキャッシュはいつクリアされますか？ | KurocoFilesのCDNキャッシュは、ファイルがアップロードや削除がされるとそのフォルダ内のファイルを対象にクリア... |
| where-can-i-find-a-list-of-api-error-messages.mdx | APIのエラーメッセージ一覧はありますか？ | 下記のリファレンスページに、APIリクエスト時に発生するエラーの一覧をまとめておりますのでご参照ください。 |
| where-can-i-find-the-manual-for-smarty.mdx | Smartyのマニュアルはありますか？ | Smartyについては、[Smartyマニュアル]をご参照ください。 |
| which-authority-issues-the-tls-certificates.mdx | TLS証明書の認証局を教えてください | TLSサーバー証明書の認証局はLet’s Encrypt になります。 |
| who-updates-and-manages-the-tls-certificates.mdx | TLS証明書の更新や管理は誰が行うのか教えてください | TLS証明書取得用のDNSレコードが有効であれば、Kurocoが自動的に更新します。KurocoのTLS証明書はLet’... |
| why-are-counter-field-values-not-updated.mdx | カウンター項目の値が更新されません | カウンター項目は、パフォーマンス向上のためにコンテンツデータとは別に値を管理しています。同期されるまでの間、表示用の値と... |
| why-do-I-sometimes-see-nonexistent-data-in-past-articles-after-modifying-the-content-structure.mdx | コンテンツ定義の設定を変更した後で、過去の記事を表示すると、存在しないデータが入... | コンテンツの更新履歴は、コンテンツ定義編集やコンテンツカテゴリの更新履歴と連動していません。そのため、更新履歴で過去の記... |
| why-does-postal-code-validation-allow-letters.mdx | 郵便番号のバリデーションで文字が通るのはなぜですか？ | 郵便番号のバリデーションは、海外の郵便番号に対応するため文字列も許可されています。日本の郵便番号のフォーマットに制限する... |
| why-is-the-trigger-called-twice-after-content-update.mdx | コンテンツ更新後のトリガが二重に呼ばれるのはなぜですか？ | トリガの処理内に自身のトリガの実行条件を満たす処理を書いた場合、つまり、トリガのループを作る処理を書いた場合にトリガが2... |
| why-kuroco-does-not-include-includesubdomains-in-hsts.mdx | KurocoのStrict-Transport-Security(HSTS)ヘッ... | Kurocoでは、HSTSヘッダーにincludeSubDomainsディレクティブを意図的に付与していません。これは、... |

</details>

### about/ - Kurocoについて

Kurocoの概要、料金プラン、制限事項、用語集など。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| about-kuroco.md | Kurocoについて | KurocoはAPIファーストのHeadless CMSです。従来のCMSのようにシステムに縛られることなく、柔軟なシス... |
| disaster-recovery.md | 災害対策（DR） | Kurocoのマルチアベイラビリティゾーン（マルチAZ）構成と、リージョン規模の災害に備えたディザスタリカバリ（DR）対... |
| how-do-i-terminate-my-contract.mdx | Kurocoの解約について | ご解約をご希望の際には、Kuroco管理画面の[環境設定]->[アカウント設定]の[サイトの削除]から手続きをお願いいた... |
| how-much-does-kuroco-cost.mdx | どのようなときに従量課金として計上されますか | Kurocoは従量課金モデルとなります。そのため、毎月ご利用分のみお支払いいただくようになります。料金体系は下記をご覧く... |
| jamstack-architecture.md | Jamstackのアーキテクチャパターン | Jamstackでは、「SPA」「SSG」「SSR」「ISR」の4つにアーキテクチャを分けることができます。それぞれの違... |
| jamstack-resources.md | Jamstackを学ぶためのリソース | Jamstackをより深く学ぶのに役立つコンテンツを紹介します。 |
| jamstack-website.md | Jamstackと一般的なWebサイトの違い | 一般的なWebサイトとJamstackサイトの大きく異なる点は、WebブラウザがWebサイトを訪問してから表示されるまで... |
| jamstack.md | Jamstackについて | Jamstackとは、静的なHTMLをベースとして、必要に応じて動的にコンテンツを取得し、Webサイトを書き換えるWeb... |
| kurocofront.md | KurocoFrontについて | KurocoFrontは、CDNを利用した静的コンテンツホスティングサービスです。独自ドメイン、TLS証明書やBasic... |
| paid-support.md | 有償サポート | 30日毎の定額制で無制限に利用できる有償サポートをご用意しております。有償サポートに申し込むことにより、より迅速かつ詳細... |
| partners.md | Kuroco パートナープログラム | Kurocoパートナープログラムにご参加いただいたパートナー様には、当社よりKurocoご利用希望のお客様のご紹介や、K... |
| sales.md | 資料 | Kurocoに関する営業時に利用できる資料をまとめています。社内での確認やお客様へのご提案などにご活用ください。 |
| security.md | セキュリティ | Kurocoではクラウドネイティブに構築されておりセキュリティに配慮した設計を行っております。 |
| service_request.md | 関連サービスに関するご契約 | Kurocoのご利用はオンライン上の申し込み画面で完結しますが、これに付随して有償サポートや優先実装などをご依頼いただく... |
| support.md | サポート | Kurocoのサポート体制について。Kurocoドキュメント、Slackコミュニティー、お問合せ先のご連絡。有償サポート... |
| what-is-a-headless-cms.md | ヘッドレスCMSとは？国産の開発者が語る背景、メリット、デメリット、従来のCMS... | ヘッドレスCMSはAPIファーストで設計されているバックエンド型のCMSのことです。従来のCMSにあるようなUI管理機能... |
| why-jamstack.md | Jamstackの利点と欠点 | JamstackによるWebサイト実装に関する利点および欠点を、「セキュリティ」「スケール」「パフォーマンス」等の観点か... |

</details>

### troubleshooting/ - トラブルシューティング

エラー解決、問題診断のためのガイド。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| before-sending-your-inquiry.md | よくあるお問い合わせ | 本ドキュメントではKurocoを利用するにあたり、よくお問い合わせ頂く内容をまとめました。サイトを構築する中で、想定の動... |
| contact-guidelines.md | お問い合わせのしおり | お問い合わせ頂いたお客様をスムーズなサポートにつなげるため、お問い合わせ頂く際にご留意いただきたいポイントをまとめていま... |

</details>

### update/ - アップデート情報

リリースノート、新機能、ロードマップ。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| kuroco-roadmap.md | Kuroco リリースロードマップ | Kuroco リリースロードマップ |
| release-note-2022-10-17.md | 2022.10.17 リリースノート | 2022年10月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2023-01-17.md | 2023.01.17 リリースノート | 2023年1月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2023-04-17.md | 2023.04.17 リリースノート | 2023年4月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2023-07-14.md | 2023.07.14 リリースノート | 2023年7月14日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2023-10-16.md | 2023.10.16 リリースノート | 2023年10月16日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2024-01-17.md | 2024.01.17 リリースノート | 2024年1月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2024-04-17.md | 2024.04.17 リリースノート | 2024年4月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2024-07-16.md | 2024.07.16 リリースノート | 2024年7月16日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2024-10-17.md | 2024.10.17 リリースノート | 2024年10月17日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2025-01-15.md | 2025.01.15 リリースノート | 2025年1月15日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2025-04-21.md | 2025.04.21 リリースノート | 2025年4月21日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2025-07-24.md | 2025.07.24 リリースノート | 2025年7月24日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2025-10-20.md | 2025.10.20リリースノート | 2025年10月20日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2026-01-15.md | 2026.01.15リリースノート | 2026年1月15日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2026-04-22.md | 2026.04.22 リリースノート | 2026年4月22日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| release-note-2026-07-15.md | 2026.07.15 リリースノート | 2026年7月15日のアップデートで、Kuroco正式版に反映した内容を紹介します。 |
| roadmap-kuroco-version.mdx | Kurocoのバージョン管理について | Kurocoのバージョンアップのタイミングと、それぞれのバージョンの想定された利用方法について説明します。 |

</details>

### information/ - お知らせ

Kurocoからの公式お知らせ、メンテナンス情報。

<details>
<summary>ファイル一覧を展開</summary>

| ファイル | タイトル | 説明 |
|----------|----------|------|
| 2023-05-02.md | 2023-05-02 |  |
| 2023-05-22.md | 2023-05-22 |  |
| 2023-05-26.md | 2023-05-26 |  |
| 2023-06-20.md | 2023-06-20 |  |
| 2023-06-20_2.md | 2023-06-20 |  |
| 2023-07-07.md | 2023-07-07 |  |
| 2023-09-22.md | 2023-09-22 |  |
| 2023-09-26.md | 2023-09-26 |  |
| 2023-10-04.md | 2023-10-04 |  |
| 2023-11-09.md | 2023-11-09 |  |
| 2023-11-16.md | 2023-11-16 |  |
| 2023-12-27.md | 2023-12-27 |  |
| 2023-12-28.md | 2023-12-28 |  |
| 2024-02-19.md | 2024-02-19 |  |
| 2024-03-30.md | 2024-03-30 |  |
| 2024-04-01.md | 2024-04-01 |  |
| 2024-07-19.md | 2024-07-19 |  |
| 2024-11-18.md | 2024-11-18 |  |
| 2025-02-03.md | 2025-02-03 |  |
| 2025-02-27.md | 2025-02-27 |  |
| 2025-04-22.md | 2025-04-22 |  |
| 2025-10-09.md | 2025-10-09 |  |
| 2025-11-26.md | 2025-11-26 |  |
| 2026-01-27.md | 2026-01-27 |  |
| 2026-02-24.md | 2026-02-24 |  |
| 2026-07-06.md | 2026-07-06 |  |

</details>

---

## 同期情報

| 項目 | 値 |
|------|-----|
| 同期日時 | 2026-07-27 08:23:29 |
| ソース | front_kuroco_document_site (i18n/ja, commit 0fc07119) |
| 総ファイル数 | 644 |

**次回同期**: 1ヶ月以上経過したら再同期を推奨
