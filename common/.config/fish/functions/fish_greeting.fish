function fish_greeting
    set message (curl -s --max-time 0.5 'wttr.in/?format=3')
    if test "$message" = ""
        set message "idk"
    end
    COWPATH=~/.config/fish/functions cowsay -f cat "$message" | dotacat
end
