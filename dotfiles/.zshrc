# Settings Repository - .zshrc
# このファイルは設定管理リポジトリで管理されています

# 基本設定
export LANG=ja_JP.UTF-8
export LC_ALL=ja_JP.UTF-8

# ヒストリー設定
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt share_history
setopt hist_ignore_dups
setopt hist_ignore_space

# 補完設定
autoload -Uz compinit
compinit

# プロンプト設定
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats '(%b)'
setopt PROMPT_SUBST
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %F{red}${vcs_info_msg_0_}%f
%F{yellow}%#%f '

# エイリアス
alias ll='ls -la'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Git エイリアス
alias g='git'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline'
alias gs='git status'

# ディレクトリスタック
setopt auto_pushd
setopt pushd_ignore_dups

# キーバインド
bindkey -e
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward

# 環境変数
export PATH="$HOME/bin:$PATH"
export EDITOR=vim

# プラグイン管理 (zinit を使用する場合)
# source ~/.zinit/bin/zinit.zsh

# ローカル設定の読み込み
if [ -f ~/.zshrc.local ]; then
    source ~/.zshrc.local
fi 