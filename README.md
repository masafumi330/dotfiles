# macOS dotfiles

Orca、Zsh、Starship、Neovim を使う macOS 開発環境の設定です。

## 移行状況

chezmoi から mise への移行中です。現在の構成は chezmoi の適用対象にしないでください。
mise による配置と言語管理を実装しました。初期構築タスクは未実装です。進捗と手順案は [移行計画](MIGRATION.md) にまとめています。

## ディレクトリ構成

設定ファイルはリポジトリ直下からホームディレクトリと同じ構成で管理します。

| パス | 用途 |
| --- | --- |
| `mise.toml` | ホームへのリンク先を定義 |
| `.config/mise/config.toml` | Go 1.27 系と Node.js 26 系 |
| `.zprofile` | ログイン時の Homebrew 初期化 |
| `Brewfile` | Homebrew の導入対象（移行中） |
| `.zshrc` | Zsh 標準補完、fzf、ghq、Starship |
| `.gitconfig` | Git と ghq の共通設定 |
| `.markdownlint.yaml` | Markdown の検査ルール |
| `.config/` | Neovim、gwq、Starship |
| `.claude/` | Claude Code の設定、ステータス表示、スキル |

端末固有の設定は `~/.gitconfig.local`、`~/.zprofile.local`、`~/.zshrc.local` に置きます。
Claude Code は管理対象のファイルだけを配置し、認証情報や履歴は端末に残します。

## 設定の配置

Homebrew と `mise dot` 対応の mise が必要です。検証には mise 2026.12.9 を使用しました。
リポジトリ直下で設定を確認してから実行します。

```sh
mise trust
mise dot diff
mise dot apply --dry-run
```

初回の dry-run で、未配置の `~/.config/mise/config.toml` が信頼されていないという警告が出る場合があります。
配布元の `.config/mise/config.toml` とリンク先を確認してください。

既存ファイルがあれば適用前にリポジトリ外へ退避し、必要な設定を引き継ぎます。

- Git の user.name と user.email は `~/.gitconfig.local` に移します。
- ログイン時の端末固有の PATH や AWS 設定は `~/.zprofile.local` に移します。Node.js は mise で管理するため、nvm の初期化は引き継ぎません。
- 対話シェル固有の設定は `~/.zshrc.local` に移します。

```sh
mise dot apply
mise dot status
mise install
```

Orca で新しいログインシェルを開き、`go version`、`node -v` を確認します。
指定した系列内で更新するには `mise upgrade go node` を使います。個別のプロジェクトではその mise.toml を優先します。
