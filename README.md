# skills

人間が読み、保守できる skill を作るためのリポジトリです。

## 開発環境

Nix の flakes を有効にした環境で、次を実行します。

```bash
nix develop path:./nix
pnpm install --frozen-lockfile
pnpm check
```

Node.js と pnpm、Nix と GitHub Actions の検査ツールは Nix で固定しています。
文章・JavaScript の検査ツールは `pnpm-lock.yaml` で固定しています。
Git の SHA-256 形式でも開発環境に入れるよう、Nix の定義だけを `path:./nix` から読み込みます。

direnv を使う場合は、このリポジトリで `direnv allow` を実行します。
`.envrc` を変更した場合も、その内容を確認してから許可し直してください。

## 検査と整形

| コマンド              | 用途                                        |
| --------------------- | ------------------------------------------- |
| `pnpm check`          | lint・整形状態・既知の脆弱性をまとめて確認  |
| `pnpm lint:text`      | 日本語の括弧・連続語・冗長表現を確認        |
| `pnpm lint:md`        | Markdown の見出し・リスト・リンクなどを確認 |
| `pnpm lint:spell`     | 英単語・技術用語の綴りを確認                |
| `pnpm lint:js`        | JavaScript・`.mjs` などを oxlint で確認     |
| `pnpm lint:actions`   | Actions の構文と危険な設定を確認            |
| `pnpm format`         | oxfmt と nixfmt で整形                      |
| `pnpm security:audit` | 開発用依存を含めて既知の脆弱性を確認        |

括弧の閉じ忘れなどはエラーにし、冗長表現は警告にしています。
警告を直すときも、推測を事実に変えたり、必要な条件を削ったりしないでください。
文体・句読点・文章の長さは強制しません。

lint は、説明の重複や判断に必要な情報の欠落を判定できません。
skill の作成・変更時は、依頼と根拠を読み直し、次を確認してからレビューに出してください。

- 前置きや言い換えが増えただけの箇所を削る。
- 誰が、どの条件で、何をするのかを明示する。
- 根拠・例外・停止条件を残す。不明な情報は推測で補わない。

`.editorconfig` でエディターと整形ツールの改行・インデントを揃えています。
Markdown の末尾2空白による改行は、エディターの自動削除から除外しています。

## 依存の更新

```bash
pnpm update --latest
pnpm check
```

依存は公開から7日以上経った版を選び、公開日時が不明な場合も導入を止めます。
インストール時スクリプトは、未承認のものがあれば処理を止めます。
必要な場合は処理内容を確認し、`allowBuilds` に対象のパッケージと版を限定して許可してください。
cooldown と公開元の信頼性確認に通っても、依存が安全だと保証されるわけではありません。

セキュリティ修正を7日以内に導入する必要がある場合は、修正内容を確認したうえで
`minimumReleaseAgeExclude` に特定の版だけを追加し、理由を残してください。
検査を通すためだけに待機期間やスクリプト制限を無効にしないでください。

pnpm の版は `nix/pnpm.nix` と `package.json` の指定を合わせて更新します。
GitHub が依存を読み取れる1文書の lockfile を保つため、pnpm 自身による版の自動切り替えは使いません。
版が合わない場合は処理を止めるので、Nix の開発環境から実行してください。

Actions の参照を変更した場合は、GitHub に認証済みの環境で lockfile を更新します。

```bash
pnpm actions:lock
pnpm actions:verify
pnpm check
```

変更した Action の公開元・リリース・コミットを確認し、workflow と lockfile を一緒にレビューしてください。
