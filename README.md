## Requirements

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# Follow Homebrew's shellenv instructions before continuing.
brew install mise
```

## Init

```sh
git clone https://github.com/masafumi330/dotfiles.git ~/src/dotfiles
cd ~/src/dotfiles
mise trust
mise run setup
```

## Update

Edit linked files directly. To add a link, map its destination to its source in [mise.toml](mise.toml).

```toml
[dotfiles]
"~/.zshrc" = ".zshrc"
"~/.config/nvim" = ".config/nvim"
```

```sh
cd ~/src/dotfiles
mise dot diff
mise dot apply
mise dot status
```

- Packages: edit [Brewfile](Brewfile), then run `brew bundle install --no-upgrade`.
- Tool versions: edit [.config/mise/config.toml](.config/mise/config.toml), then run `mise install`.

## Remove

Unlink the target before deleting its entry from `mise.toml`.

```sh
cd ~/src/dotfiles
mise dot unapply ~/.zshrc
```

For tools, remove the config entry and run the matching command.

```sh
brew uninstall FORMULA
brew uninstall --cask CASK
mise uninstall TOOL@VERSION
```

[Official mise dotfiles guide](https://mise.jdx.dev/dotfiles.html#deploy-from-a-repository)
