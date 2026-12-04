# ~/.config/fish/config.fish

starship init fish | source

#aliases
alias ls="eza"
alias ll="eza --all --long --group-directories-first --icons"
alias lt="eza --all --long --group-directories-first --icons --tree"
alias glog="git log --decorate --all --graph --oneline"
alias gs="git status"
alias gf="git fetch"
alias gc="git checkout"

#nh: pass the flake explicitly so this works even when NH_FLAKE isn't in the
#environment yet (e.g. a shell opened before the last rebuild).
abbr nrs 'nh os switch ~/Projects/MyDotfiles/NixOS'
abbr nrb 'nh os boot ~/Projects/MyDotfiles/NixOS'
