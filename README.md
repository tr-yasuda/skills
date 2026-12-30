# skills

## Codex CLI での自動選択

依頼に合うスキルが選ばれないときは、名前と一緒に説明文もモデルに渡して試せます。

```bash
codex --disable omit_skill_descriptions
```

毎回説明文を渡すには、`~/.codex/config.toml` の `[features]` に `omit_skill_descriptions = false` を設定します。
説明文の分だけ入力トークンが増えます。

明示指定専用の `clean-worktrees`、`eval-skill`、`improve-instructions`、`multi-scan`、
`propose`、`shape-up`、`swarm`、`threat-model`、`tower`、`unslop-code` は、
この設定でも自動選択の候補に載りません。依頼に `$propose` のようにスキル名を含めてください。

## リリース

`skills/` の変更を main に push・マージすると、検査の成功後に GitHub Release を自動作成します。
バージョンの更新・タグ作成・公開には [release-it](https://github.com/release-it/release-it) を使います。
バージョンは初回が `v0.1.0`、以降は既存の最大の `vX.Y.Z` タグから patch を1つ上げます。
リリースのタグは、その push のコミットを指します。リリースノートは GitHub が生成します。
`skills/` 以外の変更だけではリリースしません。

main の push は同時に1件ずつ処理し、後続の push で実行を取り消しません。GitHub の待機上限は100件です。
検査や公開に失敗した場合は、Actions の Checks を再実行してください。
同じコミットのリリースがすでに存在する場合は、重複作成をスキップします。

## 開発環境

対応環境は x86-64 Linux・ARM64 Linux・Apple Silicon Mac です。
Nix の flakes を有効にした環境で、次を実行します。

```bash
nix develop path:./nix
pnpm install --frozen-lockfile
```

Node.js と pnpm、Nix と GitHub Actions の検査ツールは Nix で固定しています。
文章・JavaScript・TypeScript の検査ツールは `pnpm-lock.yaml` で固定しています。
Git の SHA-256 形式でも開発環境に入れるよう、Nix の定義だけを `path:./nix` から読み込みます。

direnv を使う場合は、このリポジトリで `direnv allow` を実行します。
`.envrc` を変更した場合も、その内容を確認してから許可し直してください。

未確認のブランチや PR に切り替える前に、`direnv deny` で自動読み込みを止めてください。
切り替え後に `.envrc` と `nix/` の定義・lockfile を確認し、信頼できる内容なら `direnv allow` を実行します。

## 検査と整形

| コマンド                     | 用途                                        |
| ---------------------------- | ------------------------------------------- |
| `pnpm lint:text`             | 日本語の括弧・連続語・冗長表現を確認        |
| `pnpm lint:md`               | Markdown の見出し・リスト・リンクなどを確認 |
| `pnpm lint:spell`            | 英単語・技術用語の綴りを確認                |
| `pnpm lint`                  | JavaScript・TypeScript を oxlint で確認     |
| `pnpm lint:actions:syntax`   | Actions の構文を確認                        |
| `pnpm lint:actions:security` | Actions の危険な設定を確認                  |
| `pnpm format:check`          | Nix 以外の整形状態を確認                    |
| `pnpm lint:nix`              | Nix の整形状態を確認                        |
| `pnpm format`                | oxfmt で Nix 以外を整形                     |
| `pnpm format:nix`            | nixfmt で Nix を整形                        |
| `pnpm security:audit`        | 開発用依存を含めて既知の脆弱性を確認        |

CI は検査ごとにステップを分け、失敗した検査をステップ名から確認できるようにしています。
ローカルでも、確認したい対象のコマンドを個別に実行してください。

括弧の閉じ忘れなどはエラーにし、冗長表現は警告にしています。

`.editorconfig` でエディターと整形ツールの改行・インデントを揃えています。
Markdown の末尾2空白による改行は、エディターの自動削除から除外しています。

## 依存の更新

```bash
pnpm update --latest
```

更新後は「検査と整形」にある検査コマンドを個別に実行してください。

依存は公開から7日以上経った版を選び、公開日時が不明な場合も導入を止めます。
インストール時スクリプトは、未承認のものがあれば処理を止めます。
必要な場合は処理内容を確認し、`allowBuilds` に対象のパッケージと版を限定して許可してください。
cooldown と公開元の信頼性確認に通っても、依存が安全だと保証されるわけではありません。

セキュリティ修正を7日以内に導入する必要がある場合は、修正内容を確認したうえで
`minimumReleaseAgeExclude` に特定の版だけを追加し、理由を残してください。
検査を通すためだけに待機期間やスクリプト制限を無効にしないでください。

pnpm を更新するときは、`nix/pnpm.nix` の `version` と3環境分の配布物の `hash`、
`package.json` の `engines.pnpm` と `packageManager` を合わせて更新します。
更新後は Nix の開発環境で `pnpm --version` を実行し、指定した版と一致することを確認してください。
GitHub が依存を読み取れる1文書の lockfile を保つため、pnpm 自身による版の自動切り替えは使いません。
依存のインストールは pnpm の版が合わなければ失敗します。Nix の開発環境から実行してください。

Actions の参照を変更した場合は、GitHub に認証済みの環境で lockfile を更新します。

```bash
pnpm actions:lock
pnpm actions:verify
```

更新後は「検査と整形」にある検査コマンドを個別に実行してください。

変更した Action の公開元・リリース・コミットを確認し、workflow と lockfile を一緒にレビューしてください。
