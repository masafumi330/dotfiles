# macOS 開発環境の移行計画

新しい Mac で Homebrew と mise を用意し、このリポジトリから `mise run setup` を実行すれば、Orca で Zsh・Starship・Neovim を使って Go と Node.js の開発を始められる状態を目指す。Phase 5 の検証中。既存機への適用は未完了。

## 管理の分担

| 管理元 | 対象 |
| --- | --- |
| リポジトリ直下の mise.toml | `[dotfiles]` に配布元と配置先を列挙。setup と check のタスクを定義 |
| 直下の Brewfile | mise 自身、CLI、GUI アプリ、フォント。初回から clone 先のファイルを使う |
| ~/.config/mise/config.toml | Go 1.27 系と Node.js 26 系。リポジトリから配置し、どこでも使えるようにする |
| 各開発プロジェクト | mise.toml で Go・Node.js を上書き。TypeScript はプロジェクトの devDependencies と lockfile を優先し、ビルドはその npm script で実行 |
| Neovim | LazyVim と lazy-lock.json を継承。gopls、goimports、gofumpt、Prettier などは既存の Mason 設定を優先 |
| マシン固有 | 認証情報、SSH 鍵、Orca のセッション、~/.zshrc.local は配布対象外 |

Go はパッチ版、Node.js はマイナー版とパッチ版の更新を許容する。Homebrew は必要なパッケージの導入を保証する範囲とする。

## 1. 現状保存とツール選定

- [x] 継続・廃止するツールを確定。フォントは Hack Nerd Font に統一する。

- [x] 移行前の Git コミットは `810c5de775e70ffa4e96224920d879aa8f88144d`。
- [ ] 既存機で chezmoi source-path、chezmoi managed、chezmoi diff を確認し、別のソースディレクトリや未反映の編集を照合する。既存の設定とリンク先をリポジトリ外に退避する。
- [ ] 既存機の `brew leaves`、`brew list --cask`、`npm ls -g --depth=0` を下表と比較。設定からの参照、日常の用途、プロジェクト固有の依存を分ける。未確認のものは一括導入から外しても既存機から削除しない。

| 方針 | 対象と判断理由 |
| --- | --- |
| 基本構成 | macOS 標準 Zsh、mise、starship、neovim、Orca。現行 Brewfile には starship がない |
| 継続 | fzf、ghq、lazygit、gh、jq、ripgrep、mysql-client、pstree、tree、gwq、Claude Code |
| 廃止確定 | bat、tmux（TPM を含む）、zeno、terminal-notifier、gitmoji。Brewfile から bat と terminal-notifier を外し、tmux と zeno の設定を配布対象から外す |
| 廃止 | Alacritty・WezTerm・herdr の設定、WezTerm cask とシェル連携。chezmoi は切り替え完了後に初期導入から外す |
| 廃止 | zplug、zsh-completions、vde-layout。WezTerm 依存の web-dev と nippo のレイアウト設定も配布しない |
| シェル | Tab 補完は Zsh 標準の compinit と Homebrew の補完定義を使う。履歴は fzf の Ctrl+R で検索し、zsh-autosuggestions の導入は見送る |
| フォント | Hack Nerd Font（`font-hack-nerd-font`）を採用。HackGen Nerd（`font-hackgen-nerd`）は初期導入から外す |

## 2. ディレクトリ構成の整理

- [x] 設定ファイルを実際の配置名でリポジトリ直下に移動。Neovim の隠しファイルと lazyvim.json を保持し、Claude Code の statusline.sh に実行権限を設定した。
- [x] Brewfile を直下に移動し、廃止・見送り対象を除外。旧ターミナル、tmux、zeno、vde-layout の設定、npm 自動導入スクリプトと旧 Makefile を削除した。
- [x] Zsh の cat・gm エイリアス、旧プラグインの読み込み、Claude Code の通知フック2件と gitmoji 指定を削除した。

## 3. mise による設定配置と言語管理

- [x] mise.toml に15件のリンクを定義。Claude Code はファイル単位で配置し、Git の個人設定は既存の .gitconfig.local 読み込みを利用する。
- [x] Go 1.27 系と Node.js 26 系を指定。TypeScript CLI はグローバル管理から除外。
- [x] .zprofile で Homebrew、.zshrc で mise と Starship を初期化する。実機への適用前に README の手順で個人設定を移す。

## 4. 初期構築の自動化

- [x] Brewfile に mise、Starship、Orca、gwq、Claude Code を追加し、setup と check を実装した。
- [x] 一時ホームで再適用、リンク欠落、既存ファイルの競合、パッケージ導入失敗時の停止を確認。Homebrew と Neovim はテスト用コマンドで代替した。

### 新規 Mac での手順案

1. Command Line Tools を確認し、必要なら `xcode-select --install` を完了する。[Homebrew 公式手順](https://brew.sh/)で導入し、表示された brew shellenv を現在のシェルに反映する。
2. `brew install mise` を実行し、`mise dot --help` で機能を確認。Git でこのリポジトリを ~/src/dotfiles に clone し、移動して設定を読んでから `mise trust` を実行する。
3. `mise dot diff` と `mise dot apply --dry-run` で対象を確認する。既存ファイルがあれば差分を取り込み、競合するパスだけを退避する。強制上書きは使わない。
4. `mise run setup` で次の処理を順番に実行する。失敗時はその場で停止し、修正後に再実行できるようにする。
   1. `brew bundle install --file=./Brewfile --no-upgrade` で一括導入。Orca は `tap "stablyai/orca"` と `cask "stablyai/orca/orca"` を指定。既存の手動導入版と競合したら自動置換しない。
   2. `mise dot apply` で設定を配置する。
   3. `mise install` で Go と Node.js を導入する。
5. Orca で新しいログインシェルを開き、Neovim の初回プラグイン同期と Mason の導入を確認する。アプリの認証は個別に行う。
6. `mise run check` で下記の検証を行う。日常の更新はリポジトリで git pull --ff-only、差分確認、setup、check の順。リンク済みのファイルは pull 時点で内容が変わるため、更新前にローカル編集を確認する。

## 5. 検証と切り替え

### 一時ホームで確認した項目

- [x] 実機と同じ3件の競合を再現し、既存ファイルの内容が保持されることを確認。mise 自身の設定は競合検出前に配置される。
- [x] 競合の退避後に15件を配置し、再適用で変更がないことを確認。Git と Zsh のローカル設定も読み込まれた。
- [x] ログインシェルで /usr/local の Homebrew、Tab 補完、Git 補完定義、Ctrl+G の割り当てを確認。fzf がない状態で Ctrl+R は標準の履歴検索になる。
- [x] ホームで Go 1.27.4 と Node.js 26.15.0 の起動を確認。サンプルプロジェクトの mise.toml がグローバル設定より優先された。
- [x] mise run check で Homebrew の依存不足と Neovim の未導入を同時に検出し、終了コード 1 を確認。

### 実機への切り替え前に残る項目

- [ ] 新規ユーザーでの一括導入を確認し、実機の .zprofile、.gitconfig、.claude/settings.json の差分を退避する。chezmoi と mise から同じパスを更新しない。
- [ ] Brewfile の導入後に mise run check が成功することを確認。fzf の Ctrl+R、ghq の Ctrl+G、gwq の worktree 選択を試す。
- [ ] Orca で Hack Nerd Font を選び、日本語の表示幅と Starship の記号を確認する。起動エラーがなく、キーバインドが機能する。Neovim で Go と TypeScript の補完、定義移動、保存時整形を試す。
- [ ] setup を再実行してリンクの重複、設定の追記、意図しない Git 差分がない。旧ターミナルと chezmoi がない環境でも成立すれば移行完了。
- [ ] 問題があれば新設したリンクだけを照合して解除し、退避した実体と旧設定を復元する。リンク経由の編集は先に保存する。既存アプリのアンインストールと brew bundle cleanup は移行に含めない。

## 6. 移行完了

- [ ] README に検証済みの初期構築・更新手順を記載し、移行中の注意書きを外す。

## 公式資料

- [mise の dotfiles 配置](https://mise.jdx.dev/dotfiles.html) と [apply の挙動](https://mise.jdx.dev/cli/dotfiles/apply.html)
- [mise の Node.js と npm CLI](https://mise.jdx.dev/lang/node.html)
- [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile) と [Orca の公式 tap](https://github.com/stablyai/orca#installation)
