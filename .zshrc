HISTSIZE="10000"
SAVEHIST="10000"
HISTFILE="/Users/suk/.zsh_history"
mkdir -p $(dirname "$HISTFILE")

setopt HIST_FCNTL_LOCK
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

unsetopt APPEND_HISTORY
unsetopt EXTENDED_HISTORY
unsetopt HIST_EXPIRE_DUPS_FIRST
unsetopt HIST_FIND_NO_DUPS
unsetopt HIST_IGNORE_ALL_DUPS
unsetopt HIST_SAVE_NO_DUPS

alias vi=nvim
alias vim=nvim
alias view=nvim --

alias ls='lsd'
alias la='ls -A'
alias ll='ls -lA'
alias llt='ls -l --tree'
alias lt='ls --tree'

function yy() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXX")"
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(<"$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

if [[ $options[zle] = on ]]; then
  source <(fzf --zsh)
fi

eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/main.yml)"
# eval "$(oh-my-posh init zsh --config json)"
# eval "$(oh-my-posh init zsh --config powerlevel10k_lean)"
