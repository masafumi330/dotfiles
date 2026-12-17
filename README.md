# macOS dotfiles

Orca、Zsh、Starship、Neovim を使う macOS 開発環境の設定です。

## 移行状況

chezmoi から mise への移行中です。現在の構成は chezmoi の適用対象にしないでください。
mise による配置と初期構築タスクは未実装です。進捗と手順案は [移行計画](MIGRATION.md) にまとめています。

## ディレクトリ構成

設定ファイルはリポジトリ直下からホームディレクトリと同じ構成で管理します。

| パス | 用途 |
| --- | --- |
| `Brewfile` | Homebrew の導入対象（移行中） |
| `.zshrc` | Zsh 標準補完、fzf、ghq、Starship |
| `.gitconfig` | Git と ghq の共通設定 |
| `.markdownlint.yaml` | Markdown の検査ルール |
| `.config/` | Neovim、gwq、Starship |
| `.claude/` | Claude Code の設定、ステータス表示、スキル |

端末固有の設定は `~/.gitconfig.local` と `~/.zshrc.local` に置きます。
Claude Code は管理対象のファイルだけを配置し、認証情報や履歴は端末に残します。
