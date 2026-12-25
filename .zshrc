# completion
autoload -Uz compinit promptinit

compinit
zstyle ':completion:*' menu select
zstyle ':completion::complete:*' gain-privileges 1

# helper: prepend a directory to PATH only if it exists
path_prepend() { [ -d "$1" ] && export PATH="$1:$PATH"; }
path_append()  { [ -d "$1" ] && export PATH="$PATH:$1"; }

# pnpm
if [[ "$OSTYPE" == darwin* ]]; then
  export PNPM_HOME="$HOME/Library/pnpm"
else
  export PNPM_HOME="$HOME/.local/share/pnpm"
fi
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) path_prepend "$PNPM_HOME" ;;
esac
# pnpm end

# flutter
path_append "$HOME/Documents/flutter/bin"

# go
path_append "$HOME/go/bin"

# nvm (Arch Linux package)
[ -f "/usr/share/nvm/init-nvm.sh" ] && source /usr/share/nvm/init-nvm.sh

# aliases
[ -e "${HOME}/.aliases" ] && source "${HOME}/.aliases"

# fuzzy find (handles macOS and Linux itself)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# prompt
promptinit
source ~/.config/prompt/git-prompt.sh

fpath=(~/.config/prompt $fpath)
zstyle ':completion:*:*:git:*' script ~/.config/prompt/git-completion.bash

GIT_PS1_SHOWDIRTYSTATE=true
GIT_PS1_SHOWUNTRACKEDFILES=true
GIT_PS1_SHOWSTASHSTATE=true
GIT_PS1_SHOWUPSTREAM=auto

setopt PROMPT_SUBST ; PS1='%F{green}%n@%m%f: %F{cyan}%~%f %F{red}$(__git_ps1 "(%s)")%f
\$ '

# anyenv
path_prepend "$HOME/.anyenv/bin"
command -v anyenv >/dev/null && eval "$(anyenv init -)"

# poetry
path_prepend "$HOME/.local/bin"

# local host ip
if [[ "$OSTYPE" == darwin* ]]; then
  export LOCAL_HOST_IP=$(ipconfig getifaddr en0 2>/dev/null)
fi

# homebrew
if [[ "$OSTYPE" == darwin* ]]; then
  path_prepend /opt/homebrew/bin
fi

# dart
[[ -f "$HOME/.dart-cli-completion/zsh-config.zsh" ]] && . "$HOME/.dart-cli-completion/zsh-config.zsh"
path_append "$HOME/.pub-cache/bin"

# The next line updates PATH for the Google Cloud SDK.
if [ -f "${HOME}/Documents/google-cloud-sdk/path.zsh.inc" ]; then . "${HOME}/Documents/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "${HOME}/Documents/google-cloud-sdk/completion.zsh.inc" ]; then . "${HOME}/Documents/google-cloud-sdk/completion.zsh.inc"; fi


# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
# End of lines configured by zsh-newuser-install

# key-bindings
function ghq-fzf() {
  local root=$(ghq root)
  local preview
  if [[ "$OSTYPE" == darwin* ]]; then
    preview="ls -laTp $root/{} | tail -n+4 | awk '{print \$9\"/\"\$6\"/\"\$7 \" \" \$10}'"
  else
    preview="ls -lAp --time-style=+%Y/%b/%-d $root/{} | tail -n+2 | awk '{print \$6 \" \" \$7}'"
  fi
  local src=$(ghq list | fzf --preview "$preview")
  if [ -n "$src" ]; then
    BUFFER="cd $root/$src"
    zle accept-line
  fi
  zle -R -c
}
if command -v ghq >/dev/null; then
  zle -N ghq-fzf
  bindkey '^]' ghq-fzf
fi

# java
[[ "$OSTYPE" == darwin* ]] && path_prepend /opt/homebrew/opt/openjdk@21/bin

# nim
path_prepend "$HOME/.nimble/bin"

# Antigravity CLI etc.
path_prepend "$HOME/.local/bin"

# machine-specific settings (not tracked by git)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

# locale
export LC_MESSAGES=C
