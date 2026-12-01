# ls aliases
alias ls='ls --color=auto -h'
alias ll='ls -alFh --color=auto'
alias la='ls -Ah --color=auto'
alias l='ls -CFh --color=auto'

alias python='python3'
alias vi=vim

alias lld="df -h | sed -n '1p;/mapper/p'"
alias lls="du -csh * | sort -hr"
alias lg='lazygit'
alias g='git'
alias vi=vim
alias v=nvim
alias grep='grep --color=always'

alias ...='../..'
alias ....='../../..'
alias .....='../../../..'
alias ......='../../../../..'

alias zrc='nvim $ZRC'
# System update: pick whichever package manager this machine has
if (( $+commands[yay] )); then
    alias update='yay -Syu'
elif (( $+commands[pacman] )); then
    alias update='sudo pacman -Syu'
elif (( $+commands[apt] )); then
    alias update='sudo apt update && sudo apt upgrade -y'
elif (( $+commands[brew] )); then
    alias update='brew update && brew upgrade'
fi
alias cpf='xclip -selection clipboard <'
alias clip='xclip -selection clipboard -i'
alias clipo='xclip -selection clipboard -o'

# Docker
alias dprune='docker system prune -af'
alias dcls='docker ps -a'
alias dils='docker image ls'

# Quick git - shorter than .git config aliases
alias gl='git log --oneline'
alias gs='git status'
alias gb='git branch'
alias gbd='git branch -D'
alias gco='git checkout'
alias gc='git commit --allow-empty -m'
alias gp='git pull origin $(git rev-parse --abbrev-ref HEAD)'
alias gP='git push origin $(git rev-parse --abbrev-ref HEAD)'
alias gPF='git push -f origin $(git rev-parse --abbrev-ref HEAD)'
alias gP='git push origin $(git rev-parse --abbrev-ref HEAD)'
alias gf='git fetch --prune'
alias gfp='git fetch --all --tags && git pull'

alias d=docker
alias c=bat

# t: attach to tmux. If no server is running, start one and restore the last
# resurrect save first, then attach to the session you were last in. No
# throwaway session is left behind. With arguments, it is plain tmux.
t() {
    (( $# )) && { tmux "$@"; return }
    if tmux has-session 2>/dev/null; then
        tmux attach
        return
    fi
    # Placeholder session "0": resurrect kills it once it has restored.
    tmux new-session -d
    tmux run-shell ~/.config/tmux/plugins/tmux-resurrect/scripts/restore.sh
    local last=${XDG_DATA_HOME:-$HOME/.local/share}/tmux/resurrect/last
    local target=$(awk -F'\t' '$1=="state"{print $2}' $last 2>/dev/null)
    if [[ -n $target ]] && tmux has-session -t "=$target" 2>/dev/null; then
        tmux attach -t "=$target"
    else
        tmux attach
    fi
}
