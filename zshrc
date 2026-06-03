# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH:$HOME/.cargo/bin:/usr/local/zig:/usr/local/odin

bindkey "\C-H"    backward-kill-word
bindkey '\e' vi-cmd-mode
export PAGER=less

# direnv
eval "$(direnv hook zsh)"

alias vim="nvim"

export LS_COLORS=$LS_COLORS:'ow=1;34:';
export VI_MODE_SET_CURSOR=true

export AWS_PAGER="";

alias clip='clip.exe'
alias gs="git status"
alias gl="git log"
alias gd="git diff"
alias gb="git branch --show-current"
alias gdev="git switch dev && git pull origin dev --ff && git switch @{-1}"
alias gmain="git switch main && git pull origin main --ff && git switch @{-1}"
alias gtrunk="git switch trunk && git pull origin trunk --ff && git switch @{-1}"
alias cicd="git checkout $(pwd | cut -d'/' -f4)-low-side-ci-cd"

function raid () { cd ~/Raider && source .venv/bin/activate }
function mdl () { cd ~/purple-mdl && source .venv/bin/activate }

function mkdircd () { mkdir -p "$@" && eval cd "\"\$$#\""; }

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"
#
# hide underlined paths
((${+ZSH_HIGHLIGHT_STYLES} )) || typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none

ZSH_DISABLE_COMPFIX=true
# ZSH_THEME="robbyrussell"
ZSH_THEME=""

plugins=(git zsh-autosuggestions zsh-syntax-highlighting zsh-vim-mode)

### Fix slowness of pastes with zsh-syntax-highlighting.zsh
pasteinit() {
  OLD_SELF_INSERT=${${(s.:.)widgets[self-insert]}[2,3]}
  zle -N self-insert url-quote-magic # I wonder if you'd need `.url-quote-magic`?

}


pastefinish() {
  zle -N self-insert $OLD_SELF_INSERT
}
zstyle :bracketed-paste-magic paste-init pasteinit
zstyle :bracketed-paste-magic paste-finish pastefinish

setopt HIST_IGNORE_ALL_DUPS

export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

eval "$(starship init zsh)"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

. "$HOME/.local/bin/env"
