set -x ZELLIJ_AUTO_EXIT true

if status is-interactive
  export ZELLIJ_CONFIG_DIR=$HOME/.config/zellij

  if [ "$TERM" = "xterm-ghostty" ]
    eval (zellij setup --generate-auto-start fish | string collect)
  end
end

set fish_greeting ""

if test -d /opt/homebrew/bin
  /opt/homebrew/bin/brew shellenv | source
end

mise activate fish | source
zoxide init fish | source
starship init fish | source

# Aliases 
alias ws="cd $HOME/workspace"

alias ls="eza -lh --group-directories-first --icons=auto"
alias lsa="ls -a"
alias lt="eza --tree --level=2 --long --icons --git"
alias lta="lt -a"
alias ff="fzf --preview 'bat --style=numbers --color=always {}'"

alias c="clear"
alias d="docker"
alias p="pnpm"
alias pm="pnpm"
alias px="pnpx"
alias vi="nvim"

alias g="git"
alias gc="git commit -m"
alias gca="git commit -am"
alias gco="git checkout"
alias gs="git status"
alias gst="git stash --include-untracked"
alias glg="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"
alias gl="git pull"
alias gp="git push"
alias gpf="git push --force-with-lease"


