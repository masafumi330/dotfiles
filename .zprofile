# Homebrew on Apple Silicon and Intel Macs
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv zsh)"
fi

# Homebrew keeps mysql-client outside its default bin directory.
if [[ -n ${HOMEBREW_PREFIX:-} && -d $HOMEBREW_PREFIX/opt/mysql-client/bin ]]; then
  typeset -U path
  path=("$HOMEBREW_PREFIX/opt/mysql-client/bin" $path)
fi

if [[ -f ~/.zprofile.local ]]; then
  source ~/.zprofile.local
fi
