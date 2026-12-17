## Init

[Homebrew](https://brew.sh/ja/) をインストールし、案内に従って `brew shellenv` を実行する。

```sh
brew install mise
git clone https://github.com/masafumi330/dotfiles.git ~/src/dotfiles
cd ~/src/dotfiles
mise trust
mise dot diff
```

配置先に既存の設定があれば退避する。個人設定は `~/.gitconfig.local`、`~/.zprofile.local`、`~/.zshrc.local` に移す。

```sh
mise run setup
mise run check
exec zsh -l
```

## Update

`~/src/dotfiles` で変更する。

- **ツールの追加** — `Brewfile` に `brew "名前"` または `cask "名前"` を追記する。
- **言語の追加・バージョン変更** — `.config/mise/config.toml` の `[tools]` を編集する。
- **設定の変更** — リンク済みのファイルを直接編集する。新しい設定ファイルは `mise.toml` の `[dotfiles]` に追加する。

ツールやリンクを追加・変更したら、再適用する。

```sh
mise run setup
mise run check
```

## Remove

`~/src/dotfiles` で対象の定義と実体を削除する。

- **Homebrew** — `Brewfile` から該当行を削除し、`brew uninstall <名前>` を実行する。Cask は `brew uninstall --cask <名前>` を使う。
- **mise** — `.config/mise/config.toml` から該当行を削除し、他のプロジェクトでも使わない版だけ `mise uninstall <名前>@<バージョン>` で削除する。
- **設定ファイル** — 先に `mise dot unapply <配置先>` でリンクを解除し、次に `mise.toml` の該当行と不要な元ファイルを削除する。
