if status is-interactive
    # Commands to run in interactive sessions can go here
    fish_vi_key_bindings
    alias nv "neovide --nofork"
    alias hotspot "killall lnxrouter ; sudo ip link set down wlp2s0 ; sudo lnxrouter --ap wlp2s0 Arch -p haslohaslo --ieee80211ac --no-virt"
    alias ff "firefox"
    alias r "ranger"
    alias nix "nix --experimental-features 'nix-command flakes'"
    alias py10 "python3.10"
    alias gs "git status"
    alias gc "git commit"
    alias gcm "git commit -m"
    alias ga "git add"
    alias gd "git diff"
    alias gaa "git add ."
    alias gp "git push"
    alias gpl "git pull"
    alias gf "git fetch"
    alias gr "git restore"

    atuin init fish | source
    zoxide init fish --cmd cd | source
    starship init fish | source
end

set EDITOR nvim

ulimit -n 4096
bind --user -M insert \ch accept-autosuggestion
bind --user -M insert ctrl-y 'y'

fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.bin"

# set -x TERM xterm-256color

set -x GPG_TTY (tty)

set -x MANPAGER "less -R --use-color -Dd+r -Du+b"

set -x LM_STUDIO_API_KEY "dummy"
set -x LM_STUDIO_API_BASE "http://heavy:1234/v1"

fish_ssh_agent
