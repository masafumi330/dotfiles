# macOS dotfiles

Orca、Zsh、Starship、Neovim を使う macOS 開発環境の設定です。

## 移行状況

chezmoi から mise への移行中です。現在の構成は chezmoi の適用対象にしないでください。
初期構築と確認には mise のタスクを使います。実機での検証項目は [移行計画](MIGRATION.md) にまとめています。

## ディレクトリ構成

設定ファイルはリポジトリ直下からホームディレクトリと同じ構成で管理します。

| パス | 用途 |
| --- | --- |
| `mise.toml` | ホームへのリンク先と setup・check タスクを定義 |
| `.config/mise/config.toml` | Go 1.27 系と Node.js 26 系 |
| `.zprofile` | ログイン時の Homebrew 初期化 |
| `Brewfile` | Homebrew の導入対象 |
| `.zshrc` | Zsh 標準補完、fzf、ghq、Starship |
| `.gitconfig` | Git と ghq の共通設定 |
| `.markdownlint.yaml` | Markdown の検査ルール |
| `.config/` | Neovim、gwq、Starship |
| `.claude/` | Claude Code の設定、ステータス表示、スキル |

端末固有の設定は `~/.gitconfig.local`、`~/.zprofile.local`、`~/.zshrc.local` に置きます。
Claude Code は管理対象のファイルだけを配置し、認証情報や履歴は端末に残します。

## 新しい Mac での初期構築

### 1. Homebrew と mise を用意する

Command Line Tools がなければ `xcode-select --install` を実行し、完了を待ちます。
[Homebrew 公式サイト](https://brew.sh/)の手順で Homebrew を導入し、表示された `brew shellenv` のコマンドを現在のシェルで実行します。

```sh
brew install mise
mise dot --help
git clone https://github.com/masafumi330/dotfiles.git ~/src/dotfiles
cd ~/src/dotfiles
```

### 2. 配置先を確認する

リポジトリ直下で `mise.toml` と `Brewfile` を確認してから実行します。タスクの検証には mise 2026.12.9 を使いました。

```sh
mise trust
mise dot diff
mise dot apply --dry-run
```

初回の dry-run で、未配置の `~/.config/mise/config.toml` が信頼されていないという警告が出る場合があります。
配布元の `.config/mise/config.toml` とリンク先を確認してください。

既存ファイルがあれば適用前にリポジトリ外へ退避し、必要な設定を引き継ぎます。

- Claude Code の `~/.claude/settings.json` はテーマなどの差分を確認し、ローカルの設定を退避します。
- Git の user.name と user.email は `~/.gitconfig.local` に移します。
- ログイン時の端末固有の PATH や AWS 設定は `~/.zprofile.local` に移します。Node.js は mise で管理するため、nvm の初期化は引き継ぎません。
- 対話シェル固有の設定は `~/.zshrc.local` に移します。

設定の配置は一括で取り消されません。競合で停止した場合も `~/.config/mise/config.toml` が先に配置されていることがあります。
`mise dot status --verbose` で状況を確認し、競合を解消してから再実行してください。

### 3. 一括導入して確認する

```sh
mise run setup
mise run check
```

`setup` は Brewfile の不足分を導入し、設定をリンクしてから Go と Node.js をインストールします。
既存パッケージの一括更新や削除は行いません。失敗したら原因を解消して再実行できます。
手動で入れた Orca と Homebrew が競合した場合は、強制上書きを避け、アプリの導入方法を確認してください。

`check` は Homebrew の導入状況、リンクの状態、Zsh の構文、Go・Node.js・Neovim の起動を検査します。
不足があっても残りの検査を続け、失敗した項目があれば最後に終了コード 1 を返します。

Orca で Hack Nerd Font を選び、新しいログインシェルを開きます。
`go version`、`node -v`、`mysql --version` を確認し、Neovim の初回同期と各アプリの認証を済ませます。

## 更新

リンク先のファイルは Git の更新時に内容が変わります。ローカルの変更を確認してからリポジトリ直下で実行します。

```sh
git pull --ff-only
mise dot diff
mise run setup
mise run check
```

Go と Node.js を指定した系列内で更新するには `mise upgrade go node` を使います。個別のプロジェクトではその mise.toml を優先します。
