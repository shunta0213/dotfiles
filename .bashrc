#
# ~/.bashrc
#

# PATH (also needed by non-interactive shells)
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# fzf
[ -f ~/.fzf.bash ] && source ~/.fzf.bash

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

[ -f "$HOME/extra/completions/alacritty.bash" ] && source "$HOME/extra/completions/alacritty.bash"
