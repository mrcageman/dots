if test -d /opt/homebrew/bin
  /opt/homebrew/bin/brew shellenv | source
end

if status is-interactive
end

set fish_greeting ""
fish_add_path "$HOME/.local/bin"
fish_add_path "/Applications/Obsidian.app/Contents/MacOS"


mise activate fish | source
zoxide init fish | source
starship init fish | source


# Aliases 
alias ws="cd $HOME/workspace"
alias cat="bat"

alias ls="eza -lh --group-directories-first --icons=auto"
alias lsa="ls -a"
alias lt="eza --tree --level=2 --long --icons --git"
alias lta="lt -a"
alias ff="fzf --preview 'bat --style=numbers --color=always {}'"

alias pm="pnpm"
alias px="pnpx"
alias vi="nvim"

alias ga="git add"
alias gc="git commit -m"
alias gca="git commit -am"
alias gco="git checkout"
alias gst="git status"
alias gs="git stash --include-untracked"
alias glg="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"
alias gl="git pull"
alias gp="git push"
alias gpf="git push --force-with-lease"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :


# pnpm
set -gx PNPM_HOME "/Users/dkooijmans/Library/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end



# Added by Antigravity CLI installer
set -gx PATH "/Users/dkooijmans/.local/bin" $PATH
