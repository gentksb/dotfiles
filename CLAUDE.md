# Project Structure

macOS (zsh) 専用の私用dotfiles管理リポジトリ。`install.sh`がエントリーポイント。仕事用のWSL2 (Ubuntu) 設定は別リポジトリ（dotfiles-work）で管理しており、このリポジトリにOS分岐は持たせない。

## ディレクトリ・ファイル構成

| パス         | 説明                                                                                |
| ------------ | ----------------------------------------------------------------------------------- |
| `install.sh` | セットアップスクリプト。Homebrew導入→パッケージインストール→dotfileシンボリックリンク作成を行う |
| `Brewfile`   | Homebrewパッケージ定義（CLI/cask両方）                                              |
| `.zshrc`     | zsh設定（Homebrew初期化、プロンプト、エイリアス、ツール連携）                       |
| `.config/`   | XDG準拠アプリの設定ディレクトリ（git, ccstatusline）                                |
| `.github/`   | GitHub Actions CI ワークフロー定義（macOSランナーでinstall.shを実行）               |
| `.claude/`   | Claude Code のユーザー設定（シンボリックリンク対象外）                              |

## gitignore運用

安全性のため、一旦すべてのファイルをignoreリストに追加し、必要なものだけを明示的に除外する方式を採用しています。これにより、機密情報や誤ってコミットしたくないファイルがリポジトリに含まれるリスクを減らしています。新しい管理対象ファイルを追加する際は、`.gitignore` の `### not ignore ###` セクションに追加してください。

## 仕組み

- `install.sh` はリポジトリ直下の `.??*` パターンのファイル/ディレクトリを `$HOME` にシンボリックリンクする（`.git`, `.github`, `.claude` は除外）
- `Brewfile` 経由で `brew bundle` を実行する
- CI環境（`CI=true`）ではcaskアプリと macOS 26 以降が必要な `container` のインストールをスキップ

## コンテナ

コンテナ操作は macOS ネイティブの `container` コマンドを使う。
