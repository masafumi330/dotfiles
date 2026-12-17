## Completion ------------------------------------------------------------
if (( $+commands[brew] )); then
  typeset -U fpath
  fpath=("${HOMEBREW_PREFIX:-$(brew --prefix)}/share/zsh/site-functions" $fpath)
fi
autoload -Uz compinit
compinit

## Aliases -------------------------------------------------------------------
# Editor
alias v='nvim'

# Git
alias gc='git checkout'
alias gs='git status'
alias gb='git branch'
alias ga='git add'
alias gpfirst='git push -u origin HEAD' # HEAD にすることで「今いるブランチ名を自動で使う」動作に
alias gp='git push'
alias pull='git pull'

## fzf -------------------------------------------------------------------
# Ctrl+R: コマンド履歴検索 / Ctrl+T: ファイル選択 / Alt+C: ディレクトリ移動
if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi

## ghq + fzf ---------------------------------------------------------------
# Ctrl+G で ghq 管理リポジトリを fzf で選択して cd する ZLE ウィジェット
function _ghq_fzf_widget() {
  local root repo
  root=$(ghq root)
  repo=$(ghq list | fzf )
  if [[ -n "$repo" ]]; then
    BUFFER="cd ${root}/${repo}"
    zle accept-line  # 選択後に Enter を自動実行
  fi
  zle reset-prompt
}
zle -N _ghq_fzf_widget       # 関数を ZLE ウィジェットとして登録
bindkey -e # zshのキーバインドをEmacsモードに切り替える
bindkey '^g' _ghq_fzf_widget # Ctrl+G に割り当て

[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

## Starship prompt -------------------------------------------------------
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
