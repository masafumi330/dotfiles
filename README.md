## Requirements

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# Follow Homebrew's shellenv instructions before continuing.
brew install mise
```

## Setup

```sh
git clone https://github.com/masafumi330/dotfiles.git ~/src/dotfiles
cd ~/src/dotfiles
mise trust
mise run setup
```

[Official mise dotfiles guide](https://mise.jdx.dev/dotfiles.html#deploy-from-a-repository)
